import 'package:flutter/material.dart';

class BottomNav extends StatelessWidget {
  final int currentIndex;

  const BottomNav({
    super.key,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      type: BottomNavigationBarType.fixed,

      selectedItemColor: Colors.blue,
      unselectedItemColor: Colors.grey,

      selectedLabelStyle: const TextStyle(
        fontWeight: FontWeight.bold,
      ),

      items: const [

        BottomNavigationBarItem(
          icon: Icon(Icons.home_rounded),
          label: "Home",
        ),

        BottomNavigationBarItem(
          icon: Icon(Icons.calendar_month_rounded),
          label: "Availability",
        ),

        BottomNavigationBarItem(
          icon: Icon(Icons.book_online_rounded),
          label: "Bookings",
        ),

        BottomNavigationBarItem(
          icon: Icon(Icons.person_rounded),
          label: "Profile",
        ),
      ],

      onTap: (index) {
        // Navigation will be added later
      },
    );
  }
}