import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:dio/dio.dart';
import 'package:saathiai/Api/userRegisterapi.dart';

class CameraApiPage extends StatefulWidget {
  const CameraApiPage({super.key});

  @override
  State<CameraApiPage> createState() => _CameraApiPageState();
}

class _CameraApiPageState extends State<CameraApiPage> {
  final ImagePicker _picker = ImagePicker();
  final Dio _dio = Dio();

  File? _image;
  String _result = '';
  bool _loading = false;

  /// 📸 Open Camera
  Future<void> openCamera() async {
    final XFile? pickedFile = await _picker.pickImage(
      source: ImageSource.camera,
    );

    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
        _result = '';
      });
      uploadImage();
    }
  }

  /// 🌐 Upload Image using Dio
  Future<void> uploadImage() async {
    if (_image == null) return;

    setState(() => _loading = true);

    try {
      FormData formData = FormData.fromMap({
        "image": await MultipartFile.fromFile(
          _image!.path,
          // filename: "photo.jpg",
        ),
      });

      Response response = await _dio.post(
        "$baseUrl/identify-patient",
        data: formData,
        options: Options(headers: {"Content-Type": "multipart/form-data"}),
      );
      print(response.data);

      setState(() {
        _result = response.data.toString(); // Adjust based on API response
      });
    } catch (e) {
      setState(() {
        _result = "Error: $e";
      });
    }

    setState(() => _loading = false);
  }

  Future<bool> detct() async {
    try {
      final response = await _dio.post(
        '$baseUrl/api/detect',
        // data: {"complaint": complaint},
      );

      return response.statusCode == 200 || response.statusCode == 201;
    } catch (e) {
      print("Send Complaint Error: $e");
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Camera & Result"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// 📸 Camera Button
            ElevatedButton.icon(
              onPressed: openCamera,
              icon: const Icon(Icons.camera_alt),
              label: const Text("Open Camera"),
            ),
            // const SizedBox(height: 20),
            // ElevatedButton.icon(
            //   onPressed: () {
            //     detct();
            //   },
            //   icon: const Icon(Icons.camera_alt),
            //   label: const Text("Api Test"),
            // ),
            // const SizedBox(height: 20),

            /// 🖼️ Image Preview
            if (_image != null)
              Image.file(_image!, height: 200, fit: BoxFit.cover),

            const SizedBox(height: 20),

            /// ⏳ Loading
            if (_loading) const CircularProgressIndicator(),

            const SizedBox(height: 20),

            /// 📄 API Result
            if (_result.isNotEmpty)
              Card(
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(
                    "Result:\n$_result",
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
