/// Application-wide constants
/// API URLs, asset paths, and config values.
library;

/// API base URL - replace with real API when ready
const String apiBaseUrl = 'https://api.fellow4u.com/v1';

/// Asset path prefixes for easy replacement from Figma
/// Usage: AppAssets.images.logo
class AppAssets {
  AppAssets._();

  static const _images = 'assets/images';
  static const _icons = 'assets/icons';

  static const String placeholderAvatar = '$_images/placeholder_avatar.png';
  static const String placeholderTour = '$_images/placeholder_tour.png';
  static const String placeholderBanner = '$_images/placeholder_banner.png';
  static const String logo = '$_images/logo.png';
  static const String headerGuides = '$_images/header_guides.png';
  static const String headerTours = '$_images/header_tours.png';
}

/// Header image URLs - thay bằng link ảnh của bạn
class HeaderImageUrls {
  HeaderImageUrls._();

  /// Link ảnh header màn Guides-More
  static const String guides =
      'https://images.unsplash.com/photo-1529156069898-49953e39b3ac?w=800&q=80';

  /// Link ảnh header màn Tours-More
  static const String tours =
      'https://images.unsplash.com/photo-1488646953014-85cb44e25828?w=800&q=80';
}
