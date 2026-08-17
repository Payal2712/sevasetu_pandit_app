import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:sevasetu_pandit_app/models/slot_model.dart';
import 'package:sevasetu_pandit_app/services/secure_storage_service.dart';

class ApiService {
  // Replace with your backend base URL
  static const String baseUrl = "http://localhost:3001";


  final securestorage = SecureStorageService();

  /// SEND OTP
  static Future<Map<String, dynamic>> sendOtp(String phone) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/v1/auth/send-otp"),
        headers: {
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "phone": phone,
        }),
      );

      return {
        "statusCode": response.statusCode,
        "body": jsonDecode(response.body),
      };
    } catch (e) {
      return {
        "statusCode": 500,
        "body": {
          "message": e.toString(),
        },
      };
    }
  }

  /// VERIFY OTP
  static Future<Map<String, dynamic>> verifyOtp({
    required String phone,
    required String otp,
  }) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/v1/auth/verify-otp"),
        headers: {
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "phone": phone,
          "otp": otp,
        }),
      );

      return {
        "statusCode": response.statusCode,
        "body": jsonDecode(response.body),
      };
    } catch (e) {
      return {
        "statusCode": 500,
        "body": {
          "message": e.toString(),
        },
      };
    }
  }

  Future<List<SlotModel>> fetchMonthlySlots({
    required String month, // Example: "2026-09"
  }) async {
    final uri = Uri.parse(
      "$baseUrl/v1/pandit/slots?month=$month",
    );
    final token = await securestorage.getToken();

    final response = await http.get(
      uri,
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> json = jsonDecode(response.body);
      final List<dynamic> jsonData = json["data"]["slots"] as List<dynamic>;
      return jsonData
      .map((e) => SlotModel.fromJson(e))
      .toList();
    }

    throw Exception(
      "Failed to fetch slots (${response.statusCode})",
    );
  }


  Future<dynamic> blockSlot({
  required String slotId,
  required String reason,
}) async {
  final token = await securestorage.getToken();
  final uri = Uri.parse(
      "$baseUrl/v1/pandit/slots/block",
    );
  final response = await http.post(
    uri,
    headers: {
      "Authorization": "Bearer $token",
      "Content-Type": "application/json",
    },
    body: jsonEncode({
      "slotId": slotId,
      "reason": reason,
    }),
  );
  

  if (response.statusCode != 201) {
    print("Block failed: ${response.statusCode} - ${response.body}");
    throw Exception("Failed to block slot");
  }
  return jsonDecode(response.body);
}


  Future<dynamic> unblockSlot({
  required String slotId,
}) async {
  final token = await securestorage.getToken();
  final uri = Uri.parse(
      "$baseUrl/v1/pandit/slots/unblock",
    );
  final response = await http.post(
    uri,
    headers: {
      "Authorization": "Bearer $token",
      "Content-Type": "application/json",
    },
    body: jsonEncode({
      "slotId": slotId,
    }),
  );
  

  if (response.statusCode != 201) {
    final Map<String, dynamic> json = jsonDecode(response.body);
    print(json);
    throw Exception("Failed to unblock slot");
  }
  return jsonDecode(response.body);
}

  Future<dynamic> scheduleDefault() async {
  final token = await securestorage.getToken();
  final uri = Uri.parse(
      "$baseUrl/v1/pandit/schedule/default",
    );
  final response = await http.post(
    uri,
    headers: {
      "Authorization": "Bearer $token",
    },
  );
  

  if (response.statusCode != 201) {
    print("failed: ${response.statusCode} - ${response.body}");
    throw Exception("Failed to create default");
  }
  return jsonDecode(response.body);
}




}