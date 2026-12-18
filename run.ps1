# Chạy app trên thiết bị Android.
# Nếu chưa có thiết bị Android nào kết nối, script tự mở emulator rồi đợi nó sẵn sàng.
#
# Cách dùng:
#   .\run.ps1                          # chạy debug, tự mở emulator mặc định nếu cần
#   .\run.ps1 -Emulator Pixel_8        # dùng emulator khác
#   .\run.ps1 -Release                 # chạy bản release
#   .\run.ps1 -OpenDevTools            # tự mở DevTools trong trình duyệt khi app chạy
#   .\run.ps1 -NoAutoReload            # tắt tự hot reload khi lưu file (bấm r thủ công)
#
# Mặc định (debug): lưu file .dart trong lib/ là tự hot reload; reload bị từ chối thì tự
# hot restart. Các phím r / R / q vẫn bấm được như thường.
#   .\run.ps1 -- --dart-define=ENV=dev # tham số sau "--" được chuyển thẳng cho flutter run

param(
    [string]$Emulator = "Galaxy_S24_Ultra",
    [int]$TimeoutSeconds = 180,
    [switch]$Release,
    [switch]$OpenDevTools,
    [switch]$NoAutoReload,
    [Parameter(ValueFromRemainingArguments = $true)]
    [string[]]$FlutterArgs
)

$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

function Get-AndroidDeviceId {
    $json = flutter devices --machine 2>$null | Out-String
    # Bỏ qua dòng thông báo (nếu có) đứng trước mảng JSON.
    $start = $json.IndexOf("[")
    if ($start -lt 0) { return $null }
    # Dấu ngoặc bắt buộc: PowerShell 5.1 đưa cả mảng JSON xuống pipeline như một
    # phần tử duy nhất, khiến Where-Object không lọc được từng thiết bị.
    $devices = ($json.Substring($start) | ConvertFrom-Json)
    $device = $devices |
        Where-Object { $_.targetPlatform -like "android*" } |
        Select-Object -First 1
    if ($device) { return $device.id }
    return $null
}

$deviceId = Get-AndroidDeviceId

if (-not $deviceId) {
    Write-Host "Chưa có thiết bị Android. Đang mở emulator '$Emulator'..." -ForegroundColor Yellow
    flutter emulators --launch $Emulator
    if ($LASTEXITCODE -ne 0) {
        Write-Host "Không mở được emulator '$Emulator'. Xem danh sách bằng: flutter emulators" -ForegroundColor Red
        exit 1
    }

    $deadline = (Get-Date).AddSeconds($TimeoutSeconds)
    while (-not $deviceId) {
        if ((Get-Date) -gt $deadline) {
            Write-Host "Emulator không sẵn sàng sau $TimeoutSeconds giây." -ForegroundColor Red
            exit 1
        }
        Start-Sleep -Seconds 3
        $deviceId = Get-AndroidDeviceId
    }
}

Write-Host "Chạy trên thiết bị: $deviceId" -ForegroundColor Green

$runArgs = @("run", "-d", $deviceId)
if ($Release) { $runArgs += "--release" }
if ($FlutterArgs) { $runArgs += $FlutterArgs }

# flutter run ghi địa chỉ VM Service vào file này khi app đã kết nối.
# Một luồng chạy song song đọc file đó rồi in khung DevTools riêng cho dễ nhìn,
# không chặn output của flutter nên các phím r / R / q vẫn hoạt động.
$uriFile = Join-Path $env:TEMP "gt_mobile_vmservice_$PID.txt"
Remove-Item $uriFile -ErrorAction SilentlyContinue
$runArgs += "--vmservice-out-file=$uriFile"

