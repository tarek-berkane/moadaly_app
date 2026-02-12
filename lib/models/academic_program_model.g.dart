// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'academic_program_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AcademicProgramModel _$AcademicProgramModelFromJson(
  Map<String, dynamic> json,
) => AcademicProgramModel(
  abbreviation: json['name'] as String,
  fullName: json['fullname'] as String,
  domain: json['domain'] as String,
  startDate: json['startdate'] as String?,
  expiryDate: json['expired'] as String?,
  academicCycle: $enumDecode(_$AcademicCycleEnumMap, json['cycle']),
  studyLevel: json['level'] as String,
  specializationBranch: json['branch'] as String,
  universityList: (json['universities'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  assetPath: json['path'] as String,
);

Map<String, dynamic> _$AcademicProgramModelToJson(
  AcademicProgramModel instance,
) => <String, dynamic>{
  'name': instance.abbreviation,
  'fullname': instance.fullName,
  'domain': instance.domain,
  'startdate': instance.startDate,
  'expired': instance.expiryDate,
  'cycle': _$AcademicCycleEnumMap[instance.academicCycle]!,
  'level': instance.studyLevel,
  'branch': instance.specializationBranch,
  'universities': instance.universityList,
  'path': instance.assetPath,
};

const _$AcademicCycleEnumMap = {
  AcademicCycle.licence: 'licence',
  AcademicCycle.master: 'master',
};
