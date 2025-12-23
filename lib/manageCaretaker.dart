// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';
// import 'package:saathiai/Api/loginApi.dart';
// import 'package:saathiai/Api/userRegisterapi.dart';

// class CaretakerManagementScreen extends StatefulWidget {
//   const CaretakerManagementScreen({super.key});

//   @override
//   State<CaretakerManagementScreen> createState() =>
//       _CaretakerManagementScreenState();
// }

// class _CaretakerManagementScreenState extends State<CaretakerManagementScreen> {
//   final TextEditingController _nameController = TextEditingController();
//   final TextEditingController _phoneController = TextEditingController();
//   final TextEditingController _emailController = TextEditingController();
//   final TextEditingController _specializationController =
//       TextEditingController();
//   final TextEditingController _experienceController = TextEditingController();

//   List<Map<String, dynamic>> caretakerRequests = [];
// final dio =Dio();
// //-------------------------------
// // API: Fetch caretakers
// //-------------------------------
// Future<void> fetchCaretakers() async {
//   try {
//     final response = await dio.get("$baseUrl/api/caretaker");
// print(response.data);
//     if (response.statusCode == 200) {
//       setState(() {
//         caretakerRequests = List<Map<String, dynamic>>.from(response.data);
//       });
//     }
//   } catch (e) {
//     debugPrint("Fetch Error: $e");
//   }
// }

// //
// // API: Request caretaker
// //
// Future<void> requestCaretakers(int careid) async {
//   try{
//     final response = await dio.get(
//       "$baseUrl/api/book-caretaker/",
//       data: {
//         "user":loginind,
//         "care_id":careid,
//         // "request_date":
//       },
//     );

//     if (response.statusCode == 200)  {
//       // after adding new caretaker -> refersh list
//       fetchCaretakers();

//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Caretker Added Successfully")),
//       );
//     }
//   } catch (e) {
//     debugPrint("Add Error: $e");
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text("Failed to Add Caretaker")),
//     );
//   }
// }

//   void _sendRequest() {
//     if (_nameController.text.isNotEmpty &&
//         _phoneController.text.isNotEmpty &&
//         _emailController.text.isNotEmpty) {
//       setState(() {
//         caretakerRequests.add({
//           "name": _nameController.text,
//           "phone": _phoneController.text,
//           "email": _emailController.text,
//           "specialization": _specializationController.text,
//           "experience": _experienceController.text,
//         });
//       });

//       _nameController.clear();
//       _phoneController.clear();
//       _emailController.clear();
//       _specializationController.clear();
//       _experienceController.clear();

//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Request sent successfully")),
//       );
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Please fill all required fields")),
//       );
//     }
//   }

