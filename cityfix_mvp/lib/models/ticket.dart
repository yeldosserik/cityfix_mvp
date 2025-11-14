import 'package:flutter/material.dart';

enum TicketStatus {
  pendingApproval,
  inProgress,
  resolved,
  rejected,
}

enum TicketCategory {
  pothole,
  trash,
  graffiti,
  streetlight,
  other,
}

class TicketLocation {
  final double lat;
  final double lng;
  final String address;

  TicketLocation({
    required this.lat,
    required this.lng,
    required this.address,
  });
}

class StatusHistoryEntry {
  final TicketStatus status;
  final DateTime date;

  StatusHistoryEntry({
    required this.status,
    required this.date,
  });
}

class Ticket {
  final String id;
  final String userId;
  final String userName;
  final String photo;
  final String description;
  final TicketCategory category;
  final int confidence;
  final TicketStatus status;
  final TicketLocation location;
  final DateTime createdAt;
  final List<StatusHistoryEntry> statusHistory;

  Ticket({
    required this.id,
    required this.userId,
    required this.userName,
    required this.photo,
    required this.description,
    required this.category,
    required this.confidence,
    required this.status,
    required this.location,
    required this.createdAt,
    required this.statusHistory,
  });
}

// Helper functions
String getStatusLabel(TicketStatus status) {
  switch (status) {
    case TicketStatus.pendingApproval:
      return 'На рассмотрении';
    case TicketStatus.inProgress:
      return 'В работе';
    case TicketStatus.resolved:
      return 'Решено';
    case TicketStatus.rejected:
      return 'Отклонено';
  }
}

String getStatusIcon(TicketStatus status) {
  switch (status) {
    case TicketStatus.pendingApproval:
      return '🟡';
    case TicketStatus.inProgress:
      return '🔵';
    case TicketStatus.resolved:
      return '🟢';
    case TicketStatus.rejected:
      return '🔴';
  }
}

Color getStatusColor(TicketStatus status) {
  switch (status) {
    case TicketStatus.pendingApproval:
      return Colors.orange;
    case TicketStatus.inProgress:
      return Colors.blue;
    case TicketStatus.resolved:
      return Colors.green;
    case TicketStatus.rejected:
      return Colors.red;
  }
}

String getCategoryLabel(TicketCategory category) {
  switch (category) {
    case TicketCategory.pothole:
      return 'Яма';
    case TicketCategory.trash:
      return 'Мусор';
    case TicketCategory.graffiti:
      return 'Граффити';
    case TicketCategory.streetlight:
      return 'Освещение';
    case TicketCategory.other:
      return 'Другое';
  }
}

String getCategoryIcon(TicketCategory category) {
  switch (category) {
    case TicketCategory.pothole:
      return '⚠️';
    case TicketCategory.trash:
      return '🗑️';
    case TicketCategory.graffiti:
      return '🎨';
    case TicketCategory.streetlight:
      return '💡';
    case TicketCategory.other:
      return '📍';
  }
}