$watcher = [PowerShell]::Create()
[void]$watcher.AddScript({
    param($file, $openBrowser)
    while (-not ((Test-Path $file) -and (Get-Item $file).Length -gt 0)) {
        Start-Sleep -Milliseconds 500
    }
    # Đợi flutter in xong phần log khởi động để khung không bị chen giữa dòng.
    Start-Sleep -Seconds 2

    $vm = (Get-Content $file -Raw).Trim()
    if (-not $vm.EndsWith("/")) { $vm += "/" }
    $ws = ($vm -replace "^http", "ws") + "ws"
    $devtools = "${vm}devtools/?uri=$ws"

    $line = "=" * 70
    [Console]::WriteLine()
    [Console]::ForegroundColor = "Cyan"
    [Console]::WriteLine($line)
    [Console]::WriteLine("  APP ĐÃ CHẠY")
    [Console]::WriteLine($line)
    [Console]::ForegroundColor = "Yellow"
    [Console]::WriteLine("  DevTools (mở bằng trình duyệt):")
    [Console]::ForegroundColor = "White"
    [Console]::WriteLine("    $devtools")
    [Console]::WriteLine()
    [Console]::ForegroundColor = "Yellow"
    [Console]::WriteLine("  VM Service URL (dán vào ô Connect của DevTools/IDE):")
    [Console]::ForegroundColor = "White"
    [Console]::WriteLine("    $vm")
    [Console]::WriteLine()
    [Console]::ForegroundColor = "Yellow"
    [Console]::WriteLine("  Phím tắt:")
    [Console]::ForegroundColor = "White"
    [Console]::WriteLine("    r = hot reload    R = hot restart    q = thoát")
    [Console]::WriteLine("    (lưu file trong lib/ là tự hot reload)")
    [Console]::ForegroundColor = "Cyan"
    [Console]::WriteLine($line)
    [Console]::ResetColor()
    [Console]::WriteLine()

    if ($openBrowser) { Start-Process $devtools }
}).AddArgument($uriFile).AddArgument([bool]$OpenDevTools)
$null = $watcher.BeginInvoke()

function Write-AutoNote([string]$text) {
    [Console]::ForegroundColor = "DarkCyan"
    [Console]::WriteLine("[tự động] $text")
    [Console]::ResetColor()
}

