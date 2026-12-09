import 'package:flutter/material.dart';

class AuthUser {
  final String id;
  final String name;
  final String phone;
  final String email;
  final String role;
  final String profileImage;

  AuthUser({
    required this.id,
    required this.name,
    required this.phone,
    required this.email,
    required this.role,
    required this.profileImage,
  });

  factory AuthUser.fromJson(Map<String, dynamic> json) {
    return AuthUser(
      id: json['id'].toString(),
      name: json['name'] ?? '',
      phone: json['phone'] ?? '',
      email: json['email'].toString(),
      role: json['role'] ?? '',
      profileImage: json['profileImage'] ?? '',
    );
  }
}