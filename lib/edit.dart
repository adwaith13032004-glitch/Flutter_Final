import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:saathiai/Api/loginApi.dart';
import 'package:saathiai/Api/userRegisterapi.dart';

class EditProfileScreen extends StatefulWidget {
  final Map<String, dynamic> existingData;

  const EditProfileScreen({super.key, required this.existingData});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final Dio dio = Dio();

  late TextEditingController name;
  late TextEditingController phone;
  late TextEditingController address;
  late TextEditingController gender;

  bool updating = false;

  @override
  void initState() {
    super.initState();
    name = TextEditingController(text: widget.existingData["Name"]);
    phone = TextEditingController(text: widget.existingData["Phonenumber"].toString());
    address = TextEditingController(text: widget.existingData["Address"]);
    gender = TextEditingController(text: widget.existingData["Gender"]);
  }

  // -----------------------------
  // UPDATE API
  // -----------------------------
  Future<void> updateProfile() async {
    setState(() => updating = true);

    try {
      final url = "$baseUrl/api/profile/$loginind/";

      final response = await dio.post(
        url,
        data: {
          "Name": name.text,
          "Phonenumber": phone.text,
          "Address": address.text,
          "Gender": gender.text,
        },
      );

      if (response.statusCode == 200) {
        Navigator.pop(context, true); // return success
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Update failed")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }

    setState(() => updating = false);
  }

  // -----------------------------
  // UI
  // -----------------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Profile"),
        backgroundColor: Colors.deepPurpleAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _input("Name", name),
            const SizedBox(height: 12),
            _input("Phone", phone, type: TextInputType.phone),
            const SizedBox(height: 12),
            _input("Address", address),
            const SizedBox(height: 12),
            _input("Gender", gender),

            const SizedBox(height: 24),

            updating
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: updateProfile,
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurpleAccent),
                    child: const Text("Save Changes"),
                  )
          ],
        ),
      ),
    );
  }

  Widget _input(String label, TextEditingController controller,
      {TextInputType type = TextInputType.text}) {
    return TextField(
      controller: controller,
      keyboardType: type,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
