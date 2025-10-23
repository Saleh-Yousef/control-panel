import 'package:json_annotation/json_annotation.dart';

part 'screen_flag.g.dart';

@JsonSerializable()
class ScreenFlag {
  final String id;
  final String screenName;
  final String description;
  final bool useNewScreen;
  final DateTime createdAt;
  final DateTime updatedAt;

  const ScreenFlag({required this.id, required this.screenName, required this.description, required this.useNewScreen, required this.createdAt, required this.updatedAt});

  factory ScreenFlag.fromJson(Map<String, dynamic> json) => _$ScreenFlagFromJson(json);

  Map<String, dynamic> toJson() => _$ScreenFlagToJson(this);

  ScreenFlag copyWith({String? id, String? screenName, String? description, bool? useNewScreen, DateTime? createdAt, DateTime? updatedAt}) {
    return ScreenFlag(
      id: id ?? this.id,
      screenName: screenName ?? this.screenName,
      description: description ?? this.description,
      useNewScreen: useNewScreen ?? this.useNewScreen,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
