import 'dart:convert';

import 'package:testov/feature/domain/entity/flat_data.dart';

class FlatLocalModel {
  final String id;
  final String title;
  final int price;
  final int area;
  final int rooms;
  final String city;
  final String image;

  const FlatLocalModel({
    required this.id,
    required this.title,
    required this.price,
    required this.area,
    required this.rooms,
    required this.city,
    required this.image,
  });

  factory FlatLocalModel.fromJson(Map<String, dynamic> json) {
    return FlatLocalModel(
      id: json['id'] as String,
      title: json['title'] as String,
      price: _toInt(json['price']),
      area: _toInt(json['area']),
      rooms: _toInt(json['rooms']),
      city: json['city'] as String,
      image: json['image'] as String,
    );
  }

  FlatEntity toEntity() {
    return FlatEntity(
      id: id,
      title: title,
      price: price,
      area: area,
      rooms: rooms,
      city: city,
      image: image,
    );
  }

  static int _toInt(dynamic value) {
    if (value is int) {
      return value;
    }

    if (value is num) {
      return value.toInt();
    }

    if (value is String) {
      return int.tryParse(value) ?? 0;
    }

    return 0;
  }

  static List<FlatEntity> listFromJson(String jsonString) {
    final dynamic decoded = jsonDecode(jsonString);
    if (decoded is! List) {
      return <FlatEntity>[];
    }

    return decoded
        .whereType<Map<String, dynamic>>()
        .map((e) => FlatLocalModel.fromJson(e).toEntity())
        .toList();
  }
}

