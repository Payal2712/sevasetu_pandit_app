import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sevasetu_pandit_app/services/secure_storage_service.dart';

import '../services/api_service.dart';
import 'dashboard_screen.dart';

class OtpScreen extends StatefulWidget {
  final String phone;

  const OtpScreen({
    super.key,
    required this.phone,
  });

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final TextEditingController otpController = TextEditingController();

  bool isLoading = false;

  Future<void> verifyOtp() async {
    if (otpController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter OTP"),
        ),
      );
      return;
    }

    setState(() {
      isLoading = true;
    });

    final response = await ApiService.verifyOtp(
      phone: widget.phone,
      otp: otpController.text.trim(),
    );

    setState(() {
      isLoading = false;
    });

    if (response["statusCode"] == 200 ||
        response["statusCode"] == 201) {
          final securestorage = SecureStorageService();
          final token = await response["body"]["data"]["token"] as String;
          await securestorage.saveToken(token);
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (_) => const DashboardScreen(),
        ),
        (route) => false,
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            response["body"]["message"]?.toString() ??
                "Invalid OTP",
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Verify OTP"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 40),

            Text(
              "OTP sent to ${widget.phone}",
              style: GoogleFonts.poppins(
                fontSize: 18,
              ),
            ),

            const SizedBox(height: 30),

            TextField(
              controller: otpController,
              keyboardType: TextInputType.number,
              maxLength: 6,
              decoration: const InputDecoration(
                labelText: "Enter OTP",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: isLoading ? null : verifyOtp,
                child: isLoading
                    ? const CircularProgressIndicator(
                        color: Colors.white,
                      )
                    : const Text(
                        "VERIFY OTP",
                        style: TextStyle(fontSize: 18),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}