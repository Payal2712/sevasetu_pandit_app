import 'package:flutter/material.dart';
import '../models/slot_model.dart';

class StatusChip extends StatelessWidget {
  final SlotStatus status;

  const StatusChip({
    super.key,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    Color color;
    String text;
    IconData icon;

    switch (status) {
      case SlotStatus.open:
        color = Colors.green;
        text = "Open";
        icon = Icons.check_circle;
        break;

      case SlotStatus.blockedSelf:
        color = Colors.orange;
        text = "Blocked";
        icon = Icons.block;
        break;

      case SlotStatus.bookedPlatform:
        color = Colors.blue;
        text = "Booked";
        icon = Icons.lock;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 15,
            color: color,
          ),
          const SizedBox(width: 5),
          Text(
            text,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}