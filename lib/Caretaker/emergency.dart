import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class EmergencyContactsScreen extends StatelessWidget {
  EmergencyContactsScreen({super.key});

  // ---------- DUMMY CONTACTS ----------
  final List<Map<String, String>> emergencyContacts = [
    {"name": "Police", "phone": "9567414247"},
    {"name": "Ambulance", "phone": "9544183038"},
  ];

  Future<void> _callContact(String phone) async {
    final Uri callUri = Uri(scheme: "tel", path: phone);
    if (await canLaunchUrl(callUri)) {
      await launchUrl(callUri);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Emergency Contacts"),
        centerTitle: true,
        backgroundColor: Colors.deepPurpleAccent,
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
            colors: [Color(0xFF1E1E2C), Color(0xFF575FCF)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: emergencyContacts.length,
          itemBuilder: (context, index) {
            final contact = emergencyContacts[index];

            return Card(
              color: Colors.white.withOpacity(0.07),
              elevation: 4,
              margin: const EdgeInsets.symmetric(vertical: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: ListTile(
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 12, horizontal: 16),

                // Avatar
                leading: CircleAvatar(
                  backgroundColor: Colors.deepPurpleAccent,
                  child: Text(
                    contact["name"]![0].toUpperCase(),
                    style: const TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),

                // Name
                title: Text(
                  contact["name"] ?? "",
                  style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18),
                ),

                // Phone
                subtitle: Text(
                  contact["phone"] ?? "",
                  style:
                      const TextStyle(color: Colors.white70, fontSize: 14),
                ),

                // Call Button
                trailing: IconButton(
                  icon: const Icon(Icons.call, color: Colors.greenAccent),
                  onPressed: () => _callContact(contact["phone"]!),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
