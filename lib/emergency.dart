// // import 'package:flutter/material.dart';
// // import 'package:saathiai/Api/loginApi.dart';
// // import 'package:saathiai/Api/userRegisterapi.dart';
// // import 'package:url_launcher/url_launcher.dart';
// // import 'package:dio/dio.dart';

// // class EmergencyScreenUser extends StatefulWidget {
// //   const EmergencyScreenUser({super.key});

// //   @override
// //   State<EmergencyScreenUser> createState() => _EmergencyScreenUserState();
// // }

// // class _EmergencyScreenUserState extends State<EmergencyScreenUser> {
// //   final TextEditingController _nameController = TextEditingController();
// //   final TextEditingController _phoneController = TextEditingController();

// //   final Dio dio = Dio();

// //   List<dynamic> emergencyContacts = [
  
// //   ];

// //   // --------------------------
// //   // POST API CALL (DIO)
// //   // --------------------------
// //   Future<void> _uploadContact(String name, String phone) async {
// //     try {
// //       final String apiUrl = "$baseUrl/contacts/$loginind";

// //       final response = await dio.post(
// //         apiUrl,
// //         data: {"Name": name, "phone": phone},
// //       );

// //       if (response.statusCode == 200 || response.statusCode == 201) {
// //         ScaffoldMessenger.of(context).showSnackBar(
// //           const SnackBar(content: Text("Contact uploaded to server")),
// //         );
// //       } else {
// //         ScaffoldMessenger.of(context).showSnackBar(
// //           const SnackBar(content: Text("Failed to upload contact")),
// //         );
// //       }
// //     } catch (e) {
// //       ScaffoldMessenger.of(
// //         context,
// //       ).showSnackBar(SnackBar(content: Text("Error uploading: $e")));
// //     }
// //   }

// //   Future<void> viewcontacts() async {
// //     try {
// //       final String apiUrl = "$baseUrl/contacts/$loginind";

// //       final response = await dio.get(apiUrl);
// //       print(response.data);
// //       if (response.statusCode == 200 || response.statusCode == 201) {
// //         setState(() {
// //           emergencyContacts = response.data;
// //         });

// //         ScaffoldMessenger.of(
// //           context,
// //         ).showSnackBar(const SnackBar(content: Text("Contact fetched")));
// //       } else {
// //         ScaffoldMessenger.of(
// //           context,
// //         ).showSnackBar(const SnackBar(content: Text("Failed")));
// //       }
// //     } catch (e) {
// //       ScaffoldMessenger.of(
// //         context,
// //       ).showSnackBar(SnackBar(content: Text("Error uploading: $e")));
// //     }
// //   }

// //   @override
// //   void initState() {
// //     // TODO: implement initState
// //     super.initState();
// //     viewcontacts();
// //   }

// //   // --------------------------
// //   // ADD CONTACT LOCALLY + API
// //   // --------------------------
// //   void _addContact() {
// //     if (_nameController.text.isNotEmpty && _phoneController.text.isNotEmpty) {
// //       String name = _nameController.text;
// //       String phone = _phoneController.text;

// //       // Add to local list
// //       setState(() {
// //         emergencyContacts.add({"Name": name, "phone": phone});
// //       });

// //       // API Call
// //       _uploadContact(name, phone);

// //       _nameController.clear();
// //       _phoneController.clear();

// //       ScaffoldMessenger.of(context).showSnackBar(
// //         const SnackBar(content: Text("Contact added successfully")),
// //       );
// //     } else {
// //       ScaffoldMessenger.of(
// //         context,
// //       ).showSnackBar(const SnackBar(content: Text("Please fill all fields")));
// //     }
// //   }

// //   void _deleteContact(int index) {
// //     setState(() {
// //       emergencyContacts.removeAt(index);
// //     });
// //   }

// //   Future<void> _callContact(String phone) async {
// //     final Uri callUri = Uri(scheme: "tel", path: phone);
// //     if (await canLaunchUrl(callUri)) {
// //       await launchUrl(callUri);
// //     } else {
// //       ScaffoldMessenger.of(
// //         context,
// //       ).showSnackBar(const SnackBar(content: Text("Could not launch dialer")));
// //     }
// //   }