# Chạy flutter với stdin là ống dẫn: script tự gõ "r" khi file trong lib/ đổi, đồng thời
# chuyển tiếp phím bạn bấm (r / R / q / ...) cho flutter như bình thường.
function Invoke-FlutterAutoReload([string[]]$arguments) {
    [Console]::OutputEncoding = [Text.Encoding]::UTF8

    $quoted = $arguments | ForEach-Object {
        if ($_ -match '[\s"]') { '"' + ($_ -replace '"', '\"') + '"' } else { $_ }
    }
    $psi = New-Object System.Diagnostics.ProcessStartInfo
    $psi.FileName = $env:ComSpec
    $psi.Arguments = '/d /s /c ""' + (Get-Command flutter).Source + '" ' + ($quoted -join ' ') + '"'
    $psi.UseShellExecute = $false
    $psi.RedirectStandardInput = $true
    $psi.RedirectStandardOutput = $true
    $psi.RedirectStandardError = $true
    $psi.StandardOutputEncoding = [Text.Encoding]::UTF8
    $psi.StandardErrorEncoding = [Text.Encoding]::UTF8
    $proc = [Diagnostics.Process]::Start($psi)
    $stdin = $proc.StandardInput
    $stdin.AutoFlush = $true

    $fsw = New-Object IO.FileSystemWatcher (Join-Path $PSScriptRoot "lib"), "*.dart"
    $fsw.IncludeSubdirectories = $true
    $fsw.NotifyFilter = [IO.NotifyFilters]"LastWrite, FileName"
    $ids = "GtLibChanged", "GtLibCreated", "GtLibRenamed", "GtLibDeleted"
    $null = Register-ObjectEvent $fsw Changed -SourceIdentifier $ids[0]
    $null = Register-ObjectEvent $fsw Created -SourceIdentifier $ids[1]
    $null = Register-ObjectEvent $fsw Renamed -SourceIdentifier $ids[2]
    $null = Register-ObjectEvent $fsw Deleted -SourceIdentifier $ids[3]
    $fsw.EnableRaisingEvents = $true

    $ready = $false          # flutter đã in "Flutter run key commands" — nhận lệnh được
    $dirtyAt = $null         # lần đổi file gần nhất chưa reload
    $awaiting = $null        # đang chờ kết quả reload/restart (thời điểm gửi lệnh)
    $lastCommand = $null
    $streams = @(
        @{ Reader = $proc.StandardOutput; Task = $proc.StandardOutput.ReadLineAsync(); Done = $false; Error = $false },
        @{ Reader = $proc.StandardError;  Task = $proc.StandardError.ReadLineAsync();  Done = $false; Error = $true }
    )

    $send = {
        param([string]$command)
        try { $stdin.Write("$command`n") } catch { return }
        # Scope 1 = hàm Invoke-FlutterAutoReload (nơi gọi `& $send`).
        Set-Variable -Name lastCommand -Value $command -Scope 1
        Set-Variable -Name awaiting -Value (Get-Date) -Scope 1
    }

    try {
        while (-not ($streams[0].Done -and $streams[1].Done)) {
            # 1. Output của flutter: in ra, đồng thời dò trạng thái.
            foreach ($s in $streams) {
                while (-not $s.Done -and $s.Task.IsCompleted) {
                    $line = $s.Task.Result
                    if ($null -eq $line) { $s.Done = $true; break }
                    if ($s.Error) { [Console]::ForegroundColor = "Red" }
                    [Console]::WriteLine($line)
                    if ($s.Error) { [Console]::ResetColor() }

                    if ($line -match "Flutter run key commands") { $ready = $true }
                    if ($line -match "^\s*(Reloaded|Restarted)\b") { $awaiting = $null }
                    if ($line -match "reload (was )?rejected") {
                        $awaiting = $null
                        if ($lastCommand -eq "r") {
                            Write-AutoNote "Hot reload bị từ chối -> chuyển sang hot restart"
                            & $send "R"
                        }
                    }
                    $s.Task = $s.Reader.ReadLineAsync()
                }
            }

            # 2. Phím bạn bấm: chuyển nguyên cho flutter.
            if (-not [Console]::IsInputRedirected) {
                while ([Console]::KeyAvailable) {
                    $key = [Console]::ReadKey($true)
                    if ([int]$key.KeyChar -ne 0) { & $send ([string]$key.KeyChar) }
                }
            }

            # 3. File trong lib/ đổi: gom các lần lưu liên tiếp, im 500ms mới reload.
            $events = Get-Event | Where-Object { $ids -contains $_.SourceIdentifier }
            if ($events) {
                $events | Remove-Event
                $dirtyAt = Get-Date
            }
            if ($awaiting -and ((Get-Date) - $awaiting).TotalSeconds -gt 60) { $awaiting = $null }
            if ($ready -and $dirtyAt -and -not $awaiting -and
                ((Get-Date) - $dirtyAt).TotalMilliseconds -ge 500) {
                $dirtyAt = $null
                Write-AutoNote "Code thay đổi -> hot reload"
                & $send "r"
            }

            Start-Sleep -Milliseconds 50
        }
        $proc.WaitForExit()
        return $proc.ExitCode
    } finally {
        $fsw.EnableRaisingEvents = $false
        foreach ($id in $ids) { Unregister-Event -SourceIdentifier $id -ErrorAction SilentlyContinue }
        Get-Event | Where-Object { $ids -contains $_.SourceIdentifier } | Remove-Event
        $fsw.Dispose()
        if (-not $proc.HasExited) { $proc.Kill() }
    }
}

try {
    if ($Release -or $NoAutoReload) {
        # Release không có hot reload; -NoAutoReload để chạy flutter trần như trước.
        flutter @runArgs
        $code = $LASTEXITCODE
    } else {
        $code = Invoke-FlutterAutoReload $runArgs
    }
} finally {
    $watcher.Stop()
    $watcher.Dispose()
    Remove-Item $uriFile -ErrorAction SilentlyContinue
}
exit $code
