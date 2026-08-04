import 'package:flutter/material.dart';

import '../data/calendar_data.dart';
import '../models/slot_model.dart';
import '../theme/app_colors.dart';
import '../widgets/custom_calendar.dart';
import '../widgets/slot_card.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int selectedDay =  DateTime.now().day;

  List<SlotModel> currentSlots = [];

  @override
  void initState() {
    super.initState();
    currentSlots = List.from(getSlots(selectedDay));
  }

  void updateSelectedDay(DateTime date) {
    setState(() {
      selectedDay = date.day;
      currentSlots = List.from(getSlots(selectedDay));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          "Pandit Availability",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [

          CustomCalendar(
            onDaySelected: updateSelectedDay,
          ),

          const SizedBox(height: 25),

          Text(
            "Time Slots for Aug $selectedDay, 2026",
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 18),

          ...currentSlots.asMap().entries.map((entry) {
  int index = entry.key;
  SlotModel slot = entry.value;

  return SlotCard(
    slot: slot,

    onBlocked: (reason) {
      setState(() {

        currentSlots[index] = SlotModel(
          id: slot.id,
          date: slot.date,
          endTime: slot.endTime,
          startTime: slot.startTime,
          status: SlotStatus.offline,
        );

        dayStatus[selectedDay] = DayStatus.offline;

      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Slot blocked: $reason"),
        ),
      );
    },
  );
}),
        ],
      ),
    );
  }
}