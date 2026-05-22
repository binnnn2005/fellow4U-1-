/// Tour model - represents a tour offered by a guide
library;

import 'guide_model.dart';

class TourModel {
  final String id;
  final String title;
  final String description;
  final String? imageUrl;
  final GuideModel guide;
  final double price;
  final String currency;
  final String duration; // e.g. "4 hours", "Full day"
  final double rating;
  final int reviewCount;
  final String location;

  const TourModel({
    required this.id,
    required this.title,
    required this.description,
    this.imageUrl,
    required this.guide,
    required this.price,
    this.currency = 'USD',
    required this.duration,
    this.rating = 0,
    this.reviewCount = 0,
    required this.location,
  });

  factory TourModel.fromJson(Map<String, dynamic> json) {
    return TourModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      imageUrl: json['image_url'] as String?,
      guide: GuideModel.fromJson(json['guide'] as Map<String, dynamic>),
      price: (json['price'] as num).toDouble(),
      currency: json['currency'] as String? ?? 'USD',
      duration: json['duration'] as String,
      rating: (json['rating'] as num?)?.toDouble() ?? 0,
      reviewCount: json['review_count'] as int? ?? 0,
      location: json['location'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'image_url': imageUrl,
        'guide': guide.toJson(),
        'price': price,
        'currency': currency,
        'duration': duration,
        'rating': rating,
        'review_count': reviewCount,
        'location': location,
      };
}