//   void _deleteRequest(int index) {
//     setState(() {
//       caretakerRequests.removeAt(index);
//     });
//   }
// @override
//   void initState() {
//     fetchCaretakers();
//     // TODO: implement initState
//     super.initState();
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Caretaker Requests"),
//         backgroundColor: Colors.deepPurpleAccent,
//         centerTitle: true,
//         elevation: 6,
//         shape: const RoundedRectangleBorder(
//             borderRadius: BorderRadius.vertical(bottom: Radius.circular(24))),
//       ),
//       body: Container(
//         width: double.infinity,
//         height: double.infinity,
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             colors: [Color(0xFF2C2C54), Color(0xFF575FCF)],
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//           ),
//         ),
//         child: Padding(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             children: [
//               // Form Card
//               Card(
//                 shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(24)),
//                 elevation: 10,
//                 shadowColor: Colors.black54,
//                 color: Colors.white.withOpacity(0.05),
//                 child: Padding(
//                   padding: const EdgeInsets.all(20),
//                   child: Column(
//                     children: [
//                       _buildInputField(_nameController, "Name", Icons.person),
//                       const SizedBox(height: 12),
//                       _buildInputField(_phoneController, "Phone", Icons.phone,
//                           keyboardType: TextInputType.phone),
//                       const SizedBox(height: 12),
//                       _buildInputField(
//                           _emailController, "Email", Icons.email,
//                           keyboardType: TextInputType.emailAddress),
//                       const SizedBox(height: 12),
//                       _buildInputField(_specializationController,
//                           "Specialization", Icons.medical_services),
//                       const SizedBox(height: 12),
//                       _buildInputField(
//                           _experienceController, "Experience (years)", Icons.work,
//                           keyboardType: TextInputType.number),
//                       const SizedBox(height: 20),
//                       SizedBox(
//                         width: double.infinity,
//                         child: ElevatedButton.icon(
//                           onPressed: _sendRequest,
//                           icon: const Icon(Icons.send),
//                           label: const Text("Send Request"),
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: const Color.fromARGB(255, 239, 238, 243),
//                             padding: const EdgeInsets.symmetric(vertical: 14),
//                             shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(16)),
//                             elevation: 6,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 20),
//               // List of Requests
//               Expanded(
//                 child: caretakerRequests.isEmpty
//                     ? const Center(
//                         child: Text(
//                           "No requests sent yet",
//                           style: TextStyle(
//                               color: Colors.white70,
//                               fontSize: 16,
//                               fontWeight: FontWeight.w500),
//                         ),
//                       )
//                     : ListView.builder(
//                         itemCount: caretakerRequests.length,
//                         itemBuilder: (context, index) {
//                           final request = caretakerRequests[index];
//                           return Card(
//                             margin: const EdgeInsets.symmetric(vertical: 8),
//                             shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(20)),
//                             elevation: 5,
//                             color: Colors.white.withOpacity(0.05),
//                             child: ListTile(
//                               contentPadding: const EdgeInsets.symmetric(
//                                   vertical: 12, horizontal: 16),
//                               title: Text(
//                                 request["Name"] ?? "",
//                                 style: const TextStyle(
//                                     color: Colors.white,
//                                     fontWeight: FontWeight.bold,
//                                     fontSize: 18),
//                               ),
//                               subtitle: Text(
//                                 "Phone: ${request["Phonenumber"]}\n"
//                                 "Email: ${request["Email"]}\n"
//                                 "Status: ${request["Status"]}\n"
//                                 "Address: ${request["Address"]} ",
//                                 style: const TextStyle(
//                                     color: Colors.white70, fontSize: 14),
//                               ),
//                               isThreeLine: true,
//                               trailing: IconButton(
//                                 icon: const Icon(Icons.delete,
//                                     color: Colors.redAccent),
//                                 onPressed: () => _deleteRequest(index),
//                               ),
//                             ),
//                           );
//                         },
//                       ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildInputField(TextEditingController controller, String hint,
//       IconData icon, {TextInputType keyboardType = TextInputType.text}) {
//     return TextFormField(
//       controller: controller,
//       keyboardType: keyboardType,
//       style: const TextStyle(color: Colors.white),
//       decoration: InputDecoration(
//         hintText: hint,
//         hintStyle: const TextStyle(color: Colors.white60),
//         prefixIcon: Icon(icon, color: Colors.white70),
//         filled: true,
//         fillColor: Colors.white.withOpacity(0.05),
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(16),
//           borderSide: BorderSide.none,
//         ),
//       ),
//     );
//   }
// }

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:saathiai/Api/loginApi.dart';
import 'package:saathiai/Api/userRegisterapi.dart';
import 'package:url_launcher/url_launcher.dart';

class CaretakerManagementScreen extends StatefulWidget {
  const CaretakerManagementScreen({super.key});

  @override
  State<CaretakerManagementScreen> createState() =>
      _CaretakerManagementScreenState();
}

class _CaretakerManagementScreenState extends State<CaretakerManagementScreen> {
  final dio = Dio();

  List<Map<String, dynamic>> caretakerRequests = [];
  final descCtrl = TextEditingController();
bool isLoading = false;

  // -------------------------------
  // API: Fetch caretakers
  // -------------------------------
  Future<void> fetchCaretakers() async {
    try {
      final response = await dio.get("$baseUrl/api/caretaker");
      print(response.data);
      if (response.statusCode == 200 || response.statusCode == 201) {
        setState(() {
          caretakerRequests = List<Map<String, dynamic>>.from(response.data);
        });descCtrl.clear();

      }
    } catch (e) {
      debugPrint("Fetch Error: $e");
    }
  }