// //   void _showAddContactDialog() {
// //     showDialog(
// //       context: context,
// //       builder: (_) => AlertDialog(
// //         backgroundColor: Colors.grey[900],
// //         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
// //         title: const Text(
// //           "Add Emergency Contact",
// //           style: TextStyle(color: Colors.white),
// //         ),
// //         content: Column(
// //           mainAxisSize: MainAxisSize.min,
// //           children: [
// //             _buildInputField(
// //               controller: _nameController,
// //               hint: "Contact Name",
// //               icon: Icons.person,
// //             ),
// //             const SizedBox(height: 12),
// //             _buildInputField(
// //               controller: _phoneController,
// //               hint: "Phone Number",
// //               icon: Icons.phone,
// //               keyboardType: TextInputType.phone,
// //             ),
// //           ],
// //         ),
// //         actions: [
// //           ElevatedButton(
// //             onPressed: () {
// //               _addContact();
// //               Navigator.pop(context);
// //             },
// //             style: ElevatedButton.styleFrom(
// //               backgroundColor: Colors.deepPurpleAccent,
// //               shape: RoundedRectangleBorder(
// //                 borderRadius: BorderRadius.circular(16),
// //               ),
// //             ),
// //             child: const Text("Add"),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       floatingActionButton: FloatingActionButton(
// //         backgroundColor: Colors.deepPurpleAccent,
// //         onPressed: _showAddContactDialog,
// //         child: const Icon(Icons.add_call, color: Colors.white),
// //       ),
// //       appBar: AppBar(
// //         title: const Text("Emergency Contacts"),
// //         centerTitle: true,
// //         backgroundColor: Colors.deepPurpleAccent,
// //         elevation: 6,
// //         shape: const RoundedRectangleBorder(
// //           borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
// //         ),
// //       ),
// //       body: Container(
// //         width: double.infinity,
// //         height: double.infinity,
// //         decoration: const BoxDecoration(
// //           gradient: LinearGradient(
// //             colors: [Color(0xFF1E1E2C), Color(0xFF575FCF)],
// //             begin: Alignment.topCenter,
// //             end: Alignment.bottomCenter,
// //           ),
// //         ),
// //         child: SafeArea(
// //           child: emergencyContacts.isEmpty
// //               ? const Center(
// //                   child: Text(
// //                     "No emergency contacts added yet",
// //                     style: TextStyle(color: Colors.white70, fontSize: 16),
// //                   ),
// //                 )
// //               : ListView.builder(
// //                   padding: const EdgeInsets.all(16),
// //                   itemCount: emergencyContacts.length,
// //                   itemBuilder: (context, index) {
// //                     final contact = emergencyContacts[index];
// //                     return Card(
// //                       color: Colors.white.withOpacity(0.05),
// //                       shadowColor: Colors.black45,
// //                       elevation: 6,
// //                       shape: RoundedRectangleBorder(
// //                         borderRadius: BorderRadius.circular(20),
// //                       ),
// //                       margin: const EdgeInsets.symmetric(vertical: 8),
// //                       child: ListTile(
// //                         contentPadding: const EdgeInsets.symmetric(
// //                           vertical: 12,
// //                           horizontal: 16,
// //                         ),
// //                         leading: CircleAvatar(
// //                           backgroundColor: Colors.deepPurpleAccent,
// //                           child: Icon(Icons.person),
// //                         ),
// //                         title: Text(
// //                           contact["Name"] ?? "",
// //                           style: const TextStyle(
// //                             color: Colors.white,
// //                             fontWeight: FontWeight.bold,
// //                             fontSize: 18,
// //                           ),
// //                         ),
// //                         subtitle: Text(
// //                           "Phone: ${contact["phone"].toString()}",
// //                           style: const TextStyle(
// //                             color: Colors.white70,
// //                             fontSize: 14,
// //                           ),
// //                         ),
// //                         trailing: Row(
// //                           mainAxisSize: MainAxisSize.min,
// //                           children: [
// //                             IconButton(
// //                               icon: const Icon(
// //                                 Icons.call,
// //                                 color: Colors.greenAccent,
// //                               ),
// //                               onPressed: () =>
// //                                   _callContact(contact["phone"] ?? ""),
// //                             ),
// //                             IconButton(
// //                               icon: const Icon(
// //                                 Icons.delete,
// //                                 color: Colors.redAccent,
// //                               ),
// //                               onPressed: () => _deleteContact(index),
// //                             ),
// //                           ],
// //                         ),
// //                       ),
// //                     );
// //                   },
// //                 ),
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _buildInputField({
// //     required TextEditingController controller,
// //     required String hint,
// //     required IconData icon,
// //     TextInputType keyboardType = TextInputType.text,
// //   }) {
// //     return TextFormField(
// //       controller: controller,
// //       keyboardType: keyboardType,
// //       style: const TextStyle(color: Colors.white),
// //       decoration: InputDecoration(
// //         hintText: hint,
// //         hintStyle: const TextStyle(color: Colors.white60),
// //         prefixIcon: Icon(icon, color: Colors.white70),
// //         filled: true,
// //         fillColor: Colors.white.withOpacity(0.05),
// //         border: OutlineInputBorder(
// //           borderRadius: BorderRadius.circular(16),
// //           borderSide: BorderSide.none,
// //         ),
// //       ),
// //     );
// //   }
// // }

// // import 'package:flutter/material.dart';
// // import 'package:saathiai/Api/loginApi.dart';
// // import 'package:saathiai/Api/userRegisterapi.dart';
// // import 'package:url_launcher/url_launcher.dart';
// // import 'package:dio/dio.dart';

// // class EmergencyScreenUser extends StatefulWidget {
// //   const EmergencyScreenUser({super.key});

// //   @override
// //   State<EmergencyScreenUser> createState() => _EmergencyScreenUserState();
// // }

// // class _EmergencyScreenUserState extends State<EmergencyScreenUser> {
// //   final TextEditingController _nameController = TextEditingController();
// //   final TextEditingController _phoneController = TextEditingController();

// //   final Dio dio = Dio();

// //   /// 🔹 FINAL CONTACT LIST
// //   List<Map<String, dynamic>> emergencyContacts = [];

// //   /// 🔹 DUMMY CONTACTS
// //   final List<Map<String, dynamic>> dummyContacts = [
// //     {
// //       "Name": "Police",
// //       "phone": "100",
// //       "isDummy": true,
// //     },
// //     {
// //       "Name": "Ambulance",
// //       "phone": "108",
// //       "isDummy": true,
// //     },
// //   ];

// //   // --------------------------
// //   // POST API (WORKING)
// //   // --------------------------
// //   Future<void> _uploadContact(String name, String phone) async {
// //     try {
// //       final String apiUrl = "$baseUrl/contacts/$loginind";

// //       final response = await dio.post(
// //         apiUrl,
// //         data: {"Name": name, "phone": phone},
// //       );

// //       if (response.statusCode == 200 || response.statusCode == 201) {
// //         ScaffoldMessenger.of(context).showSnackBar(
// //           const SnackBar(content: Text("Contact uploaded")),
// //         );
// //       }
// //     } catch (e) {
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         SnackBar(content: Text("Upload error: $e")),
// //       );
// //     }
// //   }

// //   // --------------------------
// //   // GET CONTACTS (FIXED)
// //   // --------------------------
// //   Future<void> viewContacts() async {
// //     try {
// //       final String apiUrl = "$baseUrl/contacts/$loginind";

// //       final response = await dio.get(apiUrl);

// //       if (response.statusCode == 200) {
// //         final List<dynamic> backendData = response.data;

// //         /// 🔹 SAFE CONVERSION
// //         final List<Map<String, dynamic>> backendContacts =
// //             backendData.map<Map<String, dynamic>>((item) {
// //           final Map<String, dynamic> data =
// //               Map<String, dynamic>.from(item);

// //           return {
// //             "Name": data["Name"] ?? "",
// //             "phone": data["phone"] ?? "",
// //             "isDummy": false,
// //           };
// //         }).toList();

// //         setState(() {
// //           emergencyContacts = [
// //             ...dummyContacts, // Police & Ambulance
// //             ...backendContacts,
// //           ];
// //         });
// //       }
// //     } catch (e) {
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         SnackBar(content: Text("Fetch error: $e")),
// //       );
// //     }
// //   }

// //   @override
// //   void initState() {
// //     super.initState();
// //     viewContacts();
// //   }

// //   // --------------------------
// //   // ADD CONTACT
// //   // --------------------------
// //   void _addContact() {
// //     if (_nameController.text.isEmpty || _phoneController.text.isEmpty) {
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         const SnackBar(content: Text("Fill all fields")),
// //       );
// //       return;
// //     }

// //     final name = _nameController.text;
// //     final phone = _phoneController.text;

// //     setState(() {
// //       emergencyContacts.add({
// //         "Name": name,
// //         "phone": phone,
// //         "isDummy": false,
// //       });
// //     });

// //     _uploadContact(name, phone);

// //     _nameController.clear();
// //     _phoneController.clear();
// //   }

// //   void _deleteContact(int index) {
// //     if (emergencyContacts[index]["isDummy"] == true) return;

// //     setState(() {
// //       emergencyContacts.removeAt(index);
// //     });
// //   }

// //   Future<void> _callContact(String phone) async {
// //     final Uri uri = Uri(scheme: "tel", path: phone);
// //     if (await canLaunchUrl(uri)) {
// //       await launchUrl(uri);
// //     }
// //   }

// //   void _showAddContactDialog() {
// //     showDialog(
// //       context: context,
// //       builder: (_) => AlertDialog(
// //         backgroundColor: Colors.grey[900],
// //         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
// //         title: const Text(
// //           "Add Emergency Contact",
// //           style: TextStyle(color: Colors.white),
// //         ),
// //         content: Column(
// //           mainAxisSize: MainAxisSize.min,
// //           children: [
// //             _buildInputField(
// //               controller: _nameController,
// //               hint: "Contact Name",
// //               icon: Icons.person,
// //             ),
// //             const SizedBox(height: 12),
// //             _buildInputField(
// //               controller: _phoneController,
// //               hint: "Phone Number",
// //               icon: Icons.phone,
// //               keyboardType: TextInputType.phone,
// //             ),
// //           ],
// //         ),
// //         actions: [
// //           ElevatedButton(
// //             onPressed: () {
// //               _addContact();
// //               Navigator.pop(context);
// //             },
// //             child: const Text("Add"),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       floatingActionButton: FloatingActionButton(
// //         backgroundColor: Colors.deepPurpleAccent,
// //         onPressed: _showAddContactDialog,
// //         child: const Icon(Icons.add_call),
// //       ),
// //       appBar: AppBar(
// //         title: const Text("Emergency Contacts"),
// //         centerTitle: true,
// //         backgroundColor: Colors.deepPurpleAccent,
// //       ),
// //       body: emergencyContacts.isEmpty
// //           ? const Center(child: CircularProgressIndicator())
// //           : ListView.builder(
// //               padding: const EdgeInsets.all(16),
// //               itemCount: emergencyContacts.length,
// //               itemBuilder: (context, index) {
// //                 final contact = emergencyContacts[index];

// //                 return Card(
// //                   color: Colors.black87,
// //                   shape: RoundedRectangleBorder(
// //                       borderRadius: BorderRadius.circular(20)),
// //                   child: ListTile(
// //                     leading: CircleAvatar(
// //                       backgroundColor: Colors.deepPurpleAccent,
// //                       child: Icon(
// //                         contact["Name"] == "Police"
// //                             ? Icons.local_police
// //                             : contact["Name"] == "Ambulance"
// //                                 ? Icons.local_hospital
// //                                 : Icons.person,
// //                       ),
// //                     ),
// //                     title: Text(
// //                       contact["Name"],
// //                       style: const TextStyle(color: Colors.white),
// //                     ),
// //                     subtitle: Text(
// //                       "Phone: ${contact["phone"]}",
// //                       style: const TextStyle(color: Colors.white70),
// //                     ),
// //                     trailing: Row(
// //                       mainAxisSize: MainAxisSize.min,
// //                       children: [
// //                         IconButton(
// //                           icon:
// //                               const Icon(Icons.call, color: Colors.greenAccent),
// //                           onPressed: () =>
// //                               _callContact(contact["phone"]),
// //                         ),
// //                         if (contact["isDummy"] == false)
// //                           IconButton(
// //                             icon: const Icon(Icons.delete,
// //                                 color: Colors.redAccent),
// //                             onPressed: () => _deleteContact(index),
// //                           ),
// //                       ],
// //                     ),
// //                   ),
// //                 );
// //               },
// //             ),
// //     );
// //   }

// //   Widget _buildInputField({
// //     required TextEditingController controller,
// //     required String hint,
// //     required IconData icon,
// //     TextInputType keyboardType = TextInputType.text,
// //   }) {
// //     return TextField(
// //       controller: controller,
// //       keyboardType: keyboardType,
// //       style: const TextStyle(color: Colors.white),
// //       decoration: InputDecoration(
// //         hintText: hint,
// //         hintStyle: const TextStyle(color: Colors.white60),
// //         prefixIcon: Icon(icon, color: Colors.white),
// //         filled: true,
// //         fillColor: Colors.white10,
// //         border: OutlineInputBorder(
// //           borderRadius: BorderRadius.circular(16),
// //           borderSide: BorderSide.none,
// //         ),
// //       ),
// //     );
// //   }
// // }
// import 'package:flutter/material.dart';
// import 'package:saathiai/Api/loginApi.dart';
// import 'package:saathiai/Api/userRegisterapi.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'package:dio/dio.dart';

// class EmergencyScreenUser extends StatefulWidget {
//   const EmergencyScreenUser({super.key});

//   @override
//   State<EmergencyScreenUser> createState() => _EmergencyScreenUserState();
// }

// class _EmergencyScreenUserState extends State<EmergencyScreenUser> {
//   final TextEditingController _nameController = TextEditingController();
//   final TextEditingController _phoneController = TextEditingController();

//   final Dio dio = Dio();

//   /// 🔹 FINAL CONTACT LIST
//   List<Map<String, dynamic>> emergencyContacts = [];

//   /// 🔹 DUMMY CONTACTS
//   final List<Map<String, dynamic>> dummyContacts = [
//     {
//       "id": -1,
//       "Name": "Police",
//       "phone": "100",
//       "isDummy": true,
//     },
//     {
//       "id": -2,
//       "Name": "Ambulance",
//       "phone": "108",
//       "isDummy": true,
//     },
//   ];

//   // --------------------------
//   // DELETE CONTACT
//   // --------------------------
//   Future<void> _deleteContact(int id, int index) async {
//     try {
//       final String apiUrl = "$baseUrl/deletecontacts/$id";

//       final response = await dio.post(apiUrl);
//       print(response.data);

//       if (response.statusCode == 200 || response.statusCode == 204) {
//         setState(() {
//           emergencyContacts.removeAt(index);
//         });

//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text("Contact Deleted")),
//         );
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Delete error: $e")),
//       );
//     }
//   }

//   // --------------------------
//   // POST CONTACT
//   // --------------------------
//   Future<void> _uploadContact(String name, String phone) async {
//     try {
//       final String apiUrl = "$baseUrl/contacts/$loginind";

//       final response = await dio.post(
//         apiUrl,
//         data: {"Name": name, "phone": phone},
//       );

//       if (response.statusCode == 200 || response.statusCode == 201) {
//         viewContacts(); // 🔄 refresh list
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Upload error: $e")),
//       );
//     }
//   }

//   // --------------------------
//   // GET CONTACTS
//   // --------------------------
//   Future<void> viewContacts() async {
//     try {
//       final String apiUrl = "$baseUrl/contacts/$loginind";

//       final response = await dio.get(apiUrl);
//       print(response.data);

//       if (response.statusCode == 200) {
//         final List<dynamic> backendData = response.data;

//         final List<Map<String, dynamic>> backendContacts =
//             backendData.map<Map<String, dynamic>>((item) {
//           final Map<String, dynamic> data =
//               Map<String, dynamic>.from(item);

//           return {
//             "id": data["id"], // ✅ VERY IMPORTANT
//             "Name": data["Name"] ?? "",
//             "phone": data["phone"] ?? "",
//             "isDummy": false,
//           };
//         }).toList();

//         setState(() {
//           emergencyContacts = [
//             ...dummyContacts,
//             ...backendContacts,
//           ];
//         });
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Fetch error: $e")),
//       );
//     }
//   }

//   @override
//   void initState() {
//     super.initState();
//     viewContacts();
//   }

//   // --------------------------
//   // ADD CONTACT
//   // --------------------------
//   void _addContact() {
//     if (_nameController.text.isEmpty || _phoneController.text.isEmpty) return;

//     _uploadContact(_nameController.text, _phoneController.text);

//     _nameController.clear();
//     _phoneController.clear();
//   }

//   Future<void> _callContact(String phone) async {
//     final Uri uri = Uri(scheme: "tel", path: phone);
//     if (await canLaunchUrl(uri)) {
//       await launchUrl(uri);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       floatingActionButton: FloatingActionButton(
//         backgroundColor: Colors.deepPurpleAccent,
//         onPressed: _showAddContactDialog,
//         child: const Icon(Icons.add_call),
//       ),
//       appBar: AppBar(
//         title: const Text("Emergency Contacts"),
//         centerTitle: true,
//         backgroundColor: Colors.deepPurpleAccent,
//       ),
//       body: ListView.builder(
//         padding: const EdgeInsets.all(16),
//         itemCount: emergencyContacts.length,
//         itemBuilder: (context, index) {
//           final contact = emergencyContacts[index];

//           return Card(
//             color: Colors.black87,
//             child: ListTile(
//               title: Text(
//                 contact["Name"],
//                 style: const TextStyle(color: Colors.white),
//               ),
//               subtitle: Text(
//                 "Phone: ${contact["phone"]}",
//                 style: const TextStyle(color: Colors.white70),
//               ),
//               trailing: Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   IconButton(
//                     icon: const Icon(Icons.call, color: Colors.green),
//                     onPressed: () => _callContact(contact["phone"]),
//                   ),
//                   if (contact["isDummy"] == false)
//                     IconButton(
//                       icon: const Icon(Icons.delete, color: Colors.red),
//                       onPressed: () =>
//                           _deleteContact(contact["id"], index),
//                     ),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }

//   void _showAddContactDialog() {
//     showDialog(
//       context: context,
//       builder: (_) => AlertDialog(
//         backgroundColor: Colors.grey[900],
//         title: const Text("Add Contact", style: TextStyle(color: Colors.white)),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             _buildInputField(
//                 controller: _nameController,
//                 hint: "Name",
//                 icon: Icons.person),
//             _buildInputField(
//                 controller: _phoneController,
//                 hint: "Phone",
//                 icon: Icons.phone),
//           ],
//         ),
//         actions: [
//           ElevatedButton(
//             onPressed: () {
//               _addContact();
//               Navigator.pop(context);
//             },
//             child: const Text("Add"),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildInputField({
//     required TextEditingController controller,
//     required String hint,
//     required IconData icon,
//   }) {
//     return TextField(
//       controller: controller,
//       style: const TextStyle(color: Colors.white),
//       decoration: InputDecoration(
//         hintText: hint,
//         hintStyle: const TextStyle(color: Colors.white60),
//         prefixIcon: Icon(icon, color: Colors.white),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:saathiai/Api/loginApi.dart';
import 'package:saathiai/Api/userRegisterapi.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:dio/dio.dart';

class EmergencyScreenUser extends StatefulWidget {
  const EmergencyScreenUser({super.key});

  @override
  State<EmergencyScreenUser> createState() => _EmergencyScreenUserState();
}

class _EmergencyScreenUserState extends State<EmergencyScreenUser> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  final Dio dio = Dio();

  /// 🔹 FINAL CONTACT LIST
  List<Map<String, dynamic>> emergencyContacts = [];

  /// 🔹 DUMMY CONTACTS
  final List<Map<String, dynamic>> dummyContacts = [
    {
      "id": -1,
      "Name": "Police",
      "phone": "100",
      "isDummy": true,
    },
    {
      "id": -2,
      "Name": "Ambulance",
      "phone": "108",
      "isDummy": true,
    },
  ];

  // --------------------------
  // DELETE CONTACT
  // --------------------------
  Future<void> _deleteContact(int id, int index) async {
    try {
      final String apiUrl = "$baseUrl/deletecontacts/$id";

      final response = await dio.post(apiUrl);

      if (response.statusCode == 200 || response.statusCode == 204) {
        setState(() {
          emergencyContacts.removeAt(index);
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Contact Deleted")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Delete error: $e")),
      );
    }
  }

  // --------------------------
  // POST CONTACT
  // --------------------------
  Future<void> _uploadContact(String name, String phone) async {
    try {
      final String apiUrl = "$baseUrl/contacts/$loginind";

      final response = await dio.post(
        apiUrl,
        data: {"Name": name, "phone": phone},
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        viewContacts();
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Upload error: $e")),
      );
    }
  }

  // --------------------------
  // GET CONTACTS (FIXED)
  // --------------------------
  Future<void> viewContacts() async {
    try {
      final String apiUrl = "$baseUrl/contacts/$loginind";
      final response = await dio.get(apiUrl);

      if (response.statusCode == 200) {
        final List<dynamic> backendData = response.data;

        final List<Map<String, dynamic>> backendContacts =
            backendData.map<Map<String, dynamic>>((item) {
          final data = Map<String, dynamic>.from(item);

          return {
            "id": data["id"],
            "Name": data["Name"] ?? "",
            "phone": data["phone"].toString(), // ✅ FIX
            "isDummy": false,
          };
        }).toList();

        setState(() {
          emergencyContacts = [
            ...dummyContacts,
            ...backendContacts,
          ];
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Fetch error: $e")),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    viewContacts();
  }

  // --------------------------
  // ADD CONTACT
  // --------------------------
  void _addContact() {
    if (_nameController.text.isEmpty || _phoneController.text.isEmpty) return;

    _uploadContact(
      _nameController.text,
      _phoneController.text,
    );

    _nameController.clear();
    _phoneController.clear();
  }

  // --------------------------
  // CALL ACTION (SAFE)
  // --------------------------
  Future<void> _callContact(dynamic phone) async {
    final String phoneStr = phone.toString();

    final Uri uri = Uri(scheme: "tel", path: phoneStr);

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Cannot open dialer")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurpleAccent,
        onPressed: _showAddContactDialog,
        child: const Icon(Icons.add_call),
      ),
      appBar: AppBar(
        title: const Text("Emergency Contacts"),
        centerTitle: true,
        backgroundColor: Colors.deepPurpleAccent,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: emergencyContacts.length,
        itemBuilder: (context, index) {
          final contact = emergencyContacts[index];

          return Card(
            color: Colors.black87,
            child: ListTile(
              title: Text(
                contact["Name"],
                style: const TextStyle(color: Colors.white),
              ),
              subtitle: Text(
                "Phone: ${contact["phone"]}",
                style: const TextStyle(color: Colors.white70),
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  /// 📞 CALL ACTION (WORKING)
                  IconButton(
                    icon: const Icon(Icons.call, color: Colors.green),
                    onPressed: () =>
                        _callContact(contact["phone"]),
                  ),

                  /// 🗑 DELETE (ONLY BACKEND CONTACTS)
                  if (contact["isDummy"] == false)
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () =>
                          _deleteContact(contact["id"], index),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _showAddContactDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.grey[900],
        title: const Text("Add Contact", style: TextStyle(color: Colors.white)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildInputField(
              controller: _nameController,
              hint: "Name",
              icon: Icons.person,
            ),
            _buildInputField(
              controller: _phoneController,
              hint: "Phone",
              icon: Icons.phone,
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              _addContact();
              Navigator.pop(context);
            },
            child: const Text("Add"),
          ),
        ],
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
  }) {
    return TextField(
      controller: controller,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white60),
        prefixIcon: Icon(icon, color: Colors.white),
      ),
    );
  }
}
