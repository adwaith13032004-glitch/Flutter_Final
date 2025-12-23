import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:saathiai/Api/loginApi.dart';
import 'package:saathiai/Api/userRegisterapi.dart';
import 'package:saathiai/Caretaker/carelogin.dart';
import 'package:saathiai/edit.dart';
import 'package:saathiai/login.dart';

class UserProfileScreen extends StatefulWidget {
  const UserProfileScreen({super.key});

  @override
  State<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileScreen> {
  final Dio dio = Dio();
  Map<String, dynamic>? userData;
  bool loading = true;
  String? error;

  @override
  void initState() {
    super.initState();
    fetchUserProfile();
  }

  // -----------------------------
  // FETCH USER PROFILE
  // -----------------------------
  Future<void> fetchUserProfile() async {
    try {
      final String url = "$baseUrl/api/profile/$loginind";
      final response = await dio.get(url);

      if (response.statusCode == 200 || response.statusCode == 201) {
        setState(() {
          userData = Map<String, dynamic>.from(response.data);
          loading = false;
        });
      } else {
        setState(() {
          error = "Failed to fetch user data";
          loading = false;
        });
      }
    } catch (e) {
      setState(() {
        error = "Error: $e";
        loading = false;
      });
    }
  }

  // -----------------------------
  // UI
  // -----------------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(onPressed: () {
            Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => UserLoginScreen(),), (route)=>false);
          }, icon: const Icon(Icons.logout_outlined))
        ],
        title: const Text("User Profile"),
        backgroundColor: Colors.deepPurpleAccent,
        foregroundColor: Colors.black,
        centerTitle: true,
        elevation: 6,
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
        child: SafeArea(
          child: loading
              ? const Center(child: CircularProgressIndicator(color: Colors.white))
              : error != null
                  ? Center(
                      child: Text(
                        error!,
                        style: const TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    )
                  : SingleChildScrollView(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          // Profile Header
                          Stack(
                            alignment: Alignment.center,
                            children: [
                              Container(
                                height: 140,
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [Color(0xFF4343A5), Color(0xFF6A4BFF)],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                  borderRadius: BorderRadius.circular(24),
                                ),
                              ),
                              const CircleAvatar(
                                radius: 50,
                                backgroundColor: Colors.white24,
                                child: Icon(Icons.person, size: 60, color: Colors.white),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),

                          Text(
                            userData!["Name"] ?? "User Name",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 24),

                          // Info Card
                          Card(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(24),
                            ),
                            color: Colors.white.withOpacity(0.05),
                            elevation: 8,
                            shadowColor: Colors.black45,
                            child: Padding(
                              padding: const EdgeInsets.all(20),
                              child: Column(
                                children: [
                                  _buildInfoTile(
                                      Icons.person, "Name", userData!["Name"] ?? ""),
                                  const SizedBox(height: 12),
                                  _buildInfoTile(Icons.phone, "Phone",
                                      userData!["Phonenumber"].toString()),
                                  const SizedBox(height: 12),
                                  _buildInfoTile(Icons.location_on, "Address",
                                      userData!["Address"] ?? ""),
                                  const SizedBox(height: 12),
                                  _buildInfoTile(Icons.wc, "Gender",
                                      userData!["Gender"] ?? ""),

                                  const SizedBox(height: 24),

                                  // -----------------------------
                                  // EDIT BUTTON
                                  // -----------------------------
                                  SizedBox(
                                    width: double.infinity,
                                    child: ElevatedButton.icon(
                                      onPressed: () async {
                                        final bool? updated = await Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) => EditProfileScreen(
                                              existingData: userData!,
                                            ),
                                          ),
                                        );

                                        // Refresh after update
                                        if (updated == true) {
                                          fetchUserProfile();
                                        }
                                      },
                                      icon: const Icon(Icons.edit),
                                      label: const Text("Edit Profile"),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.deepPurpleAccent,
                                        foregroundColor: Colors.black,
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 16),
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
        ),
      ),
    );
  }

  Widget _buildInfoTile(IconData icon, String label, String value) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white24,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: Colors.white70),
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label,
                style: const TextStyle(
                    color: Colors.white70,
                    fontWeight: FontWeight.bold,
                    fontSize: 14)),
            const SizedBox(height: 4),
            Text(value,
                style: const TextStyle(color: Colors.white, fontSize: 16)),
          ],
        ),
      ],
    );
  }
}