  // --------------------------------
  // API: Book caretaker
  // --------------------------------
  Future<void> requestCaretakers(int careid, String description) async {
  setState(() {
    isLoading = true;
  });

  try {
    final response = await dio.post(
      "$baseUrl/book-caretaker/",
      data: {"user": loginind, "care_id": careid, "Description": description},
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Caretaker Booked Successfully")),
      );
      descCtrl.clear();
    }
  } catch (e) {
    debugPrint("Book Error: $e");
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Failed to Book Caretaker")),
    );
  } finally {
    setState(() {
      isLoading = false;
    });
  }
}
 Future<void> _callContact(String phone) async {
    final Uri callUri = Uri(scheme: "tel", path: phone);
    if (await canLaunchUrl(callUri)) {
      await launchUrl(callUri);
    }
  }


  @override
  void initState() {
    super.initState();
    fetchCaretakers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Caretaker Requests"),
        backgroundColor: Colors.deepPurpleAccent,
        centerTitle: true,
        elevation: 6,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
        ),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF2C2C54), Color(0xFF575FCF)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const SizedBox(height: 10),

              Expanded(
                child: caretakerRequests.isEmpty
                    ? const Center(
                        child: Text(
                          "No caretakers available",
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      )
                    : ListView.builder(
                        itemCount: caretakerRequests.length,
                        itemBuilder: (context, index) {
                          final c = caretakerRequests[index];

                          // Create read-only controllers
                          final nameCtrl = TextEditingController(
                            text: c["Name"] ?? "",
                          );
                          final phoneCtrl = TextEditingController(
                            text: c["Phonenumber"].toString(),
                          );
                          final emailCtrl = TextEditingController(
                            text: c["Email"] ?? "",
                          );
                          final statusCtrl = TextEditingController(
                            text: c["Status"] ?? "",
                          );
                          final addressCtrl = TextEditingController(
                            text: c["Address"] ?? "",
                          );

                          return Container(
                            margin: const EdgeInsets.only(bottom: 22),
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.07),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Column(
                              children: [
                                _buildReadonlyField(
                                  nameCtrl,
                                  "Name",
                                  Icons.person,
                                ),
                                const SizedBox(height: 12),
                                InkWell(
                                  onTap: () {
                                    _callContact(c["Phonenumber"].toString());
                                  },
                                  child: _buildReadonlyField(
                                    phoneCtrl,
                                    "Phone",
                                    Icons.phone,
                                  ),
                                ),

                                const SizedBox(height: 12),
                                _buildReadonlyField(
                                  emailCtrl,
                                  "Email",
                                  Icons.email,
                                ),
                                const SizedBox(height: 12),
                                _buildReadonlyField(
                                  statusCtrl,
                                  "Status",
                                  Icons.info,
                                ),
                                const SizedBox(height: 12),
                                _buildReadonlyField(
                                  addressCtrl,
                                  "Address",
                                  Icons.home,
                                ),
                                const SizedBox(height: 12),

                                _buildEditableField(
                                  descCtrl,
                                  "Enter Description",
                                  Icons.note,
                                ),
                                const SizedBox(height: 16),

                                const SizedBox(height: 16),

                                // BOOK BUTTON
                                SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      requestCaretakers(c["id"], descCtrl.text);
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.greenAccent,
                                      padding: const EdgeInsets.symmetric(vertical: 14),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      elevation: 8,
                                    ),
                                    child: isLoading
                                        ? const SizedBox(
                                            height: 20,
                                            width: 20,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 3,
                                              color: Colors.black,
                                            ),
                                          )
                                        : const Text(
                                            "BOOK",
                                            style: TextStyle(color: Colors.black, fontSize: 16),
                                          ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // -----------------------------------
  // REUSABLE READ-ONLY input field
  // -----------------------------------
  Widget _buildReadonlyField(
    TextEditingController controller,
    String hint,
    IconData icon,
  ) {
    return TextFormField(
      controller: controller,
      readOnly: true,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white54),
        prefixIcon: Icon(icon, color: Colors.white70),
        filled: true,
        fillColor: Colors.white.withOpacity(0.05),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  // -----------------------------------
  // REUSABLE EDITABLE input field
  // -----------------------------------
  Widget _buildEditableField(
    TextEditingController controller,
    String hint,
    IconData icon,
  ) {
    return TextFormField(
      controller: controller,
      style: const TextStyle(color: Colors.white),
      maxLines: 3,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white54),
        prefixIcon: Icon(icon, color: Colors.white70),
        filled: true,
        fillColor: Colors.white.withOpacity(0.05),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
