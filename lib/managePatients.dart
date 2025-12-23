// import 'package:flutter/material.dart';
// import 'package:file_picker/file_picker.dart';
// import 'package:dio/dio.dart';
// import 'package:saathiai/Api/loginApi.dart';
// import 'package:saathiai/Api/userRegisterapi.dart';

// class PatientManagementScreen extends StatefulWidget {
//   const PatientManagementScreen({super.key});

//   @override
//   State<PatientManagementScreen> createState() => _PatientManagementScreenState();
// }

// class _PatientManagementScreenState extends State<PatientManagementScreen> {
//   final TextEditingController _nameController = TextEditingController();
//   final TextEditingController _ageController = TextEditingController();
//   final TextEditingController _genderController = TextEditingController();
//   final TextEditingController _phoneController = TextEditingController();
//   final TextEditingController _addressController = TextEditingController();
//   final TextEditingController _conditionController = TextEditingController();
//   final TextEditingController _fileController = TextEditingController();

//   final Dio dio = Dio();
//   String? uploadedFilePath;

//   // -----------------------------
//   // PICK FILE
//   // -----------------------------
//   Future<void> _pickFile() async {
//     FilePickerResult? result =
//         await FilePicker.platform.pickFiles(type: FileType.any);

//     if (result != null) {
//       setState(() {
//         uploadedFilePath = result.files.single.path;
//         _fileController.text = result.files.single.name;
//       });
//     }
//   }

//   // -----------------------------
//   // UPLOAD USING DIO ONLY
//   // -----------------------------
//   Future<void> _uploadPatientData() async {
//     if (_nameController.text.isEmpty ||
//         _ageController.text.isEmpty ||
//         _phoneController.text.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Name, Age & Phone are required")),
//       );
//       return;
//     }

//     try {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Uploading patient data...")),
//       );

//       MultipartFile? file;

//       if (uploadedFilePath != null && uploadedFilePath!.isNotEmpty) {
//         file = await MultipartFile.fromFile(
//           uploadedFilePath!,
//           filename: uploadedFilePath!.split('/').last,
//         );
//       }

//       String apiUrl = "$baseUrl/api/addpatient";

//       FormData formData = FormData.fromMap({
//         "UserId":loginind,
//         "Name": _nameController.text,
//         "Age": _ageController.text,
//         "gender": _genderController.text,
//         "Phonenumber": _phoneController.text,
//         "Address": _addressController.text,
//         "condition": _conditionController.text,
//         "Upload": file,
//       });

//       final response = await dio.post(
//         apiUrl,
//         data: formData,
//         options: Options(contentType: "multipart/form-data"),
//       );

//       if (response.statusCode == 200 || response.statusCode == 201) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text("Patient uploaded successfully")),
//         );

//         _clearForm();
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text("Upload failed")),
//         );
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Error: $e")),
//       );
//     }
//   }

//   // Clear form after upload
//   void _clearForm() {
//     _nameController.clear();
//     _ageController.clear();
//     _genderController.clear();
//     _phoneController.clear();
//     _addressController.clear();
//     _conditionController.clear();
//     _fileController.clear();
//     uploadedFilePath = null;
//   }

