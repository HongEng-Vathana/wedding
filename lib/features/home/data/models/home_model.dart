import 'package:wedding/features/home/domain/entities/home_item.dart';

class HomeModel {
  const HomeModel({
    required this.id,
    required this.title,
    required this.description,
    this.imageUrl,
  });

  final String id;
  final String title;
  final String description;
  final String? imageUrl;

  factory HomeModel.fromJson(Map<String, dynamic> json) => HomeModel(
        id: json['id'].toString(),
        title: json['title'] as String? ?? '',
        description: json['description'] as String? ?? '',
        imageUrl: json['image_url'] as String?,
      );

  HomeItem toEntity() => HomeItem(
        id: id,
        title: title,
        description: description,
        imageUrl: imageUrl,
      );
}
