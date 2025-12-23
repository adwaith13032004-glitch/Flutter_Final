import 'package:dio/dio.dart';
import 'package:saathiai/Api/loginApi.dart';
import 'package:saathiai/Api/userRegisterapi.dart';

final Dio _dio = Dio();

Future<bool> sendComplaint({required String complaint}) async {
  try {
    final response = await _dio.post(
      '$baseUrl/api/complaints/$loginind/',
      data: {"complaint": complaint},
    );

    return response.statusCode == 200 || response.statusCode == 201;
  } catch (e) {
    print("Send Complaint Error: $e");
    return false;
  }
}

Future<List<Map<String, dynamic>>> fetchComplaints() async {
  try {
    final response = await _dio.get('$baseUrl/api/complaints/$loginind/');
    print(response.data);

    if (response.statusCode == 200) {
      List<dynamic> data = response.data;

      return data
          .map(
            (c) => {
              "id": c["id"] ?? 0,
              "complaint": c["Complaint"] ?? "",
              "reply": c["Reply"] ?? "",
              "date": c["Date"] ?? "",
            },
          )
          .toList();
    } else {
      return [];
    }
  } catch (e) {
    print("Fetch Complaint Error: $e");
    return [];
  }
}
