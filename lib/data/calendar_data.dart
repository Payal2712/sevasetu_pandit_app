import '../models/slot_model.dart';
import '../services/api_service.dart';

final ApiService _api = ApiService();

Future<List<SlotModel>> getMonthlySlots(
  DateTime month,
) async {
  final monthString =
      "${month.year}-${month.month.toString().padLeft(2, '0')}";

  return await _api.fetchMonthlySlots(
    month: monthString,
  );
}