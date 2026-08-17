import 'package:flutter/material.dart';
import 'package:sevasetu_pandit_app/models/slot_model.dart';

import '../data/calendar_data.dart';
import 'calendar_day.dart';

class CustomCalendar extends StatefulWidget {
   final void Function(DateTime, List<SlotModel>) onDaySelected;

  const CustomCalendar({
    super.key,
    required this.onDaySelected,
  });

  @override

  State<CustomCalendar> createState() => _CustomCalendarState();
}

class _CustomCalendarState extends State<CustomCalendar> {
  DateTime currentMonth = DateTime(
  DateTime.now().year,
  DateTime.now().month,
);

  int selectedDay =  DateTime.now().day;

  final List<String> weekDays = const [
    "SUN",
    "MON",
    "TUE",
    "WED",
    "THU",
    "FRI",
    "SAT",
  ];
  List<SlotModel> monthSlots = [];
  @override
  
  void initState() {
    super.initState();
    _loadSlots();
  }
  void _loadSlots() async {
  try {
    final slots = await getMonthlySlots(currentMonth);
    if (!mounted) return;
    setState(() => monthSlots = slots);

    // keep parent in sync with whatever day is currently selected
    widget.onDaySelected(
      DateTime(currentMonth.year, currentMonth.month, selectedDay),
      monthSlots,
    );
  } catch (e) {
    if (!mounted) return;
    setState(() => monthSlots = []);
  }
}
  Widget build(BuildContext context) {
    int daysInMonth =
        DateTime(currentMonth.year, currentMonth.month + 1, 0).day;

    int firstWeekday =
        DateTime(currentMonth.year, currentMonth.month, 1).weekday % 7;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        children: [

          /// Month Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [

              IconButton(
                icon: const Icon(Icons.chevron_left),
                onPressed: () {
                  setState(() {
                    currentMonth = DateTime(
                      currentMonth.year,
                      currentMonth.month - 1,
                    );
                    
                  });
                  _loadSlots();
                },
              ),

              Text(
                "${_monthName(currentMonth.month)} ${currentMonth.year}",
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              IconButton(
                icon: const Icon(Icons.chevron_right),
                onPressed: () {
                  setState(() {
                    currentMonth = DateTime(
                      currentMonth.year,
                      currentMonth.month + 1,
                    );
                    
                  });
                  _loadSlots();
                },
              ),
            ],
          ),

          const SizedBox(height: 20),

          /// Week Days
          Row(
            children: weekDays
                .map(
                  (e) => Expanded(
                    child: Center(
                      child: Text(
                        e,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ),
                )
                .toList(),
          ),

          const SizedBox(height: 12),

          /// Calendar Grid

          /// Calendar Grid
GridView.builder(
  shrinkWrap: true,
  physics: const NeverScrollableScrollPhysics(),

  itemCount: firstWeekday + daysInMonth,

  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 7,

    // Makes boxes smaller
    childAspectRatio: 1.15,

    // Space between boxes
    crossAxisSpacing: 4,
    mainAxisSpacing: 4,
  ),

  itemBuilder: (context, index) {
    if (index < firstWeekday) {
      return const SizedBox();
    }

    int day = index - firstWeekday + 1;

    return CalendarDay(
      monthSlots: monthSlots,
      day: day,
      selected: selectedDay == day,
      onTap: () {
        setState(() {
          selectedDay = day;
        });

        widget.onDaySelected(
          DateTime(
            currentMonth.year,
            currentMonth.month,
            day,
          ),
          monthSlots,
        );
      },
    );
  },
),
          /// Legend
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [

              _legend(
                Colors.green.shade300,
                "Available",
              ),

              _legend(
                Colors.yellow.shade700,
                "Offline",
              ),

              _legend(
                Colors.blue.shade300,
                "Booked",
              ),
            ],
          ),
        ],
      ),
    );
  }  Widget _legend(Color color, String text) {
    return Row(
      children: [
        CircleAvatar(
          radius: 6,
          backgroundColor: color,
        ),
        const SizedBox(width: 6),
        Text(
          text,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  String _monthName(int month) {
    const months = [
      "",
      "January",
      "February",
      "March",
      "April",
      "May",
      "June",
      "July",
      "August",
      "September",
      "October",
      "November",
      "December",
    ];

    return months[month];
  }
}