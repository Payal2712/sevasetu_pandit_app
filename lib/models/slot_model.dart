enum SlotStatus {
  available,
  offline,
  booked,
}

class SlotModel {
  final String time;
  final SlotStatus status;
  final String? customerName;
  final String? pujaName;

  const SlotModel({
    required this.time,
    required this.status,
    this.customerName,
    this.pujaName,
  });
}