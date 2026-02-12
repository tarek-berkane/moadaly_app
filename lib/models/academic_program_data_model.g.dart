// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'academic_program_data_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AcademicProgramDataModel _$AcademicProgramDataModelFromJson(
  Map<String, dynamic> json,
) => AcademicProgramDataModel(
  abbreviation: json['name'] as String?,
  fullName: json['fullname'] as String?,
  domain: json['domain'] as String?,
  startDate: json['startdate'] as String?,
  expiryDate: json['expired'] as String?,
  academicCycle: json['cycle'] as String?,
  studyLevel: json['level'] as String?,
  branch: json['branch'] as String?,
  universityList: json['universities'] as List<dynamic>?,
  semester1: json['semestre1'] == null
      ? null
      : Semester.fromJson(json['semestre1'] as Map<String, dynamic>),
  semester2: json['semestre2'] == null
      ? null
      : Semester.fromJson(json['semestre2'] as Map<String, dynamic>),
  average: (json['moy'] as num?)?.toInt(),
);

Map<String, dynamic> _$AcademicProgramDataModelToJson(
  AcademicProgramDataModel instance,
) => <String, dynamic>{
  'name': instance.abbreviation,
  'fullname': instance.fullName,
  'domain': instance.domain,
  'startdate': instance.startDate,
  'expired': instance.expiryDate,
  'cycle': instance.academicCycle,
  'level': instance.studyLevel,
  'branch': instance.branch,
  'universities': instance.universityList,
  'semestre1': instance.semester1,
  'semestre2': instance.semester2,
  'moy': instance.average,
};

Semester _$SemesterFromJson(Map<String, dynamic> json) => Semester(
  name: json['name'] as String?,
  units: (json['unites'] as List<dynamic>?)
      ?.map((e) => TeachingUnit.fromJson(e as Map<String, dynamic>))
      .toList(),
  average: (json['moy'] as num?)?.toInt(),
  coefficient: (json['coef'] as num?)?.toInt(),
  originalCredits: (json['credits_origine'] as num?)?.toInt(),
);

Map<String, dynamic> _$SemesterToJson(Semester instance) => <String, dynamic>{
  'name': instance.name,
  'unites': instance.units,
  'moy': instance.average,
  'coef': instance.coefficient,
  'credits_origine': instance.originalCredits,
};

TeachingUnit _$TeachingUnitFromJson(Map<String, dynamic> json) => TeachingUnit(
  code: json['name'] as String?,
  title: json['title'] as String?,
  modules: (json['modules'] as List<dynamic>?)
      ?.map((e) => CourseModule.fromJson(e as Map<String, dynamic>))
      .toList(),
  coefficient: (json['coef'] as num?)?.toInt(),
  credit: (json['credit'] as num?)?.toInt(),
  originalCredits: (json['credits_origine'] as num?)?.toInt(),
  average: (json['moy'] as num?)?.toInt(),
);

Map<String, dynamic> _$TeachingUnitToJson(TeachingUnit instance) =>
    <String, dynamic>{
      'name': instance.code,
      'title': instance.title,
      'modules': instance.modules,
      'coef': instance.coefficient,
      'credit': instance.credit,
      'credits_origine': instance.originalCredits,
      'moy': instance.average,
    };

CourseModule _$CourseModuleFromJson(Map<String, dynamic> json) => CourseModule(
  code: json['name'] as String?,
  title: json['title'] as String?,
  coefficient: (json['coef'] as num?)?.toInt(),
  credit: (json['credit'] as num?)?.toInt(),
  weights: (json['poids'] as List<dynamic>?)
      ?.map((e) => (e as num).toInt())
      .toList(),
  average: (json['moy'] as num?)?.toInt(),
);

Map<String, dynamic> _$CourseModuleToJson(CourseModule instance) =>
    <String, dynamic>{
      'name': instance.code,
      'title': instance.title,
      'coef': instance.coefficient,
      'credit': instance.credit,
      'poids': instance.weights,
      'moy': instance.average,
    };
