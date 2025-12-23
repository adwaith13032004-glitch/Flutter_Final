import 'package:flutter/material.dart';
import 'package:saathiai/Caretaker/acceptreject.dart';
import 'package:saathiai/Caretaker/caretakercapture.dart';
import 'package:saathiai/Caretaker/emergency.dart';
import 'package:saathiai/Caretaker/userreview.dart';
import 'package:saathiai/apprating.dart';
import 'package:saathiai/capture.dart';


class CaretakerHomeScreen extends StatelessWidget {
   CaretakerHomeScreen({super.key});

  final List<_HomeOption> options = [
    const _HomeOption(
      icon: Icons.person_add_alt_1,
      label: "User Requests",
      screen: CaretakerRequestScreen(),
      color: Colors.deepPurple,
    ),
    _HomeOption(
      icon: Icons.contact_phone,
      label: "Emergency Contacts",
      screen: EmergencyContactsScreen(),
      color: Colors.teal,
    ),
    const _HomeOption(
      icon: Icons.star,
      label: "User Reviews",
      screen: UserReviewsScreen(),
      color: Colors.blueAccent,
    ),
    const _HomeOption(
      icon: Icons.feedback,
      label: "App Feedback",
      screen: RatingReviewScreen(),
      color: Colors.blueAccent,
    ),  
    const _HomeOption(
      icon: Icons.camera,
      label: "Capture",
      screen: CameraApiPage(),
      color: Colors.yellowAccent,
    ),
    const _HomeOption(
      icon: Icons.video_camera_back,
      label: "Detection",
      screen: CameraApiPage(),
      color: Color.fromARGB(255, 172, 56, 56),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text(
          "Caretaker Home",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
        backgroundColor: Colors.black,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_outlined, color: Colors.white),
            tooltip: "Logout",
            onPressed: () {
              debugPrint("Logout pressed");
              Navigator.pop(context);
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 20),
            const CircleAvatar(
              radius: 45,
              backgroundColor: Colors.white10,
              child: Icon(Icons.person, size: 60, color: Colors.white),
            ),
            const SizedBox(height: 15),
            const Text(
              "Welcome Caretaker",
              style: TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 25),
            Expanded(
              child: GridView.builder(
                itemCount: options.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1,
                ),
                itemBuilder: (context, index) {
                  final option = options[index];
                  return _buildOptionCard(context, option);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionCard(BuildContext context, _HomeOption option) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => option.screen),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: option.color.withOpacity(0.85),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: option.color.withOpacity(0.4),
              blurRadius: 10,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: Colors.white24,
              child: Icon(option.icon, size: 34, color: Colors.white),
            ),
            const SizedBox(height: 12),
            Text(
              option.label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeOption {
  final IconData icon;
  final String label;
  final Widget screen;
  final Color color;

  const _HomeOption({
    required this.icon,
    required this.label,
    required this.screen,
    required this.color,
  });
}
