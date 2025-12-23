import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:saathiai/Api/userRegisterapi.dart';
import 'package:saathiai/Caretaker/caretakerhome.dart';
import 'package:saathiai/home.dart';

final Dio _dio = Dio();
int? loginind;
String? usertype;

/// Login caretaker/user
Future<void> login({
  required String username,
  required String password,
  required BuildContext context,
}) async {
  try {
    final String url = '$baseUrl/api/login/'; // Change to your API endpoint

    debugPrint('📡 Sending POST to: $url');

    final response = await _dio.post(
      url,
      data: {'username': username, 'password': password},
    );

    debugPrint('✅ Response: ${response.data}');

    if (response.statusCode == 200|| response.statusCode == 201) {
      // Login successful
      loginind = response.data['login_id'];
      usertype = response.data['UserType'];

      if (usertype == 'USER') {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => UserHomeScreen()),
        );
      }
      else if(usertype == 'CARETAKER'){
        Navigator.push(context,MaterialPageRoute(builder: (context) => CaretakerHomeScreen ()), 
        );
      }
      else {
         ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Invalid Usertype")));

      }

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Login Successful")));
    } else {
      // Login failed
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Login failed: ${response.statusMessage ?? 'Unknown error'}",
          ),
        ),
      );
    }
  } on DioException catch (e) {
    String errorMsg = 'Login failed';
    if (e.response != null) {
      errorMsg =
          e.response?.data['message']?.toString() ??
          'Server responded with error';
    } else if (e.type == DioExceptionType.connectionError) {
      errorMsg = 'Unable to connect to server. Check your IP.';
    } else if (e.type == DioExceptionType.connectionTimeout) {
      errorMsg = 'Connection timed out. Please try again.';
    }
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(errorMsg)));
    debugPrint('⚠️ Dio Error: ${e.message}');
  } catch (e) {
    debugPrint('❌ Unexpected error: $e');
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Something went wrong. Please try again.")),
    );
  }
}
//----------------------------------Forgot action


Future<void> sendOtpToEmail({
  required String email,
  required BuildContext context,
}) async {
  try {
    final response = await _dio.post(
      "$baseUrl/api/send-email-otp/",
      data: {"email": email},
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(response.data["message"] ?? "OTP sent to email"),
        backgroundColor: Colors.green,
      ),
    );
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Failed to send OTP"),
        backgroundColor: Colors.red,
      ),
    );
  }
}
Future<void> verifyOtp({
  required String email,
  required String otp,
  required BuildContext context,
}) async {
  try {
    final response = await _dio.post(
      "$baseUrl/api/verify-email-otp/",
      data: {"email": email, "otp": otp},
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(response.data["message"] ?? "OTP verified"),
        backgroundColor: Colors.green,
      ),
    );
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("OTP verification failed"),
        backgroundColor: Colors.red,
      ),
    );
  }
}