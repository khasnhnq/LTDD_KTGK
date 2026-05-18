import 'package:flutter/foundation.dart';

class ProductModel {
  final String id;
  final String journeyId;
  final String name;
  final String? description;
  final double price;
  final String currency;
  final String image;
  final DateTime createdAt;

  const ProductModel({
    required this.id,
    required this.journeyId,
    required this.name,
    this.description,
    required this.price,
    this.currency = 'USD',
    required this.image,
    required this.createdAt,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] ?? '',
      journeyId: json['journeyId'] ?? '',
      name: json['name'] ?? '',
      description: json['description'],
      price: (json['price'] is num) ? (json['price'] as num).toDouble() : 0.0,
      currency: json['currency'] ?? 'USD',
      image: json['image'] ?? '',
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'journeyId': journeyId,
      'name': name,
      'description': description,
      'price': price,
      'currency': currency,
      'image': image,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  ProductModel copyWith({
    String? name,
    String? description,
    double? price,
    String? image,
  }) {
    return ProductModel(
      id: id,
      journeyId: journeyId,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      currency: currency,
      image: image ?? this.image,
      createdAt: createdAt,
    );
  }
}

