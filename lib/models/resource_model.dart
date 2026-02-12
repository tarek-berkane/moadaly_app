import 'package:json_annotation/json_annotation.dart';

part 'resource_model.g.dart';

@JsonSerializable()
class ResourceModel {
  @JsonKey(name: "title")
  final String title;
  @JsonKey(name: "description")
  final String description;
  @JsonKey(name: "url")
  final String url;

  ResourceModel({
    required this.title,
    required this.description,
    required this.url,
  });

  ResourceModel copyWith({
    String? title,
    String? description,
    String? url,
  }) => ResourceModel(
    title: title ?? this.title,
    description: description ?? this.description,
    url: url ?? this.url,
  );

  static List<ResourceModel> fromJsonList(List<Map<String, dynamic>> jsonList) {
    return jsonList.map((i) => ResourceModel.fromJson(i)).toList();
  }

  factory ResourceModel.fromJson(Map<String, dynamic> json) => _$ResourceModelFromJson(json);

  Map<String, dynamic> toJson() => _$ResourceModelToJson(this);
}
