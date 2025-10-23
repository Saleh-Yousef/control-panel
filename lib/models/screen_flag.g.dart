// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'screen_flag.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ScreenFlag _$ScreenFlagFromJson(Map<String, dynamic> json) => ScreenFlag(
  id: json['id'] as String,
  screenName: json['screenName'] as String,
  description: json['description'] as String,
  useNewScreen: json['useNewScreen'] as bool,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$ScreenFlagToJson(ScreenFlag instance) =>
    <String, dynamic>{
      'id': instance.id,
      'screenName': instance.screenName,
      'description': instance.description,
      'useNewScreen': instance.useNewScreen,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };
