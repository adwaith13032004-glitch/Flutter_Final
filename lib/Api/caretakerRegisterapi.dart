import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:saathiai/Api/userRegisterapi.dart';
import 'package:saathiai/Caretaker/carelogin.dart';
import 'package:saathiai/Caretaker/careregister.dart';

// 🔹 Backend Base URL

// 🔹 Dio Instance
final Dio _dio = Dio();

class ApiServices {

  /// ✅ Register Caretaker API
  Future<void> registerCare({
    required String username,
    required String fullName,
    required int age,
    required int phoneNumber,
    required String email,
    required String address,
    required String gender,
    required String status, 
    required String experienceYears,
    required String password,
    required String confirmPassword,
    required BuildContext context,
  }) async {
    try {
      final String url = '$baseUrl/api/carereg';

      debugPrint('📡 Sending POST to: $url');

      final response = await _dio.post(
        url,
        data: {
          "Username": username,
          "Name": fullName,
          "Age": age,
          "Phonenumber": phoneNumber,
          "Email": email,
          "Address": address,
          "Gender": gender,
          "Status": status, 
          "Experience": experienceYears,
          "Password": password,
          "Confirm Password": confirmPassword,
        },
      );

      // debugPrint('✅ Response: ${response.data}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Caretaker Registered Successfully"),
          ),
        );

        Future.delayed(const Duration(milliseconds: 500), () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => const CaretakerRegisterScreen(),
            ),
          );
        });
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
         
                  "Registration failed. Try again.",
            ),
          ),
        );
      }
    } on DioException catch (e) {
      String errorMsg = "Registration failed";

      // if (e.response != null) {
      //   errorMsg = e.response?.data['message']?.toString() ??
      //       "Server Error (${e.response?.statusCode})";
      // } else if (e.type == DioExceptionType.connectionTimeout) {
      //   errorMsg = "Connection timeout. Please try again.";
      // } else if (e.type == DioExceptionType.connectionError) {
      //   errorMsg = "Unable to connect to server. Check your IP.";
      // }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(errorMsg)),
      );

      debugPrint('⚠️ Dio Error: ${e.message}');
    } catch (e) {
      debugPrint('❌ Unexpected Error: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Something went wrong"),
        ),
      );
    }
  }
}
