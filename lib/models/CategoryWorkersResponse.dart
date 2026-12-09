import './Allworkers.dart';

class CategoryWorkersResponse {
  final String id;
  final String heroimage;
  final String category;
  final String description;
  final String detail;
  final List<Allworkers> workers;

  CategoryWorkersResponse({
    required this.id,
    required this.heroimage,
    required this.category,
    required this.description,
    required this.detail,
    required this.workers,
  });

  factory CategoryWorkersResponse.fromJson(
      Map<String, dynamic> json,
      ) {
    return CategoryWorkersResponse(
      id: json['id'] ?? '',
      heroimage: json['heroimage'] ?? '',
      category: json['category'] ?? '',
      description: json['description'] ?? '',
      detail: json['detail'] ?? '',
      workers: (json['workers'] as List<dynamic>? ?? [])
          .map(
            (worker) => Allworkers.fromJson(
          worker as Map<String, dynamic>,
        ),
      )
          .toList(),
    );
  }
}