// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class CampaignModel {
  final String image;
  final String title;
  final String description;
  final List<String> tags;
  CampaignModel({
    required this.image,
    required this.title,
    required this.description,
    required this.tags,
  });

  CampaignModel copyWith({
    String? image,
    String? title,
    String? description,
    List<String>? tags,
  }) {
    return CampaignModel(
      image: image ?? this.image,
      title: title ?? this.title,
      description: description ?? this.description,
      tags: tags ?? this.tags,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'image': image,
      'title': title,
      'description': description,
      'tags': tags,
    };
  }

  factory CampaignModel.fromMap(Map<String, dynamic> map) {
    return CampaignModel(
      image: map['image'] as String,
      title: map['title'] as String,
      description: map['description'] as String,
      tags: List<String>.from((map['tags'] as List<String>)),
    );
  }

  String toJson() => json.encode(toMap());

  factory CampaignModel.fromJson(String source) =>
      CampaignModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
