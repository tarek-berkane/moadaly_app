import 'package:json_annotation/json_annotation.dart';

part 'academic_program_data_model.g.dart';

@JsonSerializable()
class AcademicProgramDataModel {
  @JsonKey(name: "name")
  final String? abbreviation;
  @JsonKey(name: "fullname")
  final String? fullName;
  @JsonKey(name: "domain")
  final String? domain;
  @JsonKey(name: "startdate")
  final String? startDate;
  @JsonKey(name: "expired")
  final String? expiryDate;
  @JsonKey(name: "cycle")
  final String? academicCycle;
  @JsonKey(name: "level")
  final String? studyLevel;
  @JsonKey(name: "branch")
  final String? branch;
  @JsonKey(name: "universities")
  final List<dynamic>? universityList;
  @JsonKey(name: "semestre1")
  final Semester? semester1;
  @JsonKey(name: "semestre2")
  final Semester? semester2;
  @JsonKey(name: "moy")
  final int? average;

  AcademicProgramDataModel({
    this.abbreviation,
    this.fullName,
    this.domain,
    this.startDate,
    this.expiryDate,
    this.academicCycle,
    this.studyLevel,
    this.branch,
    this.universityList,
    this.semester1,
    this.semester2,
    this.average,
  });

  AcademicProgramDataModel copyWith({
    String? abbreviation,
    String? fullName,
    String? domain,
    String? startDate,
    String? expiryDate,
    String? academicCycle,
    String? studyLevel,
    String? branch,
    List<dynamic>? universityList,
    Semester? semester1,
    Semester? semester2,
    int? average,
  }) => AcademicProgramDataModel(
    abbreviation: abbreviation ?? this.abbreviation,
    fullName: fullName ?? this.fullName,
    domain: domain ?? this.domain,
    startDate: startDate ?? this.startDate,
    expiryDate: expiryDate ?? this.expiryDate,
    academicCycle: academicCycle ?? this.academicCycle,
    studyLevel: studyLevel ?? this.studyLevel,
    branch: branch ?? this.branch,
    universityList: universityList ?? this.universityList,
    semester1: semester1 ?? this.semester1,
    semester2: semester2 ?? this.semester2,
    average: average ?? this.average,
  );

  factory AcademicProgramDataModel.fromJson(Map<String, dynamic> json) => _$AcademicProgramDataModelFromJson(json);
  Map<String, dynamic> toJson() => _$AcademicProgramDataModelToJson(this);
}

@JsonSerializable()
class Semester {
  @JsonKey(name: "name")
  final String? name;
  @JsonKey(name: "unites")
  final List<TeachingUnit>? units;
  @JsonKey(name: "moy")
  final int? average;
  @JsonKey(name: "coef")
  final int? coefficient;
  @JsonKey(name: "credits_origine")
  final int? originalCredits;

  Semester({
    this.name,
    this.units,
    this.average,
    this.coefficient,
    this.originalCredits,
  });

  Semester copyWith({
    String? name,
    List<TeachingUnit>? units,
    int? average,
    int? coefficient,
    int? originalCredits,
  }) => Semester(
    name: name ?? this.name,
    units: units ?? this.units,
    average: average ?? this.average,
    coefficient: coefficient ?? this.coefficient,
    originalCredits: originalCredits ?? this.originalCredits,
  );

  factory Semester.fromJson(Map<String, dynamic> json) => _$SemesterFromJson(json);
  Map<String, dynamic> toJson() => _$SemesterToJson(this);
}

@JsonSerializable()
class TeachingUnit {
  @JsonKey(name: "name")
  final String? code;
  @JsonKey(name: "title")
  final String? title;
  @JsonKey(name: "modules")
  final List<CourseModule>? modules;
  @JsonKey(name: "coef")
  final int? coefficient;
  @JsonKey(name: "credit")
  final int? credit;
  @JsonKey(name: "credits_origine")
  final int? originalCredits;
  @JsonKey(name: "moy")
  final int? average;

  TeachingUnit({
    this.code,
    this.title,
    this.modules,
    this.coefficient,
    this.credit,
    this.originalCredits,
    this.average,
  });

  TeachingUnit copyWith({
    String? code,
    String? title,
    List<CourseModule>? modules,
    int? coefficient,
    int? credit,
    int? originalCredits,
    int? average,
  }) => TeachingUnit(
    code: code ?? this.code,
    title: title ?? this.title,
    modules: modules ?? this.modules,
    coefficient: coefficient ?? this.coefficient,
    credit: credit ?? this.credit,
    originalCredits: originalCredits ?? this.originalCredits,
    average: average ?? this.average,
  );

  factory TeachingUnit.fromJson(Map<String, dynamic> json) => _$TeachingUnitFromJson(json);
  Map<String, dynamic> toJson() => _$TeachingUnitToJson(this);
}

@JsonSerializable()
class CourseModule {
  @JsonKey(name: "name")
  final String? code;
  @JsonKey(name: "title")
  final String? title;
  @JsonKey(name: "coef")
  final int? coefficient;
  @JsonKey(name: "credit")
  final int? credit;
  @JsonKey(name: "poids")
  final List<int>? weights;
  @JsonKey(name: "moy")
  final int? average;

  double get weightExam => (weights?.elementAtOrNull(0) ?? 0.0).toDouble() / 100;
  double get weightTd => (weights?.elementAtOrNull(1) ?? 0.0).toDouble() / 100;
  double get weightTp => (weights?.elementAtOrNull(2) ?? 0.0).toDouble() / 100;

  CourseModule({
    this.code,
    this.title,
    this.coefficient,
    this.credit,
    this.weights,
    this.average,
  });

  CourseModule copyWith({
    String? code,
    String? title,
    int? coefficient,
    int? credit,
    List<int>? weights,
    double? weightTp,
    double? weightTd,
    double? weightExam,
    int? average,
  }) => CourseModule(
    code: code ?? this.code,
    title: title ?? this.title,
    coefficient: coefficient ?? this.coefficient,
    credit: credit ?? this.credit,
    weights: weights ?? this.weights,
    average: average ?? this.average,
  );

  factory CourseModule.fromJson(Map<String, dynamic> json) => _$CourseModuleFromJson(json);
  Map<String, dynamic> toJson() => _$CourseModuleToJson(this);
}
