// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_version.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppVersion _$AppVersionFromJson(Map<String, dynamic> json) => AppVersion(
  versionNumber: (json['versionNumber'] as num).toInt(),
  forceUpdate: json['forceUpdate'] as bool,
);

Map<String, dynamic> _$AppVersionToJson(AppVersion instance) =>
    <String, dynamic>{
      'versionNumber': instance.versionNumber,
      'forceUpdate': instance.forceUpdate,
    };
