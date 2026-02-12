import 'package:json_annotation/json_annotation.dart';
import 'package:moadaly/utils/extensions.dart';

part 'academic_program_model.g.dart';

enum AcademicCycle {
  @JsonValue("licence")
  licence,
  @JsonValue("master")
  master,
}

@JsonSerializable()
class AcademicProgramModel {
  @JsonKey(name: "name")
  final String abbreviation; // "name" is often an ID or short code

  @JsonKey(name: "fullname")
  final String fullName;

  @JsonKey(name: "domain")
  final String domain;

  @JsonKey(name: "startdate")
  final String? startDate; // Explicitly camelCase

  @JsonKey(name: "expired")
  final String? expiryDate; // "expired" sounds like a boolean; "expiryDate" is descriptive

  @JsonKey(name: "cycle")
  final AcademicCycle academicCycle;

  @JsonKey(name: "level")
  final String studyLevel; // Clarifies it's an educational level

  @JsonKey(name: "branch")
  final String specializationBranch;

  @JsonKey(name: "universities")
  final List<String> universityList;

  @JsonKey(name: "path")
  final String assetPath; // Clarifies this is a file path/pointer

  AcademicProgramModel({
    required this.abbreviation,
    required this.fullName,
    required this.domain,
    this.startDate,
    this.expiryDate,
    required this.academicCycle,
    required this.studyLevel,
    required this.specializationBranch,
    required this.universityList,
    required this.assetPath,
  });
  AcademicProgramModel copyWith({
    String? abbreviation,
    String? fullName,
    String? domain,
    String? startDate,
    String? expiryDate,
    AcademicCycle? academicCycle,
    String? studyLevel,
    String? specializationBranch,
    List<String>? universityList,
    String? assetPath,
  }) => AcademicProgramModel(
    abbreviation: abbreviation ?? this.abbreviation,
    fullName: fullName ?? this.fullName,
    domain: domain ?? this.domain,
    startDate: startDate ?? this.startDate,
    expiryDate: expiryDate ?? this.expiryDate,
    academicCycle: academicCycle ?? this.academicCycle,
    studyLevel: studyLevel ?? this.studyLevel,
    specializationBranch: specializationBranch ?? this.specializationBranch,
    universityList: universityList ?? this.universityList,
    assetPath: assetPath ?? this.assetPath,
  );

  factory AcademicProgramModel.fromJson(Map<String, dynamic> json) => _$AcademicProgramModelFromJson(json);

  Map<String, dynamic> toJson() => _$AcademicProgramModelToJson(this);

  static List<AcademicProgramModel> fromJsonList(List<Map<String, dynamic>> jsonList) {
    return jsonList.map((i) => AcademicProgramModel.fromJson(i)).toList();
  }

  bool isExpired() => expiryDate?.nullIfEmpty != null;

  String getDisplayCycleLevel() {
    var text = "";
    if (academicCycle == .licence) {
      text = 'Licence $studyLevel';
    } else {
      text = 'Master $studyLevel';
    }

    if (startDate?.nullIfEmpty != null) {
      text += " - $startDate";
      if (expiryDate?.nullIfEmpty != null) {
        text += "/$expiryDate";
      }
    }

    return text;
  }
}
