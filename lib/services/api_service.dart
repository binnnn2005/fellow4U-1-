/// API Service - handles REST API communication
/// Replace mock implementation with real HTTP calls when backend is ready
library;

import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/guide_model.dart';
import '../models/tour_model.dart';
import '../models/trip_model.dart';
import '../models/user_model.dart';
import '../models/message_model.dart';
import '../utils/app_constants.dart';

class ApiService {
  static final ApiService _instance = ApiService._();
  factory ApiService() => _instance;

  ApiService._();

  String _authToken = '';

  void setAuthToken(String token) => _authToken = token;
  void clearAuthToken() => _authToken = '';

  Map<String, String> get _headers => {
        'Content-Type': 'application/json',
        if (_authToken.isNotEmpty) 'Authorization': 'Bearer $_authToken',
      };

  // ========== Auth ==========
  Future<UserModel> signIn(String email, String password) async {
    // Mock - replace with: await http.post(Uri.parse('$apiBaseUrl/auth/signin'), ...)
    await Future.delayed(const Duration(milliseconds: 500));
    return const UserModel(
      id: 'user-1',
      email: 'yoojin@gmail.com',
      displayName: 'Yoo Jin',
      firstName: 'Yoo',
      lastName: 'Jin',
      avatarUrl: 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=200',
    );
  }

  Future<UserModel> signUp(String email, String password, String displayName) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return UserModel(
      id: 'user-${DateTime.now().millisecondsSinceEpoch}',
      email: email,
      displayName: displayName,
    );
  }

  // ========== Tours ==========
  Future<List<TourModel>> getTours({String? search, String? location}) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return MockData.tours;
  }

  Future<TourModel> getTourById(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return MockData.tours.firstWhere(
      (t) => t.id == id,
      orElse: () => MockData.tours.first,
    );
  }

  // ========== Guides ==========
  Future<List<GuideModel>> getGuides() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return MockData.guides;
  }

  // ========== Trips ==========
  Future<List<TripModel>> getMyTrips(String userId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return MockData.trips;
  }

  Future<List<TripModel>> getCurrentTrips(String userId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return MockData.currentTrips;
  }

  Future<List<TripModel>> getNextTrips(String userId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return MockData.nextTrips;
  }

  Future<List<TripModel>> getPastTrips(String userId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return MockData.pastTrips;
  }

  Future<List<TourModel>> getWishlistTours(String userId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return MockData.wishlistTours;
  }

  // ========== Chat ==========
  Future<List<MessageModel>> getMessages(String guideId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return MockData.messages;
  }

  Future<MessageModel> sendMessage(String guideId, String content) async {
    await Future.delayed(const Duration(milliseconds: 100));
    return MessageModel(
      id: 'msg-${DateTime.now().millisecondsSinceEpoch}',
      content: content,
      sender: MessageSender.user,
      timestamp: DateTime.now(),
    );
  }
}

/// Dummy data - replace with real API responses
class MockData {
  static final List<GuideModel> guides = [
    const GuideModel(
      id: 'guide-1',
      name: 'Tuấn Trần',
      avatarUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200&q=80',
      rating: 5,
      reviewCount: 107,
      languages: ['Tiếng Việt', 'English'],
      bio: 'Hướng dẫn viên tại Đà Nẵng',
      location: 'Đà Nẵng, Việt Nam',
    ),
    const GuideModel(
      id: 'guide-2',
      name: 'Emmy',
      avatarUrl: 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=200&q=80',
      rating: 5,
      reviewCount: 107,
      languages: ['Tiếng Việt', 'English'],
      bio: 'Hướng dẫn viên tại Hà Nội',
      location: 'Hà Nội, Việt Nam',
    ),
    const GuideModel(
      id: 'guide-3',
      name: 'Linh Hana',
      avatarUrl: 'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=200&q=80',
      rating: 5,
      reviewCount: 107,
      languages: ['Tiếng Việt'],
      bio: 'Hướng dẫn viên tại Đà Nẵng',
      location: 'Đà Nẵng, Việt Nam',
    ),
    const GuideModel(
      id: 'guide-4',
      name: 'Khải Hồ',
      avatarUrl: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=200&q=80',
      rating: 5,
      reviewCount: 107,
      languages: ['Tiếng Việt', 'English'],
      bio: 'Hướng dẫn viên tại TP.HCM',
      location: 'TP.HCM, Việt Nam',
    ),
  ];

  static final List<TourModel> tours = [
    TourModel(
      id: 'tour-1',
      title: 'Đà Nẵng - Bà Nà - Hội An',
      description: 'Khám phá Đà Nẵng, Bà Nà Hills và phố cổ Hội An.',
      imageUrl: 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=600&q=80',
      guide: guides[0],
      price: 400,
      duration: '3 ngày',
      rating: 5,
      reviewCount: 1247,
      location: 'Đà Nẵng, Việt Nam',
    ),
    TourModel(
      id: 'tour-2',
      title: 'Melbourne - Sydney',
      description: 'Hành trình khám phá hai thành phố nổi tiếng nước Úc.',
      imageUrl: 'https://images.unsplash.com/photo-1523482580671-f216baa6d836?w=600&q=80',
      guide: guides[1],
      price: 600,
      duration: '3 ngày',
      rating: 5,
      reviewCount: 1247,
      location: 'Australia',
    ),
    TourModel(
      id: 'tour-3',
      title: 'Hà Nội - Vịnh Hạ Long',
      description: 'Khám phá Hà Nội và vịnh Hạ Long di sản thế giới.',
      imageUrl: 'https://images.unsplash.com/photo-1559827260-dc66d52bef19?w=600&q=80',
      guide: guides[2],
      price: 300,
      duration: '3 ngày',
      rating: 5,
      reviewCount: 1247,
      location: 'Hà Nội, Việt Nam',
    ),
  ];

