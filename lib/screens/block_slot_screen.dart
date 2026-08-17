import 'package:flutter/material.dart';
import '../models/slot_model.dart';

class BlockSlotScreen extends StatelessWidget {
  final SlotModel slot;

  const BlockSlotScreen({
    super.key,
    required this.slot,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Color(0xff1B1B1B),
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(35),
        ),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Center(
              child: Container(
                width: 60,
                height: 6,
                decoration: BoxDecoration(
                  color: Colors.white38,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              "Block Time Slot",
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              slot.time,
              style: const TextStyle(
                color: Colors.orange,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              "Select the reason for blocking this slot",
              style: TextStyle(
                color: Colors.white70,
                fontSize: 15,
              ),
            ),

            const SizedBox(height: 30),

            // label shown to user, value sent to backend (must match BlockReason enum)
            reasonButton(context, Colors.blue, Icons.calendar_today,
                "OFFLINE BOOKING", "OFFLINE_BOOKING"),

            reasonButton(context, Colors.orange, Icons.work,
                "PERSONAL WORK", "PERSONAL_WORK"),

            reasonButton(context, Colors.purple, Icons.flight_takeoff,
                "TRAVEL", "TRAVEL"),

            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  Widget reasonButton(
    BuildContext context,
    Color color,
    IconData icon,
    String label,
    String value,
  ) {
    return GestureDetector(
      onTap: () {
        Navigator.pop(context, value); // pops the enum-shaped value
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: color.withOpacity(.18),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: color),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: color,
              child: Icon(icon, color: Colors.white),
            ),
            const SizedBox(width: 18),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              color: Colors.white,
              size: 18,
            ),
          ],
        ),
      ),
    );
  }
}