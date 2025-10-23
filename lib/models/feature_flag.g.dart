// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'feature_flag.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FeatureFlag _$FeatureFlagFromJson(Map<String, dynamic> json) => FeatureFlag(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String,
  isEnabled: json['isEnabled'] as bool,
  priority:
      $enumDecodeNullable(_$FeaturePriorityEnumMap, json['priority']) ??
      FeaturePriority.medium,
  status:
      $enumDecodeNullable(_$FeatureStatusEnumMap, json['status']) ??
      FeatureStatus.active,
  isKillSwitch: json['isKillSwitch'] as bool? ?? false,
  emergencyDescription: json['emergencyDescription'] as String?,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$FeatureFlagToJson(FeatureFlag instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'isEnabled': instance.isEnabled,
      'priority': _$FeaturePriorityEnumMap[instance.priority]!,
      'status': _$FeatureStatusEnumMap[instance.status]!,
      'isKillSwitch': instance.isKillSwitch,
      'emergencyDescription': instance.emergencyDescription,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };

const _$FeaturePriorityEnumMap = {
  FeaturePriority.low: 'low',
  FeaturePriority.medium: 'medium',
  FeaturePriority.high: 'high',
  FeaturePriority.critical: 'critical',
};

const _$FeatureStatusEnumMap = {
  FeatureStatus.active: 'active',
  FeatureStatus.inactive: 'inactive',
  FeatureStatus.emergencyDisabled: 'emergencyDisabled',
  FeatureStatus.deprecated: 'deprecated',
};
