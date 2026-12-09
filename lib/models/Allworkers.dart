import 'package:flutter/material.dart';


class Allworkers {
  final String id;
  final String name;
  final String profession;
  final String city;
  final String location;
  final String heroimage;
  final String image;
  final String experience;
  final String wage;
  final num rating;
  final String defaultprevious;
  final String sex;


  Allworkers({
    required this.id,
    required this.name,
    required this.profession,
    required this.city,
    required this.location,
    required this.heroimage,
    required this.image,
    required this.experience,
    required this.wage,
    required this.rating,
    required this.defaultprevious,
    required this.sex,
  });

  factory Allworkers.fromJson(Map<String, dynamic> json) {
    return Allworkers(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      profession: json['profession'] ?? '',
      city: json['city'] ?? '',
      location: json['location'] ?? '',
      heroimage: json['heroimage'] ?? '',
      image: json['image'] ?? '',
      experience: json['experience'] ?? '',
      wage: json['wage'] ?? '',
      rating: json['rating'] ?? 0,
      defaultprevious: json['defaultprevious'] ?? '',
      sex: json['sex'] ?? '',
    );
  }
}
