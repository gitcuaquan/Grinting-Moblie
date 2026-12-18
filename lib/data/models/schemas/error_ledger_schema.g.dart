// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'error_ledger_schema.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$ErrorReviewInputToJson(ErrorReviewInput instance) =>
    <String, dynamic>{
      'action': _$ErrorReviewActionEnumMap[instance.action]!,
      'failureReasonId': ?instance.failureReasonId,
      'responsibleUserId': ?instance.responsibleUserId,
      'note': ?instance.note,
    };

const _$ErrorReviewActionEnumMap = {
  ErrorReviewAction.confirm: 'confirm',
  ErrorReviewAction.waive: 'waive',
};
