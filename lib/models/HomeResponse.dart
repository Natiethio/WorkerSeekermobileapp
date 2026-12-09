import './service_category.dart';
import './TopRatedWorker.dart';

class HomeResponse {
  final String heroimage;
  final List<ServiceCategory> categories;
  final List<TopRatedWorker> topRatedWorkers;

  HomeResponse({
    required this.heroimage,
    required this.categories,
    required this.topRatedWorkers,
  });

  factory HomeResponse.fromJson(Map<String, dynamic> json) {
    return HomeResponse(
      heroimage: json['heroimage'] ?? '',
      categories: (json['categories'] as List<dynamic>? ?? [])
          .map(
            (category) => ServiceCategory.fromJson(
          category as Map<String, dynamic>,
        ),
      )
          .toList(),

      topRatedWorkers:
      (json['topRatedWorkers'] as List<dynamic>? ?? [])
          .map(
            (worker) => TopRatedWorker.fromJson(
          worker as Map<String, dynamic>,
        ),
      )
          .toList(),
    );
  }
}