//   // -----------------------------
//   // UI
//   // -----------------------------
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Patient Management"),
//         backgroundColor: Colors.black,
//         centerTitle: true,
//       ),
//       body: Container(
//         width: double.infinity,
//         height: double.infinity,
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             colors: [Color(0xFF1C1C1C), Color(0xFF434343)],
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//           ),
//         ),
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: SingleChildScrollView(
//             child: Card(
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               elevation: 10,
//               child: Container(
//                 padding: const EdgeInsets.all(20),
//                 decoration: BoxDecoration(
//                   gradient: const LinearGradient(
//                     colors: [Color(0xFF2A2A2A), Color(0xFF3C3C3C)],
//                     begin: Alignment.topLeft,
//                     end: Alignment.bottomRight,
//                   ),
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//                 child: Column(
//                   children: [
//                     _buildTextField(_nameController, "Patient Name", Icons.person),
//                     const SizedBox(height: 12),
//                     _buildTextField(_ageController, "Age", Icons.calendar_today,
//                         keyboard: TextInputType.number),
//                     const SizedBox(height: 12),
//                     _buildTextField(_genderController, "Gender", Icons.male),
//                     const SizedBox(height: 12),
//                     _buildTextField(_phoneController, "Phone Number", Icons.phone,
//                         keyboard: TextInputType.phone),
//                     const SizedBox(height: 12),
//                     _buildTextField(_addressController, "Address", Icons.home),
//                     const SizedBox(height: 12),
//                     _buildTextField(_conditionController,
//                         "Medical Condition", Icons.health_and_safety),
//                     const SizedBox(height: 12),

//                     // File Picker
//                     Row(
//                       children: [
//                         Expanded(
//                           child: TextFormField(
//                             controller: _fileController,
//                             readOnly: true,
//                             style: const TextStyle(color: Colors.white),
//                             decoration: InputDecoration(
//                               hintText: "Upload Patient File",
//                               hintStyle: const TextStyle(color: Colors.white54),
//                               filled: true,
//                               fillColor: Colors.grey[850],
//                               border: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(12),
//                                 borderSide: BorderSide.none,
//                               ),
//                             ),
//                           ),
//                         ),
//                         const SizedBox(width: 10),
//                         ElevatedButton(
//                           onPressed: _pickFile,
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: Colors.blueAccent,
//                             padding: const EdgeInsets.symmetric(
//                                 horizontal: 18, vertical: 14),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(12),
//                             ),
//                           ),
//                           child: const Text("Browse"),
//                         ),
//                       ],
//                     ),

//                     const SizedBox(height: 18),

//                     // 🔥 Upload Button — API Call
//                     SizedBox(
//                       width: double.infinity,
//                       child: ElevatedButton.icon(
//                         onPressed: _uploadPatientData,
//                         icon: const Icon(Icons.cloud_upload),
//                         label: const Text("Submit Patient"),
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: Colors.greenAccent[700],
//                           padding: const EdgeInsets.symmetric(vertical: 16),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           textStyle: const TextStyle(
//                               fontSize: 16, fontWeight: FontWeight.bold),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildTextField(TextEditingController controller, String hint, IconData icon,
//       {TextInputType keyboard = TextInputType.text}) {
//     return TextFormField(
//       controller: controller,
//       keyboardType: keyboard,
//       style: const TextStyle(color: Colors.white),
//       decoration: InputDecoration(
//         hintText: hint,
//         hintStyle: const TextStyle(color: Colors.white54),
//         prefixIcon: Icon(icon, color: Colors.white70),
//         filled: true,
//         fillColor: Colors.grey[850],
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: BorderSide.none,
//         ),
//       ),
//     );
//   }
// }


import 'dart:io';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';
import 'package:dio/dio.dart';
import 'package:saathiai/Api/loginApi.dart';
import 'package:saathiai/Api/userRegisterapi.dart';

class PatientManagementScreen extends StatefulWidget {
  const PatientManagementScreen({super.key});

  @override
  State<PatientManagementScreen> createState() =>
      _PatientManagementScreenState();
}

class _PatientManagementScreenState extends State<PatientManagementScreen> {
  // Controllers
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _genderController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _conditionController = TextEditingController();
  final TextEditingController _fileController = TextEditingController();

  final Dio dio = Dio();
  final ImagePicker _imagePicker = ImagePicker();

  String? uploadedFilePath;
  File? _selectedImage;

  // -----------------------------
  // PICK FILE (REPORT)
  // -----------------------------
  Future<void> _pickFile() async {
    FilePickerResult? result =
        await FilePicker.platform.pickFiles(type: FileType.any);

    if (result != null) {
      setState(() {
        uploadedFilePath = result.files.single.path;
        _fileController.text = result.files.single.name;
      });
    }
  }

  // -----------------------------
  // CAMERA
  // -----------------------------
  Future<void> _captureImage() async {
    final XFile? image =
        await _imagePicker.pickImage(source: ImageSource.camera);
    if (image != null) {
      setState(() => _selectedImage = File(image.path));
    }
  }

  // -----------------------------
  // GALLERY
  // -----------------------------
  Future<void> _pickImageFromGallery() async {
    final XFile? image =
        await _imagePicker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() => _selectedImage = File(image.path));
    }
  }

  // -----------------------------
  // UPLOAD USING DIO
  // -----------------------------
  Future<void> _uploadPatientData() async {
    if (_nameController.text.isEmpty ||
        _ageController.text.isEmpty ||
        _phoneController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Name, Age & Phone are required")),
      );
      return;
    }

    try {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Uploading patient data...")),
      );

      MultipartFile? file;
      MultipartFile? photo;

      if (uploadedFilePath != null) {
        file = await MultipartFile.fromFile(
          uploadedFilePath!,
          filename: uploadedFilePath!.split('/').last,
        );
      }

      if (_selectedImage != null) {
        photo = await MultipartFile.fromFile(
          _selectedImage!.path,
          filename: _selectedImage!.path.split('/').last,
        );
      }

      FormData formData = FormData.fromMap({
        "UserId": loginind,
        "Name": _nameController.text,
        "Age": _ageController.text,
        "gender": _genderController.text,
        "Phonenumber": _phoneController.text,
        "Address": _addressController.text,
        "condition": _conditionController.text,
        "Upload": file,
        "Photo": photo, // 🔥 image field
      });

      final response = await dio.post(
        "$baseUrl/api/addpatient",
        data: formData,
        options: Options(contentType: "multipart/form-data"),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Patient uploaded successfully")),
        );
        _clearForm();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Upload failed")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }
  }

  // -----------------------------
  // CLEAR FORM
  // -----------------------------
  void _clearForm() {
    _nameController.clear();
    _ageController.clear();
    _genderController.clear();
    _phoneController.clear();
    _addressController.clear();
    _conditionController.clear();
    _fileController.clear();
    uploadedFilePath = null;
    _selectedImage = null;
    setState(() {});
  }

  // -----------------------------
  // UI
  // -----------------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Patient Management"),
        backgroundColor: Colors.black,
        centerTitle: true,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1C1C1C), Color(0xFF434343)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Card(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            elevation: 10,
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF2A2A2A), Color(0xFF3C3C3C)],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  _buildTextField(
                      _nameController, "Patient Name", Icons.person),
                  const SizedBox(height: 12),
                  _buildTextField(_ageController, "Age",
                      Icons.calendar_today,
                      keyboard: TextInputType.number),
                  const SizedBox(height: 12),
                  _buildTextField(
                      _genderController, "Gender", Icons.male),
                  const SizedBox(height: 12),
                  _buildTextField(
                      _phoneController, "Phone Number", Icons.phone,
                      keyboard: TextInputType.phone),
                  const SizedBox(height: 12),
                  _buildTextField(
                      _addressController, "Address", Icons.home),
                  const SizedBox(height: 12),
                  _buildTextField(_conditionController,
                      "Medical Condition", Icons.health_and_safety),
                  const SizedBox(height: 12),

                  // FILE PICKER
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _fileController,
                          readOnly: true,
                          style: const TextStyle(color: Colors.white),
                          decoration: _inputDecoration("Upload Patient File"),
                        ),
                      ),
                      const SizedBox(width: 10),
                      ElevatedButton(
                        onPressed: _pickFile,
                        child: const Text("Browse"),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // IMAGE PREVIEW
                  if (_selectedImage != null)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.file(
                        _selectedImage!,
                        height: 180,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),

                  const SizedBox(height: 12),

                  // CAMERA & GALLERY
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: _captureImage,
                          icon: const Icon(Icons.camera_alt),
                          label: const Text("Camera"),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: _pickImageFromGallery,
                          icon: const Icon(Icons.photo),
                          label: const Text("Gallery"),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // SUBMIT
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _uploadPatientData,
                      icon: const Icon(Icons.cloud_upload),
                      label: const Text("Submit Patient"),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // -----------------------------
  // COMMON TEXTFIELD
  // -----------------------------
  Widget _buildTextField(
    TextEditingController controller,
    String hint,
    IconData icon, {
    TextInputType keyboard = TextInputType.text,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboard,
      style: const TextStyle(color: Colors.white),
      decoration: _inputDecoration(hint, icon: icon),
    );
  }

  InputDecoration _inputDecoration(String hint, {IconData? icon}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Colors.white54),
      prefixIcon: icon != null ? Icon(icon, color: Colors.white70) : null,
      filled: true,
      fillColor: Colors.grey[850],
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
    );
  }
}
