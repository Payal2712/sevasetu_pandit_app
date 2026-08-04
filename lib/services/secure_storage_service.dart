
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageService {
  final FlutterSecureStorage storage = const FlutterSecureStorage();

  // Read the stored JWT token
  Future<String?> getToken() async {
    return await storage.read(key: 'access_token');
  }

  // Save the JWT token
  Future<void> saveToken(String token) async {
    await storage.write(
      key: 'access_token',
      value: token,
    );
  }

  // Delete the JWT token
  Future<void> deleteToken() async {
    await storage.delete(key: 'access_token');
  }
}