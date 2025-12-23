import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:saathiai/Caretaker/carelogin.dart';
import 'package:saathiai/login.dart';

// ✅ Define your backend base URL
 String baseUrl = '';

  final Dio _dio = Dio();


class ApiService {

  /// Registers a caretaker using backend API
  Future<void> registerUser({
    required String username,
    required String name,
    required String mobileNo,
    required String address,
    required String email,
    required String password,
    required String confirmPassword,
    required String gender,
    required BuildContext context,
  }) async {
    try {
      // ✅ Use full URL instead of relative path
      final String url = '$baseUrl/api/usereg';
print ("3456789");
      debugPrint('📡 Sending POST to: $url');

      final response = await _dio.post(
        url,
        data: {
          'Username': username,
          'Name': name,
          'Phonenumber': mobileNo,
          'Address': address,
          'Password': password,
          'Email': email,
          'confirm_password': confirmPassword,
          'Gender': gender,
        },
      );

      debugPrint('✅ Response: ${response.data}');

      // ✅ Handle success
      if (response.statusCode == 200 || response.statusCode == 201) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Registration Successful")),
        );

        Future.delayed(const Duration(milliseconds: 500), () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const UserLoginScreen()),
          );
        });
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              "Registration failed: ${response.statusMessage ?? 'Unknown error'}",
            ),
          ),
        );
      }
    } on DioException catch (e) {
      // 🔹 Handle Dio-specific errors
      String errorMsg = 'Registration failed';
      if (e.response != null) {
        errorMsg = e.response?.data['message']?.toString() ??
            'Server responded with an error (${e.response?.statusCode})';
        debugPrint('❌ Server response: ${e.response?.data}');
      } else if (e.type == DioExceptionType.connectionTimeout) {
        errorMsg = 'Connection timed out. Please try again.';
      } else if (e.type == DioExceptionType.receiveTimeout) {
        errorMsg = 'Server took too long to respond.';
      } else if (e.type == DioExceptionType.connectionError) {
        errorMsg = 'Unable to connect to the server. Check your IP.';
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(errorMsg)),
      );
      debugPrint('⚠️ Dio Error: ${e.message}');
    } catch (e) {
      debugPrint('❌ Unexpected error: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Something went wrong. Please try again.")),
      );
    }
  }
}
