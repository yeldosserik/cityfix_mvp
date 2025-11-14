import 'package:flutter/material.dart';
import '../models/ticket.dart';

class TicketMarker extends StatelessWidget {
  final TicketCategory category;

  const TicketMarker({
    super.key,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: Colors.red,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 3),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Center(
        child: Text(
          getCategoryIcon(category),
          style: const TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}
