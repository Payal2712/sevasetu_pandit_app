import 'package:flutter/material.dart';
import '../data/calendar_data.dart';
import '../theme/app_colors.dart';

class CalendarDay extends StatelessWidget {
  final int day;
  final bool selected;
  final VoidCallback onTap;

  const CalendarDay({
    super.key,
    required this.day,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    DayStatus status = dayStatus[day] ?? DayStatus.available;

    Color boxColor;

    switch (status) {
      case DayStatus.available:
        boxColor = AppColors.available;
        break;

      case DayStatus.booked:
        boxColor = AppColors.booked;
        break;

      case DayStatus.offline:
        boxColor = AppColors.offline;
        break;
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