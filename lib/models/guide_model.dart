/// Guide model - represents local guide offering tours
library;

class GuideModel {
  final String id;
  final String name;
  final String? avatarUrl;
  final double rating;
  final int reviewCount;
  final List<String> languages;
  final String? bio;
  final String? location;

  const GuideModel({
    required this.id,
    required this.name,
    this.avatarUrl,
    this.rating = 0,
    this.reviewCount = 0,
    this.languages = const [],
    this.bio,
    this.location,
  });

  factory GuideModel.fromJson(Map<String, dynamic> json) {
    return GuideModel(
      id: json['id'] as String,
      name: json['name'] as String,
      avatarUrl: json['avatar_url'] as String?,
      rating: (json['rating'] as num?)?.toDouble() ?? 0,
      reviewCount: json['review_count'] as int? ?? 0,
      languages: (json['languages'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      bio: json['bio'] as String?,
      location: json['location'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'avatar_url': avatarUrl,
        'rating': rating,
        'review_count': reviewCount,
        'languages': languages,
        'bio': bio,
        'location': location,
      };
}
