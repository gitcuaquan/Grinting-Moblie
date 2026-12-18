@echo off
rem Gọi run.ps1, bỏ qua giới hạn ExecutionPolicy. Có thể nhấp đúp để chạy.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0run.ps1" %*