  static final List<TripModel> currentTrips = [
    TripModel(
      id: 'trip-current-1',
      tour: TourModel(
        id: 'tour-dragon',
        title: 'Tour Cầu Rồng',
        description: 'Khám phá Cầu Rồng Đà Nẵng',
        imageUrl: 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=600',
        guide: guides[0],
        price: 150,
        duration: '2 giờ',
        rating: 5,
        reviewCount: 500,
        location: 'Đà Nẵng, Việt Nam',
      ),
      date: DateTime.now(),
      guests: 2,
      status: TripStatus.ongoing,
      timeFrom: '13:00',
      timeTo: '15:00',
    ),
  ];

  static final List<TripModel> nextTrips = [
    TripModel(
      id: 'trip-next-1',
      tour: TourModel(
        id: 'tour-hoguom',
        title: 'Tour Hồ Gươm',
        description: 'Khám phá Hồ Gươm',
        imageUrl: 'https://images.unsplash.com/photo-1559827260-dc66d52bef19?w=600',
        guide: guides[1],
        price: 100,
        duration: '2 giờ',
        rating: 5,
        reviewCount: 300,
        location: 'Hà Nội, Việt Nam',
      ),
      date: DateTime(2025, 2, 5),
      guests: 1,
      status: TripStatus.upcoming,
      timeFrom: '09:00',
      timeTo: '11:00',
    ),
    TripModel(
      id: 'trip-next-2',
      tour: TourModel(
        id: 'tour-mausoleum',
        title: 'Lăng Chủ tịch Hồ Chí Minh',
        description: 'Tham quan Lăng Bác',
        imageUrl: 'https://images.unsplash.com/photo-1528127269322-539801943592?w=600',
        guide: guides[1],
        price: 80,
        duration: '1.5 giờ',
        rating: 5,
        reviewCount: 200,
        location: 'Hà Nội, Việt Nam',
      ),
      date: DateTime(2025, 2, 8),
      guests: 2,
      status: TripStatus.upcoming,
      timeFrom: '14:00',
      timeTo: '15:30',
    ),
    TripModel(
      id: 'trip-next-3',
      tour: TourModel(
        id: 'tour-ducba',
        title: 'Nhà thờ Đức Bà',
        description: 'Tham quan Nhà thờ Đức Bà Sài Gòn',
        imageUrl: 'https://images.unsplash.com/photo-1513326738677-b964603b136d?w=600',
        guide: guides[3],
        price: 120,
        duration: '2 giờ',
        rating: 5,
        reviewCount: 400,
        location: 'TP.HCM, Việt Nam',
      ),
      date: DateTime(2025, 2, 12),
      guests: 3,
      status: TripStatus.upcoming,
      waitingForOffers: true,
      pendingGuideCount: 3,
    ),
    TripModel(
      id: 'trip-next-4',
      tour: TourModel(
        id: 'tour-mausoleum2',
        title: 'Lăng Chủ tịch Hồ Chí Minh',
        description: 'Tham quan Lăng Bác',
        imageUrl: 'https://images.unsplash.com/photo-1528127269322-539801943592?w=600',
        guide: guides[1],
        price: 80,
        duration: '1.5 giờ',
        rating: 5,
        reviewCount: 200,
        location: 'Hà Nội, Việt Nam',
      ),
      date: DateTime(2025, 2, 10),
      guests: 1,
      status: TripStatus.upcoming,
      timeFrom: '10:00',
      timeTo: '11:30',
      guideRejected: true,
    ),
  ];

  static final List<TripModel> pastTrips = [
    TripModel(
      id: 'trip-past-1',
      tour: TourModel(
        id: 'tour-quoctu',
        title: 'Văn Miếu Quốc Tử Giám',
        description: 'Tham quan Văn Miếu',
        imageUrl: 'https://images.unsplash.com/photo-1528127269322-539801943592?w=600',
        guide: guides[1],
        price: 90,
        duration: '2 giờ',
        rating: 5,
        reviewCount: 250,
        location: 'Hà Nội, Việt Nam',
      ),
      date: DateTime(2025, 1, 15),
      guests: 2,
      status: TripStatus.completed,
    ),
    TripModel(
      id: 'trip-past-2',
      tour: TourModel(
        id: 'tour-doclap',
        title: 'Dinh Độc Lập',
        description: 'Tham quan Dinh Độc Lập',
        imageUrl: 'https://images.unsplash.com/photo-1513326738677-b964603b136d?w=600',
        guide: guides[3],
        price: 100,
        duration: '2 giờ',
        rating: 5,
        reviewCount: 180,
        location: 'TP.HCM, Việt Nam',
      ),
      date: DateTime(2025, 1, 10),
      guests: 1,
      status: TripStatus.completed,
    ),
  ];

  static final List<TourModel> wishlistTours = [tours[1], tours[2]];

  static final List<TripModel> trips = [
    ...currentTrips,
    ...nextTrips,
    ...pastTrips,
  ];

  static final List<MessageModel> messages = [
    MessageModel(
      id: 'm1',
      content: 'Hello! When does the tour start?',
      sender: MessageSender.user,
      timestamp: DateTime.now().subtract(const Duration(hours: 1)),
    ),
    MessageModel(
      id: 'm2',
      content: 'Hi! The tour starts at 10:00 AM. See you there!',
      sender: MessageSender.guide,
      timestamp: DateTime.now().subtract(const Duration(minutes: 55)),
    ),
  ];
}
