import 'package:flutter/material.dart';

class TopRatedWorker {
  final String id;
  final String name;
  final String profession;
  final String wage;
  // final String note;
  final int reviewCount;
  final num rating;
  final String image;
  final String icon;
  final String iconwhite;
  final String sex;

  TopRatedWorker({
    required this.id,
    required this.name,
    required this.profession,
    required this.wage,
    // required this.note,
    required this.reviewCount,
    required this.rating,
    required this.image,
    required this.icon,
    required this.iconwhite,
    required this.sex,
  });

  factory TopRatedWorker.fromJson(Map<String, dynamic> json) {
    return TopRatedWorker(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      profession: json['profession'] ?? '',
      wage: json['wage'] ?? '',
      // note: json['note'] ?? '',
      reviewCount: json['reviewCount'] ?? 0,
      rating: json['rating'] ?? 0,
      image: json['image'] ?? '',
      icon: json['icon'] ?? '',
      iconwhite: json['iconwhite'] ?? '',
      sex: json['sex'] ?? '',
    );
  }
}