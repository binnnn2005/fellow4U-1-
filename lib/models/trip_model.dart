/// Trip model - represents a booked trip by user
library;

import 'tour_model.dart';

enum TripStatus { upcoming, ongoing, completed, cancelled }

class TripModel {
  final String id;
  final TourModel tour;
  final DateTime date;
  final int guests;
  final TripStatus status;
  final String? timeFrom;
  final String? timeTo;
  final bool guideRejected;
  final bool waitingForOffers;
  final int? pendingGuideCount;

  const TripModel({
    required this.id,
    required this.tour,
    required this.date,
    this.guests = 1,
    this.status = TripStatus.upcoming,
    this.timeFrom,
    this.timeTo,
    this.guideRejected = false,
    this.waitingForOffers = false,
    this.pendingGuideCount,
  });

  factory TripModel.fromJson(Map<String, dynamic> json) {
    return TripModel(
      id: json['id'] as String,
      tour: TourModel.fromJson(json['tour'] as Map<String, dynamic>),
      date: DateTime.parse(json['date'] as String),
      guests: json['guests'] as int? ?? 1,
      status: TripStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => TripStatus.upcoming,
      ),
      timeFrom: json['time_from'] as String?,
      timeTo: json['time_to'] as String?,
      guideRejected: json['guide_rejected'] as bool? ?? false,
      waitingForOffers: json['waiting_for_offers'] as bool? ?? false,
      pendingGuideCount: json['pending_guide_count'] as int?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'tour': tour.toJson(),
        'date': date.toIso8601String(),
        'guests': guests,
        'status': status.name,
        'time_from': timeFrom,
        'time_to': timeTo,
        'guide_rejected': guideRejected,
        'waiting_for_offers': waitingForOffers,
        'pending_guide_count': pendingGuideCount,
      };
}
