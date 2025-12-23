import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:saathiai/Api/loginApi.dart';
import 'package:saathiai/Api/userRegisterapi.dart';


  final Dio _dio = Dio();

  /// Send user review to backend
  Future<bool> sendReview({
    required double rating,
    required String review,
  }) async {
    try {
      final response = await _dio.post(
        '$baseUrl/api/addrating/$loginind/', // Replace with your actual API endpoint
        data: {
          "rating": rating,
          "review": review,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      } else {
        debugPrint('Failed to send review: ${response.data}');
        return false;
      }
    } on DioException catch (e) {
      debugPrint('Dio error: ${e.response?.data ?? e.message}');
      return false;
    } catch (e) {
      debugPrint('Unexpected error: $e');
      return false;
    }
  }
