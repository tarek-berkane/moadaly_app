import 'package:json_annotation/json_annotation.dart';

part 'contributors_model.g.dart';

@JsonSerializable()
class ContributorsModel {
  @JsonKey(name: "full_name")
  final String fullName;
  @JsonKey(name: "biography")
  final String biography;
  @JsonKey(name: "image_path")
  final String? imagePath;
  @JsonKey(name: "github_link")
  final String? githubLink;
  @JsonKey(name: "website_link")
  final String? websiteLink;

  ContributorsModel({
    required this.fullName,
    required this.biography,
    this.imagePath,
    this.githubLink,
    this.websiteLink,
  });

  ContributorsModel copyWith({
    String? fullName,
    String? biography,
    String? imagePath,
    String? githubLink,
    String? websiteLink,
  }) => ContributorsModel(
    fullName: fullName ?? this.fullName,
    biography: biography ?? this.biography,
    imagePath: imagePath ?? this.imagePath,
    githubLink: githubLink ?? this.githubLink,
    websiteLink: websiteLink ?? this.websiteLink,
  );

  factory ContributorsModel.fromJson(Map<String, dynamic> json) => _$ContributorsModelFromJson(json);

  Map<String, dynamic> toJson() => _$ContributorsModelToJson(this);

  static List<ContributorsModel> fromJsonList(List<Map<String, dynamic>> jsonList) {
    return jsonList.map((i) => ContributorsModel.fromJson(i)).toList();
  }
}
