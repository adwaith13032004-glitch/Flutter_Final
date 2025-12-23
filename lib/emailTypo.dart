import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:saathiai/Api/userRegisterapi.dart';
import 'package:saathiai/Caretaker/carelogin.dart';
import 'package:saathiai/forgot.dart';
import 'package:saathiai/login.dart';

final Dio _dio = Dio();

class ForgotPasswordEmailScreen extends StatefulWidget {
  const ForgotPasswordEmailScreen({super.key});

  @override
  State<ForgotPasswordEmailScreen> createState() =>
      _ForgotPasswordEmailScreenState();
}

class _ForgotPasswordEmailScreenState
    extends State<ForgotPasswordEmailScreen> {
  final TextEditingController emailController = TextEditingController();
  bool isLoading = false;

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  // ---------------- SEND OTP ----------------
  Future<void> sendOtp() async {
    final email = emailController.text.trim();
     print(email);

    if (!email.contains('@') || !email.contains('.')) {
      showSnack("Enter a valid email address", Colors.red);
      return;
    }

    setState(() => isLoading = true);
print(' Sending OTP to $email ');
    try {
      await _dio.post(
        "$baseUrl/api/Forgotpassword/",
        data: {"Email": email},
      );
      // print(email);

      showSnack("OTP sent to email", Colors.green);

      // 👉 Navigate to OTP verification screen
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (_) => UserLoginScreen(),
        ),(route)=>false
      );

    } catch (e) {
      showSnack("Failed to send OTP", Colors.red);
    } finally {
      setState(() => isLoading = false);
    }
  }

  // ---------------- SNACK ----------------
  void showSnack(String msg, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), backgroundColor: color),
    );
  }

  // ---------------- UI ----------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        backgroundColor: Colors.grey[900],
        elevation: 0,
        title: const Text("Forgot Password"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 40),

            const Text(
              "Reset your password",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              "Enter your registered email address and we’ll send you a verification code.",
              style: TextStyle(color: Colors.grey[400]),
            ),

            const SizedBox(height: 40),

            // EMAIL FIELD
            TextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: "Email address",
                hintStyle: TextStyle(color: Colors.grey[600]),
                filled: true,
                fillColor: Colors.grey[850],
                prefixIcon: const Icon(Icons.email, color: Colors.white70),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 30),

            // SEND OTP BUTTON
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: isLoading ? null : sendOtp,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text(
                        "Send Verification Code",
                        style: TextStyle(fontSize: 16),
                      ),
              ),
            ),

            const SizedBox(height: 20),

            // BACK TO LOGIN
            Center(
              child: TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text(
                  "Back to Login",
                  style: TextStyle(color: Colors.white70),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
