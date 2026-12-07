import 'package:flutter/material.dart';

/// Represents the lifecycle status of a campus or community activity.
enum ActivityStatus { open, ongoing, upcoming, completed }

extension ActivityStatusX on ActivityStatus {
  /// Display label in Thai for UI badges and filters.
  String get label {
    switch (this) {
      case ActivityStatus.open:
        return 'เปิดรับสมัคร';
      case ActivityStatus.ongoing:
        return 'กำลังดำเนินการ';
      case ActivityStatus.upcoming:
        return 'ใกล้ถึงวันงาน';
      case ActivityStatus.completed:
        return 'เสร็จสิ้น';
    }
  }

  /// Primary foreground color for badge text and icons.
  Color get foregroundColor {
    switch (this) {
      case ActivityStatus.open:
        return const Color(0xFF047857);
      case ActivityStatus.ongoing:
        return const Color(0xFF1D4ED8);
      case ActivityStatus.upcoming:
        return const Color(0xFFB45309);
      case ActivityStatus.completed:
        return const Color(0xFF475569);
    }
  }

  /// Soft tinted background color for badge pills.
  Color get backgroundColor {
    switch (this) {
      case ActivityStatus.open:
        return const Color(0xFFD1FAE5);
      case ActivityStatus.ongoing:
        return const Color(0xFFDBEAFE);
      case ActivityStatus.upcoming:
        return const Color(0xFFFEF3C7);
      case ActivityStatus.completed:
        return const Color(0xFFE2E8F0);
    }
  }

  /// Status icon paired with the badge label.
  IconData get icon {
    switch (this) {
      case ActivityStatus.open:
        return Icons.how_to_reg_rounded;
      case ActivityStatus.ongoing:
        return Icons.play_circle_fill_rounded;
      case ActivityStatus.upcoming:
        return Icons.schedule_rounded;
      case ActivityStatus.completed:
        return Icons.check_circle_rounded;
    }
  }
}

/// Immutable data model representing a single activity item.
class Activity {
  const Activity({
    required this.id,
    required this.title,
    required this.category,
    required this.dateText,
    required this.timeText,
    required this.location,
    required this.description,
    required this.participants,
    required this.maxParticipants,
    required this.status,
    required this.icon,
    required this.accentColor,
    this.isRegistered = false,
  });

  final String id;
  final String title;
  final String category;
  final String dateText;
  final String timeText;
  final String location;
  final String description;
  final int participants;
  final int maxParticipants;
  final ActivityStatus status;
  final IconData icon;
  final Color accentColor;
  final bool isRegistered;

  double get fillRatio =>
      maxParticipants > 0 ? (participants / maxParticipants).clamp(0.0, 1.0) : 0.0;

  Activity copyWith({
    String? id,
    String? title,
    String? category,
    String? dateText,
    String? timeText,
    String? location,
    String? description,
    int? participants,
    int? maxParticipants,
    ActivityStatus? status,
    IconData? icon,
    Color? accentColor,
    bool? isRegistered,
  }) {
    return Activity(
      id: id ?? this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      dateText: dateText ?? this.dateText,
      timeText: timeText ?? this.timeText,
      location: location ?? this.location,
      description: description ?? this.description,
      participants: participants ?? this.participants,
      maxParticipants: maxParticipants ?? this.maxParticipants,
      status: status ?? this.status,
      icon: icon ?? this.icon,
      accentColor: accentColor ?? this.accentColor,
      isRegistered: isRegistered ?? this.isRegistered,
    );
  }
}
