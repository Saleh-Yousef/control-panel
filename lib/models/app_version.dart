import 'package:json_annotation/json_annotation.dart';

part 'app_version.g.dart';

@JsonSerializable()
class AppVersion {
  final int versionNumber;
  final bool forceUpdate;

  const AppVersion({required this.versionNumber, required this.forceUpdate});

  factory AppVersion.fromJson(Map<String, dynamic> json) => _$AppVersionFromJson(json);

  Map<String, dynamic> toJson() => _$AppVersionToJson(this);

  AppVersion copyWith({int? versionNumber, bool? forceUpdate}) {
    return AppVersion(versionNumber: versionNumber ?? this.versionNumber, forceUpdate: forceUpdate ?? this.forceUpdate);
  }
}
