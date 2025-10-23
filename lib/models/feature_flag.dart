import 'package:json_annotation/json_annotation.dart';

part 'feature_flag.g.dart';

enum FeaturePriority { low, medium, high, critical }

enum FeatureStatus { active, inactive, emergencyDisabled, deprecated }

@JsonSerializable()
class FeatureFlag {
  final String id;
  final String name;
  final String description;
  final bool isEnabled;
  final FeaturePriority priority;
  final FeatureStatus status;
  final bool isKillSwitch;
  final String? emergencyDescription;
  final DateTime createdAt;
  final DateTime updatedAt;

  const FeatureFlag({
    required this.id,
    required this.name,
    required this.description,
    required this.isEnabled,
    this.priority = FeaturePriority.medium,
    this.status = FeatureStatus.active,
    this.isKillSwitch = false,
    this.emergencyDescription,
    required this.createdAt,
    required this.updatedAt,
  });

  factory FeatureFlag.fromJson(Map<String, dynamic> json) => _$FeatureFlagFromJson(json);

  Map<String, dynamic> toJson() => _$FeatureFlagToJson(this);

  FeatureFlag copyWith({
    String? id,
    String? name,
    String? description,
    bool? isEnabled,
    FeaturePriority? priority,
    FeatureStatus? status,
    bool? isKillSwitch,
    String? emergencyDescription,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return FeatureFlag(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      isEnabled: isEnabled ?? this.isEnabled,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      isKillSwitch: isKillSwitch ?? this.isKillSwitch,
      emergencyDescription: emergencyDescription ?? this.emergencyDescription,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  bool get isEmergency => status == FeatureStatus.emergencyDisabled;
  bool get isCritical => priority == FeaturePriority.critical;
  bool get canBeKilled => isKillSwitch && isEnabled;
}
