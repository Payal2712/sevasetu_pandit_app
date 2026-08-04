enum SlotStatus {
  open,
  blockedSelf,
  bookedPlatform,
}



class SlotModel {
  final String id;
  final DateTime date;
  final String startTime;
  final String endTime;
  final SlotStatus status;
  final String? blockReason;

  const SlotModel({
    required this.id,
    required this.date,
    required this.startTime,
    required this.endTime,
    required this.status,
    this.blockReason,
  });

  factory SlotModel.fromJson(Map<String, dynamic> json) {
    return SlotModel(
      id: json["id"],
      date: DateTime.parse(json["date"]),
      startTime: json["startTime"],
      endTime: json["endTime"],
      status: _parseStatus(json["status"]),
      blockReason: json["blockReason"],
    );
  }

  static SlotStatus _parseStatus(String status) {
    switch (status) {
      case "OPEN":
        return SlotStatus.open;

      case "BLOCKED_SELF":
        return SlotStatus.blockedSelf;

      case "BOOKED_PLATFORM":
        return SlotStatus.bookedPlatform;

      default:
        return SlotStatus.open;
    }
  }

  String get time => "$startTime - $endTime";
}