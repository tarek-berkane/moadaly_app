// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contributors_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ContributorsModel _$ContributorsModelFromJson(Map<String, dynamic> json) =>
    ContributorsModel(
      fullName: json['full_name'] as String,
      biography: json['biography'] as String,
      imagePath: json['image_path'] as String?,
      githubLink: json['github_link'] as String?,
      websiteLink: json['website_link'] as String?,
    );

Map<String, dynamic> _$ContributorsModelToJson(ContributorsModel instance) =>
    <String, dynamic>{
      'full_name': instance.fullName,
      'biography': instance.biography,
      'image_path': instance.imagePath,
      'github_link': instance.githubLink,
      'website_link': instance.websiteLink,
    };
