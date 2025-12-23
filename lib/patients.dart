import 'dart:io';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:saathiai/Api/loginApi.dart';
import 'package:saathiai/Api/userRegisterapi.dart'; // provides baseUrl

class PatientListScreen extends StatefulWidget {
  const PatientListScreen({super.key});

  @override
  State<PatientListScreen> createState() => _PatientListScreenState();
}

class _PatientListScreenState extends State<PatientListScreen> {
  final Dio dio = Dio();

  List<Map<String, dynamic>> patients = [];
  bool isFetching = false;

  // Track which item is loading for update/delete
  int? loadingItemId;
  bool listRefreshing = false;

  // API endpoints (easy to change)
  String getPatientsUrl = "$baseUrl/api/patients/$loginind";
  String deletePatientUrlPattern = "$baseUrl/api/deletepatients"; // append /{id}
  String updatePatientUrlPattern = "$baseUrl/api/editpatients"; // append /{id}

  @override
  void initState() {
    super.initState();
    fetchPatients();
  }

  Future<void> fetchPatients() async {
    setState(() {
      isFetching = true;
    });

    try {
      final response = await dio.get(getPatientsUrl);
      if (response.statusCode == 200 || response.statusCode == 201) {
        // Expecting a list of objects
        final data = response.data;
        if (data is List) {
          setState(() {
            patients = List<Map<String, dynamic>>.from(data);
          });
        } else {
          // handle non-list gracefully
          setState(() {
            patients = [];
          });
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Failed to fetch patients")),
        );
      }
    } catch (e) {
      debugPrint("Fetch error: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error fetching patients: $e")),
      );
    } finally {
      setState(() {
        isFetching = false;
      });
    }
  }

  Future<void> deletePatient(int id) async {
    final url = "$deletePatientUrlPattern/$id";
    setState(() {
      loadingItemId = id;
    });

    try {
      final response = await dio.delete(url);
      if (response.statusCode == 200 || response.statusCode == 204) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Patient deleted")),
        );
        await fetchPatients();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Failed to delete patient")),
        );
      }
    } catch (e) {
      debugPrint("Delete error: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error deleting patient: $e")),
      );
    } finally {
      setState(() {
        loadingItemId = null;
      });
    }
  }

  Future<void> updatePatient(
    int id, {
    required String name,
    required String age,
    required String gender,
    required String phone,
    required String address,
    required String condition,
    String? filePath,
  }) async {
    final url = "$updatePatientUrlPattern/$id";
    setState(() {
      loadingItemId = id;
    });

    try {
      MultipartFile? file;
      if (filePath != null && filePath.isNotEmpty) {
        file = await MultipartFile.fromFile(filePath, filename: filePath.split('/').last);
      }

      FormData formData = FormData.fromMap({
        "Name": name,
        "Age": age,
        "gender": gender,
        "Phonenumber": phone,
        "Address": address,
        "condition": condition,
        if (file != null) "Upload": file,
      });

      final response = await dio.post(url, data: formData, options: Options(contentType: "multipart/form-data"));

      if (response.statusCode == 200 || response.statusCode == 201) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Patient updated successfully")),
        );
        await fetchPatients();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Failed to update patient")),
        );
      }
    } catch (e) {
      debugPrint("Update error: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error updating patient: $e")),
      );
    } finally {
      setState(() {
        loadingItemId = null;
      });
    }
  }

  // Opens bottom sheet to edit a patient
  void _openEditSheet(Map<String, dynamic> patient) {
    final id = (patient["id"] is int) ? patient["id"] as int : int.tryParse(patient["id"].toString()) ?? 0;

    final TextEditingController nameCtrl = TextEditingController(text: patient["Name"] ?? "");
    final TextEditingController ageCtrl = TextEditingController(text: patient["Age"]?.toString() ?? "");
    final TextEditingController genderCtrl = TextEditingController(text: patient["gender"] ?? "");
    final TextEditingController phoneCtrl = TextEditingController(text: patient["Phonenumber"]?.toString() ?? "");
    final TextEditingController addressCtrl = TextEditingController(text: patient["Address"] ?? "");
    final TextEditingController conditionCtrl = TextEditingController(text: patient["condition"] ?? "");
    String? newFilePath; // selected new file path
    bool updating = false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return StatefulBuilder(builder: (contextSB, setStateSB) {
          Future<void> pickNewFile() async {
            final result = await FilePicker.platform.pickFiles(type: FileType.any);
            if (result != null) {
              setStateSB(() {
                newFilePath = result.files.single.path;
              });
            }
          }

          return Padding(
            padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
            child: Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF2A2A2A),
                borderRadius: BorderRadius.circular(16),
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text("Edit Patient", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    _buildEditField(nameCtrl, "Name", Icons.person),
                    const SizedBox(height: 8),
                    _buildEditField(ageCtrl, "Age", Icons.calendar_today, keyboard: TextInputType.number),
                    const SizedBox(height: 8),
                    _buildEditField(genderCtrl, "Gender", Icons.male),
                    const SizedBox(height: 8),
                    _buildEditField(phoneCtrl, "Phone", Icons.phone, keyboard: TextInputType.phone),
                    const SizedBox(height: 8),
                    _buildEditField(addressCtrl, "Address", Icons.home),
                    const SizedBox(height: 8),
                    _buildEditField(conditionCtrl, "Condition", Icons.health_and_safety),
                    const SizedBox(height: 12),

                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            readOnly: true,
                            style: const TextStyle(color: Colors.white),
                            decoration: InputDecoration(
                              hintText: newFilePath != null ? newFilePath!.split('/').last : (patient["Upload"] != null ? patient["Upload"].toString().split('/').last : "No file"),
                              hintStyle: const TextStyle(color: Colors.white70),
                              filled: true,
                              fillColor: Colors.grey[800],
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide.none,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: () async {
                            await pickNewFile();
                          },
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                            backgroundColor: Colors.blueAccent,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          child: const Text("Change File"),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: updating
                            ? null
                            : () async {
                                setStateSB(() {
                                  updating = true;
                                });
                                await updatePatient(
                                  id,
                                  name: nameCtrl.text,
                                  age: ageCtrl.text,
                                  gender: genderCtrl.text,
                                  phone: phoneCtrl.text,
                                  address: addressCtrl.text,
                                  condition: conditionCtrl.text,
                                  filePath: newFilePath,
                                );
                                setStateSB(() {
                                  updating = false;
                                });
                                if (mounted) Navigator.of(ctx).pop();
                              },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.greenAccent[700],
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        child: updating
                            ? const SizedBox(height: 18, width: 18, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.black))
                            : const Text("Update", style: TextStyle(color: Colors.black)),
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextButton(
                      onPressed: () => Navigator.of(ctx).pop(),
                      child: const Text("Cancel", style: TextStyle(color: Colors.white70)),
                    ),
                  ],
                ),
              ),
            ),
          );
        });
      },
    );
  }

  Widget _buildEditField(TextEditingController controller, String hint, IconData icon, {TextInputType keyboard = TextInputType.text}) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboard,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white54),
        prefixIcon: Icon(icon, color: Colors.white70),
        filled: true,
        fillColor: Colors.grey[800],
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
      ),
    );
  }

  Future<void> _confirmDelete(int id) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Delete patient"),
        content: const Text("Are you sure you want to delete this patient?"),
        actions: [
          TextButton(onPressed: () => Navigator.of(ctx).pop(false), child: const Text("Cancel")),
          TextButton(onPressed: () => Navigator.of(ctx).pop(true), child: const Text("Delete", style: TextStyle(color: Colors.red))),
        ],
      ),
    );

    if (confirmed == true) {
      await deletePatient(id);
    }
  }

  Widget _buildPatientCard(Map<String, dynamic> patient) {
    final id = (patient["id"] is int) ? patient["id"] as int : int.tryParse(patient["id"].toString()) ?? 0;
    final uploading = loadingItemId == id;

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: Colors.grey[900],
      elevation: 6,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        title: Text(
          patient["Name"] ?? "",
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
        ),
        subtitle: Text(
          "Age: ${patient["Age"] ?? ""}, Gender: ${patient["gender"] ?? ""}\n"
          "Phone: ${patient["Phonenumber"] ?? ""}\n"
          "Address: ${patient["Address"] ?? ""}\n"
          "Condition: ${patient["condition"] ?? ""}\n"
          "File: ${patient["Upload"] != null && patient["Upload"].toString().isNotEmpty ? patient["Upload"].toString().split('/').last : "No file"}",
          style: const TextStyle(color: Colors.white70),
        ),
        isThreeLine: true,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: uploading ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)) : const Icon(Icons.edit, color: Colors.amber),
              onPressed: uploading ? null : () => _openEditSheet(patient),
            ),
            IconButton(
              icon: uploading ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)) : const Icon(Icons.delete, color: Colors.redAccent),
              onPressed: uploading ? null : () => _confirmDelete(id),
            ),
          ],
        ),
      ),
    );
  }

  // Main UI
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Patients"),
        backgroundColor: Colors.black,
        centerTitle: true,
        actions: [
          IconButton(
            icon: listRefreshing ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)) : const Icon(Icons.refresh),
            onPressed: listRefreshing
                ? null
                : () async {
                    setState(() => listRefreshing = true);
                    await fetchPatients();
                    setState(() => listRefreshing = false);
                  },
          ),
        ],
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(colors: [Color(0xFF1C1C1C), Color(0xFF434343)], begin: Alignment.topCenter, end: Alignment.bottomCenter),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: isFetching
              ? const Center(child: CircularProgressIndicator())
              : patients.isEmpty
                  ? const Center(child: Text("No patients found", style: TextStyle(color: Colors.white70, fontSize: 16)))
                  : RefreshIndicator(
                      onRefresh: fetchPatients,
                      child: ListView.builder(
                        itemCount: patients.length,
                        itemBuilder: (context, index) => _buildPatientCard(patients[index]),
                      ),
                    ),
        ),
      ),
    );
  }
}
