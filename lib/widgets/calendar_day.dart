import 'package:flutter/material.dart';
import '../models/slot_model.dart';
import '../theme/app_colors.dart';

class CalendarDay extends StatelessWidget {
  final int day;
  final bool selected;
  final List<SlotModel> monthSlots;
  final VoidCallback onTap;

  const CalendarDay({
    super.key,
    required this.day,
    required this.selected,
    required this.monthSlots,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color boxColor = AppColors.available;

    final daySlots =
        monthSlots.where((slot) => slot.date.day == day).toList();

    if (daySlots.any((slot) => slot.status == SlotStatus.bookedPlatform)) {
      boxColor = AppColors.booked;
    } else if (daySlots.any((slot) => slot.status == SlotStatus.blockedSelf)) {
      boxColor = AppColors.offline;
    } else {
      boxColor = AppColors.available;
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          color: selected ? AppColors.selected : boxColor,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: Colors.grey.shade300,
            width: 0.5,
          ),
        ),
        child: Center(
          child: Text(
            "$day",
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: selected ? Colors.white : Colors.black87,
            ),
          ),
        ),
      ),
    );
  }
}