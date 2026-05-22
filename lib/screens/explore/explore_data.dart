/// Mock data for Explore screen
library;

/// Journey - Top Journeys horizontal list
class JourneyItem {
  final String id;
  final String title;
  final String? imageUrl;
  final double rating;
  final String date;
  final String duration;
  final double price;
  final String location;

  const JourneyItem({
    required this.id,
    required this.title,
    this.imageUrl,
    this.rating = 5,
    required this.date,
    required this.duration,
    required this.price,
    required this.location,
  });
}

/// Explore guide - Best Guides grid
class ExploreGuide {
  final String id;
  final String name;
  final String? imageUrl;
  final String location;
  final double rating;
  final bool isTopGuide;

  const ExploreGuide({
    required this.id,
    required this.name,
    this.imageUrl,
    required this.location,
    this.rating = 5,
    this.isTopGuide = false,
  });
}

/// Experience - Top Experiences horizontal list
class ExperienceItem {
  final String id;
  final String title;
  final String? imageUrl;
  final String guideName;
  final String? guideAvatarUrl;
  final String location;

  const ExperienceItem({
    required this.id,
    required this.title,
    this.imageUrl,
    required this.guideName,
    this.guideAvatarUrl,
    required this.location,
  });
}

/// Featured tour - vertical list
class FeaturedTourItem {
  final String id;
  final String title;
  final String? imageUrl;
  final double rating;
  final String date;
  final String duration;
  final double price;

  const FeaturedTourItem({
    required this.id,
    required this.title,
    this.imageUrl,
    this.rating = 5,
    required this.date,
    required this.duration,
    required this.price,
  });
}

/// Travel news item
class TravelNewsItem {
  final String id;
  final String title;
  final String date;
  final String? imageUrl;

  const TravelNewsItem({
    required this.id,
    required this.title,
    required this.date,
    this.imageUrl,
  });
}

/// Explore mock data
class ExploreData {
  static final List<JourneyItem> journeys = [
    const JourneyItem(
      id: 'tour-1',
      title: 'Đà Nẵng - Đà Lạt - Hội An',
      date: '20 Th1, 2020',
      duration: '3 ngày',
      price: 800,
      location: 'Việt Nam',
    ),
    const JourneyItem(
      id: 'tour-2',
      title: 'Thái Lan',
      date: '20 Th1, 2020',
      duration: '3 ngày',
      price: 800,
      location: 'Thái Lan',
    ),
  ];

  static final List<ExploreGuide> guides = [
    const ExploreGuide(
      id: 'guide-1',
      name: 'Tuấn Trần',
      location: 'Đà Nẵng, Việt Nam',
      isTopGuide: true,
    ),
    const ExploreGuide(
      id: 'guide-2',
      name: 'Emmy',
      location: 'Hà Nội, Việt Nam',
    ),
    const ExploreGuide(
      id: 'guide-1',
      name: 'Linh Hama',
      location: 'Đà Nẵng, Việt Nam',
    ),
    const ExploreGuide(
      id: 'guide-2',
      name: 'Khải Hề',
      location: 'TP.HCM, Việt Nam',
    ),
  ];

  static final List<ExperienceItem> experiences = [
    const ExperienceItem(
      id: 'e1',
      title: 'Tour xe đạp 2 giờ khám phá Hội An',
      guideName: 'Tuấn Trần',
      location: 'Hội An, Việt Nam',
    ),
    const ExperienceItem(
      id: 'e2',
      title: '1 ngày tại Bà Nà Hills',
      guideName: 'Linh Hama',
      location: 'Đà Nẵng, Việt Nam',
    ),
  ];

  static final List<FeaturedTourItem> featuredTours = [
    const FeaturedTourItem(
      id: 'tour-1',
      title: 'Đà Nẵng - Đà Lạt - Hội An',
      date: '20 Th1, 2020',
      duration: '3 ngày',
      price: 800,
    ),
    const FeaturedTourItem(
      id: 'tour-2',
      title: 'Melbourne - Sydney',
      date: '20 Th1, 2020',
      duration: '3 ngày',
      price: 800,
    ),
    const FeaturedTourItem(
      id: 'tour-1',
      title: 'Hà Nội - Vịnh Hạ Long',
      date: '20 Th1, 2020',
      duration: '3 ngày',
      price: 280,
    ),
  ];

  static final List<TravelNewsItem> travelNews = [
    const TravelNewsItem(
      id: 'n1',
      title: 'Điểm đến mới tại Đà Nẵng',
      date: '5 Th2, 2020',
    ),
    const TravelNewsItem(
      id: 'n2',
      title: 'Chuyến bay 3D',
      date: '5 Th2, 2020',
    ),
    const TravelNewsItem(
      id: 'n3',
      title: 'Khám phá Hàn Quốc dịp Tết',
      date: '20 Th1, 2020',
    ),
  ];
}
