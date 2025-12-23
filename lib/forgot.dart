import 'dart:async';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:saathiai/Api/userRegisterapi.dart';

final Dio _dio = Dio();

class EmailOtpVerificationScreen extends StatefulWidget {
  final String email;

  const EmailOtpVerificationScreen({super.key, required this.email});

  @override
  State<EmailOtpVerificationScreen> createState() =>
      _EmailOtpVerificationScreenState();
}

class _EmailOtpVerificationScreenState
    extends State<EmailOtpVerificationScreen> {
  final TextEditingController otpController = TextEditingController();

  bool isLoading = false;
  int resendSeconds = 60;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  @override
  void dispose() {
    timer?.cancel();
    otpController.dispose();
    super.dispose();
  }

  // ---------------- TIMER ----------------
  void startTimer() {
    resendSeconds = 60;
    timer?.cancel();

    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (resendSeconds == 0) {
        t.cancel();
      } else {
        setState(() => resendSeconds--);
      }
    });
  }

  // ---------------- VERIFY OTP ----------------
  Future<void> verifyOtp() async {
    final otp = otpController.text.trim();

    if (otp.length != 6) {
      showSnack("Enter 6-digit OTP", Colors.red);
      return;
    }

    setState(() => isLoading = true);

    try {
      final response = await _dio.post(
        "$baseUrl/api/verify-email-otp/",
        data: {"email": widget.email, "otp": otp},
      );

      showSnack(
        response.data["message"] ?? "OTP Verified Successfully",
        Colors.green,
      );

      // 👉 Navigate to Reset Password Screen
      // Navigator.pushReplacement(
      //   context,
      //   MaterialPageRoute(
      //     builder: (_) => ResetPasswordScreen(email: widget.email),
      //   ),
      // );
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => EmailOtpVerificationScreen(email: widget.email),
        ),
      );
    } catch (e) {
      showSnack("Invalid or expired OTP", Colors.red);
    } finally {
      setState(() => isLoading = false);
    }
  }

  // ---------------- RESEND OTP ----------------
  Future<void> resendOtp() async {
    if (resendSeconds != 0) return;

    try {
      await _dio.post(
        "$baseUrl/api/Forgotpassword/",
        data: {"email": widget.email},
      );

      showSnack("OTP resent to email", Colors.green);
      startTimer();
    } catch (_) {
      showSnack("Failed to resend OTP", Colors.red);
    }
  }

  // ---------------- SNACKBAR ----------------
  void showSnack(String msg, Color color) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(msg), backgroundColor: color));
  }

  // ---------------- UI ----------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        backgroundColor: Colors.grey[900],
        elevation: 0,
        title: const Text("Verify Email"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 30),

            const Text(
              "Email Verification",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              "Enter the 6-digit code sent to",
              style: TextStyle(color: Colors.grey[400]),
            ),

            const SizedBox(height: 6),

            Text(
              widget.email,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 40),

            // OTP FIELD
            TextField(
              controller: otpController,
              keyboardType: TextInputType.number,
              maxLength: 6,
              autofocus: true,
              style: const TextStyle(
                fontSize: 22,
                color: Colors.white,
                letterSpacing: 10,
              ),
              decoration: InputDecoration(
                counterText: "",
                hintText: "------",
                hintStyle: TextStyle(
                  color: Colors.grey[600],
                  letterSpacing: 10,
                ),
                filled: true,
                fillColor: Colors.grey[850],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 30),

            // VERIFY BUTTON
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: isLoading ? null : verifyOtp,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text("Verify OTP", style: TextStyle(fontSize: 16)),
              ),
            ),

            const SizedBox(height: 20),

            // RESEND OTP
            Center(
              child: TextButton(
                onPressed: resendSeconds == 0 ? resendOtp : null,
                child: Text(
                  resendSeconds == 0
                      ? "Resend OTP"
                      : "Resend in $resendSeconds s",
                  style: const TextStyle(color: Colors.blueAccent),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
