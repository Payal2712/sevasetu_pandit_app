import 'package:flutter/material.dart';
import 'package:sevasetu_pandit_app/services/api_service.dart';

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
// inside _DashboardScreenState
bool isLoading = false;

Future<void> _handleAction() async {
  setState(() => isLoading = true);

  try {
    final result = await ApiService().scheduleDefault();
    print(result);

    if (!mounted) return; // guard after async gap

    setState(() {
      // update state based on result, e.g. refresh slots
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Action successful")),
    );
  } catch (e) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Failed: $e")),
    );
  } finally {
    if (mounted) setState(() => isLoading = false);
  }
}

  @override
  void initState() {
    super.initState();
    
  }

  void updateSelectedDay(DateTime date,List<SlotModel> allSlots) {
    print("tapped date: $date, allSlots length: ${allSlots.length}");
    setState(() {
      selectedDay = date.day;
      currentSlots = allSlots.where((slot) =>
        slot.date.day == selectedDay &&
        slot.date.month == date.month &&
        slot.date.year == date.year
      ).toList();
    });
    print("currentSlots length: ${currentSlots.length}"); 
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
            onDaySelected: (date, slots) => updateSelectedDay(date, slots),
          ),
          const SizedBox(height: 25),
          Align(
          alignment: Alignment.centerLeft,
          child: SizedBox(
          height: 32,
          child: ElevatedButton(
                  onPressed: isLoading ? null : _handleAction,
                  style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  minimumSize: Size.zero, // removes default min button size
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                  child: isLoading
                ? const SizedBox(
                height: 14,
                width: 14,
                child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                )
                : const Text("Schedule Default", style: TextStyle(fontSize: 13)),
              ),
               ),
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
          status: SlotStatus.blockedSelf,
        );


      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Slot blocked: $reason"),
        ),
      );
    },
    onUnblocked: () {
    setState(() {
      currentSlots[index] = SlotModel(
        id: slot.id,
        date: slot.date,
        endTime: slot.endTime,
        startTime: slot.startTime,
        status: SlotStatus.open,
      );
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Slot unblocked")),
    );
  },
  );
}),
        ],
      ),
    );
  }
}