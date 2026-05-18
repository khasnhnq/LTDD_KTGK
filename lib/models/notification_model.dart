import 'package:flutter/material.dart';

class NotificationModel {
  final String id;
  final String? avatar;
  final IconData statusIcon;
  final Color badgeColor;
  final String content;
  final String time;
  final bool isSystem;
  final bool showButton;
  final DateTime createdAt;

  NotificationModel({
    required this.id,
    this.avatar,
    required this.statusIcon,
    required this.badgeColor,
    required this.content,
    required this.time,
    this.isSystem = false,
    this.showButton = false,
    required this.createdAt,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['id'] ?? '',
      avatar: json['avatar'],
      statusIcon: _iconFromString(json['statusIcon'] ?? 'location_on'),
      badgeColor: _colorFromString(json['badgeColor'] ?? 'lightGreen'),
      content: json['content'] ?? '',
      time: json['time'] ?? '',
      isSystem: json['isSystem'] ?? false,
      showButton: json['showButton'] ?? false,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'avatar': avatar,
      'statusIcon': _iconToString(statusIcon),
      'badgeColor': _colorToString(badgeColor),
      'content': content,
      'time': time,
      'isSystem': isSystem,
      'showButton': showButton,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  static IconData _iconFromString(String iconName) {
    switch (iconName) {
      case 'location_on':
        return Icons.location_on;
      case 'assignment':
        return Icons.assignment;
      case 'edit':
        return Icons.edit;
      default:
        return Icons.location_on;
    }
  }

  static String _iconToString(IconData icon) {
    if (icon == Icons.location_on) return 'location_on';
    if (icon == Icons.assignment) return 'assignment';
    if (icon == Icons.edit) return 'edit';
    return 'location_on';
  }

  static Color _colorFromString(String colorName) {
    switch (colorName) {
      case 'lightGreen':
        return Colors.lightGreen;
      case 'orange':
        return Colors.orange;
      case 'blue':
        return Colors.blue;
      default:
        return Colors.lightGreen;
    }
  }

  static String _colorToString(Color color) {
    if (color == Colors.lightGreen) return 'lightGreen';
    if (color == Colors.orange) return 'orange';
    if (color == Colors.blue) return 'blue';
    return 'lightGreen';
  }
}

// Mock notifications
List<NotificationModel> mockNotifications = [
  NotificationModel(
    id: 'notif_1',
    avatar: 'assets/images/014.png',
    statusIcon: Icons.location_on,
    badgeColor: Colors.lightGreen,
    content:
        "Tuan Tran accepted your request for the trip in Danang, Vietnam on Jan 20, 2020",
    time: "Jan 16",
    createdAt: DateTime(2020, 1, 16),
  ),
  NotificationModel(
    id: 'notif_2',
    avatar: 'assets/images/015.png',
    statusIcon: Icons.assignment,
    badgeColor: Colors.orange,
    content:
        "Emmy sent you an offer for the trip in Ho Chi Minh, Vietnam on Feb 12, 2020",
    time: "Jan 16",
    createdAt: DateTime(2020, 1, 16),
  ),
  NotificationModel(
    id: 'notif_3',
    isSystem: true,
    statusIcon: Icons.edit,
    badgeColor: Colors.blue,
    content:
        "Thanks! Your trip in Danang, Vietnam on Jan 20, 2020 has been finished. Please leave a review for the guide Tuan Tran.",
    time: "Jan 24",
    showButton: true,
    createdAt: DateTime(2020, 1, 24),
  ),
];
