import '../models/slot_model.dart';
import '../services/api_service.dart';

final ApiService _api = ApiService();

/// Fetches slots for a given month and always returns a resolved list.
/// Ensures errors are caught and handled gracefully.
Future<List<SlotModel>> getMonthlySlots(DateTime month) async {
  final monthString = "${month.year}-${month.month.toString().padLeft(2, '0')}";

  try {
    final slots = await _api.fetchMonthlySlots(month: monthString);
    print(slots);

    return slots;
  } catch (e) {
    print(e);
    return [];
  }
}
