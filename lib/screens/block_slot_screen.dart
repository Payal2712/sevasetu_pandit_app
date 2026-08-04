import 'package:flutter/material.dart';

class BlockSlotScreen extends StatefulWidget {
  const BlockSlotScreen({super.key});

  @override
  State<BlockSlotScreen> createState() => _BlockSlotScreenState();
}

class _BlockSlotScreenState extends State<BlockSlotScreen> {
  int selectedSlot = -1;

  final List<String> slots = [
    "08:00 AM\n10:00 AM",
    "10:00 AM\n12:00 PM",
    "02:00 PM\n04:00 PM",
    "04:00 PM\n06:00 PM",
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * .75,
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Color(0xff1B1B1B),
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(35),
        ),
      ),
      child: SingleChildScrollView(
        child: Column(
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

            const SizedBox(height: 20),

            const Text(
              "Select Slot to Block",
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: slots.length,
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 2.2,
              ),
              itemBuilder: (context, index) {
                bool isSelected = selectedSlot == index;

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedSlot = index;
                    });
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    decoration: BoxDecoration(
                      color:
                          isSelected ? Colors.orange : Colors.green,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Center(
                      child: Text(
                        slots[index],
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 35),

            const Text(
              "Block Time Slot",
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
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

            reasonButton(
              Colors.blue,
              Icons.calendar_today,
              "OFFLINE BOOKING",
            ),

            reasonButton(
              Colors.orange,
              Icons.work,
              "PERSONAL WORK",
            ),

            reasonButton(
              Colors.purple,
              Icons.flight_takeoff,
              "TRAVEL",
            ),
          ],
        ),
      ),
    );
  }

  Widget reasonButton(
    Color color,
    IconData icon,
    String title,
  ) {
    return GestureDetector(
      onTap: () {
        if (selectedSlot == -1) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Please select a slot first."),
            ),
          );
          return;
        }

        Navigator.pop(
          context,
          {
            "slot": slots[selectedSlot],
            "reason": title,
          },
        );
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
              child: Icon(
                icon,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 18),
            Expanded(
              child: Text(
                title,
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