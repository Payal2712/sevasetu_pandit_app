import '../models/slot_model.dart';

enum DayStatus {
  available,
 booked,
 offline,
}

Map<int, DayStatus> dayStatus = {
  3: DayStatus.offline,
  6: DayStatus.booked,
  9: DayStatus.offline,
  12: DayStatus.booked,
  15: DayStatus.offline,
  20: DayStatus.booked,
  22: DayStatus.offline,
  25: DayStatus.booked,
  28: DayStatus.offline,
};

Map<int, List<SlotModel>> slots = {
  20: [
    SlotModel(
      time: "08:00 AM - 10:00 AM",
      status: SlotStatus.available,
    ),
    SlotModel(
      time: "10:00 AM - 12:00 PM",
      status: SlotStatus.offline,
    ),
    SlotModel(
      time: "02:00 PM - 04:00 PM",
      status: SlotStatus.booked,
      customerName: "Satish Patil",
      pujaName: "Ganpati Puja",
    ),
    SlotModel(
      time: "04:00 PM - 06:00 PM",
      status: SlotStatus.available,
    ),
  ],

  21: [
    SlotModel(
      time: "08:00 AM - 10:00 AM",
      status: SlotStatus.available,
    ),
    SlotModel(
      time: "10:00 AM - 12:00 PM",
      status: SlotStatus.available,
    ),
    SlotModel(
      time: "02:00 PM - 04:00 PM",
      status: SlotStatus.available,
    ),
    SlotModel(
      time: "04:00 PM - 06:00 PM",
      status: SlotStatus.available,
    ),
  ],

  22: [
    SlotModel(
      time: "08:00 AM - 10:00 AM",
      status: SlotStatus.offline,
    ),
    SlotModel(
      time: "10:00 AM - 12:00 PM",
      status: SlotStatus.booked,
      customerName: "Rahul Sharma",
      pujaName: "Satyanarayan Puja",
    ),
    SlotModel(
      time: "02:00 PM - 04:00 PM",
      status: SlotStatus.available,
    ),
    SlotModel(
      time: "04:00 PM - 06:00 PM",
      status: SlotStatus.available,
    ),
  ],
};

List<SlotModel> getSlots(int day) {
  return slots[day] ??
      [
        const SlotModel(
          time: "08:00 AM - 10:00 AM",
          status: SlotStatus.available,
        ),
        const SlotModel(
          time: "10:00 AM - 12:00 PM",
          status: SlotStatus.available,
        ),
        const SlotModel(
          time: "02:00 PM - 04:00 PM",
          status: SlotStatus.available,
        ),
        const SlotModel(
          time: "04:00 PM - 06:00 PM",
          status: SlotStatus.available,
        ),
      ];
}