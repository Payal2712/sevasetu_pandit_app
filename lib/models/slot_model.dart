enum SlotStatus {
  available,
  offline,
  booked,
}



class SlotModel {
  final String id;
  final DateTime date;
  final String startTime;
  final String endTime;
  final SlotStatus status;

  const SlotModel({
    required this.id,
    required this.date,
    required this.startTime,
    required this.endTime,
    required this.status,
  });

  factory SlotModel.fromJson(Map<String, dynamic> json) {
    return SlotModel(
      id: json['id'],
      date: DateTime.parse(json['date']),
      startTime: json['startTime'],
      endTime: json['endTime'],
      status: switch (json['status']) {
        'OPEN' => SlotStatus.available,
        'BOOKED_PLATFORM' => SlotStatus.booked,
        'BLOCKED_SELF' => SlotStatus.offline,
        _ => SlotStatus.available,
      },
    );
  }
}