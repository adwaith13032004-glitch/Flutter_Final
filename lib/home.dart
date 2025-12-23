// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';
// import 'package:audioplayers/audioplayers.dart';
// import 'package:flutter/services.dart';
// import 'package:vibration/vibration.dart';
// import 'package:saathiai/Api/userRegisterapi.dart';
// import 'package:saathiai/Caretaker/emergency.dart';
// import 'package:saathiai/Caretakerbookinghistroy.dart';
// import 'package:saathiai/apprating.dart';
// import 'package:saathiai/capture.dart';
// import 'package:saathiai/complaint.dart';
// import 'package:saathiai/emergency.dart';
// import 'package:saathiai/manageCaretaker.dart';
// import 'package:saathiai/managePatients.dart';
// import 'package:saathiai/patients.dart';
// import 'package:saathiai/userview.dart';

// class UserHomeScreen extends StatefulWidget {
//   const UserHomeScreen({super.key});

//   @override
//   State<UserHomeScreen> createState() => _UserHomeScreenState();
// }

// class _UserHomeScreenState extends State<UserHomeScreen> {
//   final Dio _dio = Dio();
//   final AudioPlayer _audioPlayer = AudioPlayer(); // Audio player instance
//   bool _isVibrating = false;

//   /// Play alert sound
//  Future<void> _playAlertSound() async {
//     try {
//       // Play sound from assets
//       await _audioPlayer.play(AssetSource('sos.mp3'));
//     } catch (e) {
//       print("Error playing sound: $e");

//       // Fallback to system sound
//       try {
//         // Alternative 1: Use system alert sound
//         await _audioPlayer.play(DeviceFileSource('/system/media/audio/alarms/Alarm_Beep_03.ogg'));
//       } catch (e2) {
//         print("Error playing system sound: $e2");

//         // Alternative 2: Use built-in system sound (no assets needed)
//         await SystemSound.play(SystemSoundType.alert);
//       }
//     }
//   }

//   /// Start vibration
//   Future<void> _startVibration() async {
//     if (_isVibrating) return;

//     _isVibrating = true;

//     // Check if device can vibrate
//     bool? canVibrate = await Vibration.hasVibrator();
//     if (canVibrate == true) {
//       // Vibrate pattern: wait 0s, vibrate 1s, wait 0.5s, vibrate 1s
//       Vibration.vibrate(
//         pattern: [0, 1000, 500, 1000],
//         intensities: [128, 255, 128, 255], // Different intensities
//       );

//       // Stop vibration after 5 seconds
//       await Future.delayed(const Duration(seconds: 5));
//       await Vibration.cancel();
//     }

//     _isVibrating = false;
//   }

//   /// 🔹 Detect API
//   Future<bool> detct() async {
//     try {
//       final response = await _dio.post('$baseUrl/api/detect');
//       return response.statusCode == 200 || response.statusCode == 201;
//     } catch (e) {
//       print("Detect Error: $e");
//       return false;
//     }
//   }

//   /// Show alert with sound and vibration
//  /// Show alert with sound and vibration
// Future<void> _showAlert(bool success) async {
//   // Play sound and start vibration BEFORE showing dialog
//   _playAlertSound(); // Don't await this - let it play in background
//   _startVibration(); // Don't await this - let it vibrate in background

//   // Show the dialog immediately without waiting for sound/vibration to complete
//   showDialog(
//     context: context,
//     barrierDismissible: false,
//     barrierColor: Colors.black.withOpacity(0.8),
//     builder: (_) => Dialog(
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(30),
//       ),
//       elevation: 0,
//       backgroundColor: Colors.transparent,
//       child: Stack(
//         children: [
//           // Main Content
//           Container(
//             padding: const EdgeInsets.all(30),
//             margin: const EdgeInsets.only(top: 30),
//             decoration: BoxDecoration(
//               gradient: success
//                   ? LinearGradient(
//                       colors: [Colors.green.shade50, Colors.lightGreen.shade50],
//                       begin: Alignment.topLeft,
//                       end: Alignment.bottomRight,
//                     )
//                   : LinearGradient(
//                       colors: [Colors.red.shade50, Colors.orange.shade50],
//                       begin: Alignment.topLeft,
//                       end: Alignment.bottomRight,
//                     ),
//               borderRadius: BorderRadius.circular(30),
//               border: Border.all(
//                 color: success ? Colors.green.shade200 : Colors.red.shade200,
//                 width: 2,
//               ),
//               boxShadow: [
//                 BoxShadow(
//                   color: (success ? Colors.green : Colors.red).withOpacity(0.3),
//                   blurRadius: 25,
//                   spreadRadius: 5,
//                 ),
//               ],
//             ),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 const SizedBox(height: 20),
//                 // Icon with animation background
//                 Container(
//                   padding: const EdgeInsets.all(20),
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     color: success ? Colors.green.shade100 : Colors.red.shade100,
//                     border: Border.all(
//                       color: success ? Colors.green : Colors.red,
//                       width: 3,
//                     ),
//                     boxShadow: [
//                       BoxShadow(
//                         color: (success ? Colors.green : Colors.red).withOpacity(0.3),
//                         blurRadius: 15,
//                         spreadRadius: 3,
//                       ),
//                     ],
//                   ),
//                   child: Icon(
//                     success ? Icons.check_circle : Icons.warning_rounded,
//                     color: success ? Colors.green : Colors.red,
//                     size: 60,
//                   ),
//                 ),
//                 const SizedBox(height: 25),
//                 // Title
//                 Text(
//                   success ? "FALL DETECTED" : "DETECTION FAILED",
//                   style: TextStyle(
//                     fontSize: 24,
//                     fontWeight: FontWeight.w900,
//                     color: success ? Colors.green.shade800 : Colors.red.shade800,
//                     letterSpacing: 1.5,
//                   ),
//                 ),
//                 const SizedBox(height: 15),
//                 // Message
//                 Text(
//                   success
//                       ? "Emergency alert has been triggered!\nImmediate attention required."
//                       : "System unable to detect.\nPlease check camera or try again.",
//                   textAlign: TextAlign.center,
//                   style: const TextStyle(
//                     fontSize: 16,
//                     color: Colors.black87,
//                     height: 1.5,
//                   ),
//                 ),
//                 const SizedBox(height: 25),
//                 // Time Stamp
//                 Container(
//                   padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
//                   decoration: BoxDecoration(
//                     color: success ? Colors.green.shade100 : Colors.red.shade100,
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Icon(
//                         Icons.access_time,
//                         size: 18,
//                         color: success ? Colors.green : Colors.red,
//                       ),
//                       const SizedBox(width: 8),
//                       Text(
//                         DateTime.now().toString().substring(11, 16),
//                         style: TextStyle(
//                           fontWeight: FontWeight.bold,
//                           color: success ? Colors.green.shade800 : Colors.red.shade800,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 const SizedBox(height: 25),
//                 // Action Button
//                 SizedBox(
//                   width: double.infinity,
//                   child: ElevatedButton(
//                     onPressed: () {
//                       _audioPlayer.stop(); // Stop the sound when dialog is closed
//                       Vibration.cancel(); // Stop vibration when dialog is closed
//                       Navigator.pop(context);
//                     },
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: success ? Colors.green : Colors.red,
//                       foregroundColor: Colors.white,
//                       padding: const EdgeInsets.symmetric(vertical: 18),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(15),
//                       ),
//                       elevation: 5,
//                       shadowColor: (success ? Colors.green : Colors.red).withOpacity(0.5),
//                     ),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Icon(
//                           success ? Icons.check : Icons.close,
//                           size: 22,
//                         ),
//                         const SizedBox(width: 10),
//                         const Text(
//                           "ACKNOWLEDGE",
//                           style: TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                             letterSpacing: 1,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           // Top Indicator
//           Positioned(
//             top: 0,
//             left: 0,
//             right: 0,
//             child: Center(
//               child: Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 8),
//                 decoration: BoxDecoration(
//                   color: success ? Colors.green : Colors.red,
//                   borderRadius: BorderRadius.circular(20),
//                   boxShadow: [
//                     BoxShadow(
//                       color: (success ? Colors.green : Colors.red).withOpacity(0.5),
//                       blurRadius: 10,
//                     ),
//                   ],
//                 ),
//                 child: Text(
//                   success ? "EMERGENCY ALERT" : "SYSTEM ERROR",
//                   style: const TextStyle(
//                     color: Colors.white,
//                     fontWeight: FontWeight.bold,
//                     fontSize: 12,
//                     letterSpacing: 2,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     ),
//   );
// }
//   @override
//   void dispose() {
//     _audioPlayer.dispose(); // Clean up audio player
//     Vibration.cancel(); // Stop any ongoing vibration
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     /// ✅ OPTIONS MUST BE INSIDE build()
//     final List<_HomeOption> options = [
//       const _HomeOption(
//         icon: Icons.person_search,
//         label: "Request Caretaker",
//         screen: CaretakerManagementScreen(),
//         color: Colors.purple,
//       ),
//       const _HomeOption(
//         icon: Icons.contact_phone,
//         label: "Emergency Contacts",
//         screen: EmergencyScreenUser(),
//         color: Colors.teal,
//       ),
//       const _HomeOption(
//         icon: Icons.person,
//         label: "Manage Patients",
//         screen: PatientManagementScreen(),
//         color: Colors.orange,
//       ),
//       const _HomeOption(
//         icon: Icons.report_problem,
//         label: "Send Complaint",
//         screen: ComplaintManagementScreen(),
//         color: Colors.redAccent,
//       ),
//       const _HomeOption(
//         icon: Icons.feedback,
//         label: "App Feedback",
//         screen: RatingReviewScreen(),
//         color: Colors.blueAccent,
//       ),
//       const _HomeOption(
//         icon: Icons.star,
//         label: "Caretaker Booking History",
//         screen: CaretakerBookingHistoryScreen(),
//         color: Colors.amber,
//       ),
//       const _HomeOption(
//         icon: Icons.star,
//         label: "Patient Data",
//         screen: PatientListScreen(),
//         color: Colors.amber,
//       ),
//       const _HomeOption(
//         icon: Icons.person,
//         label: "Profile",
//         screen: UserProfileScreen(),
//         color: Colors.green,
//       ),

//       /// 🔹 CAPTURE → API CALL + POPUP
//       _HomeOption(
//         icon: Icons.video_camera_back,
//         label: "Detection",
//         color: const Color.fromARGB(255, 172, 56, 56),
//         onTap: () async {
//           // Show loading indicator
//           showDialog(
//             context: context,
//             barrierDismissible: false,
//             builder: (_) => const Center(
//               child: CircularProgressIndicator(color: Colors.white),
//             ),
//           );

//           bool success = await detct();

//           // Close loading indicator
//           Navigator.pop(context);

//           // Show alert with sound and vibration
//           await _showAlert(success);
//         },
//       ),

//       const _HomeOption(
//         icon: Icons.camera,
//         label: "Capture",
//         screen: CameraApiPage(),
//         color: Colors.green,
//       ),
//     ];

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("User Home"),
//         backgroundColor: Colors.black,
//         centerTitle: true,
//       ),
//       body: Container(
//         padding: const EdgeInsets.all(16),
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             colors: [Color(0xFF000000), Color(0xFF434343)],
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//           ),
//         ),
//         child: GridView.builder(
//           itemCount: options.length,
//           gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//             crossAxisCount: 2,
//             crossAxisSpacing: 16,
//             mainAxisSpacing: 16,
//           ),
//           itemBuilder: (context, index) {
//             return _buildOptionCard(context, options[index]);
//           },
//         ),
//       ),
//     );
//   }

//   Widget _buildOptionCard(BuildContext context, _HomeOption option) {
//     return GestureDetector(
//       onTap: () {
//         if (option.onTap != null) {
//           option.onTap!();
//         } else if (option.screen != null) {
//           Navigator.push(
//             context,
//             MaterialPageRoute(builder: (_) => option.screen!),
//           );
//         }
//       },
//       child: Container(
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(20),
//           color: option.color,
//           boxShadow: [
//             BoxShadow(
//               color: option.color.withOpacity(0.3),
//               blurRadius: 10,
//               offset: const Offset(0, 4),
//             ),
//           ],
//         ),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(option.icon, size: 32, color: Colors.white),
//             const SizedBox(height: 10),
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 8),
//               child: Text(
//                 option.label,
//                 textAlign: TextAlign.center,
//                 style: const TextStyle(
//                   color: Colors.white,
//                   fontWeight: FontWeight.bold,
//                   fontSize: 14,
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class _HomeOption {
//   final IconData icon;
//   final String label;
//   final Widget? screen;
//   final Color color;
//   final VoidCallback? onTap;

//   const _HomeOption({
//     required this.icon,
//     required this.label,
//     this.screen,
//     required this.color,
//     this.onTap,
//   });
// }

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/services.dart';
import 'package:saathiai/Api/loginApi.dart';
import 'package:vibration/vibration.dart';
import 'package:saathiai/Api/userRegisterapi.dart';
import 'package:saathiai/Caretakerbookinghistroy.dart';
import 'package:saathiai/apprating.dart';
import 'package:saathiai/capture.dart';
import 'package:saathiai/complaint.dart';
import 'package:saathiai/emergency.dart';
import 'package:saathiai/manageCaretaker.dart';
import 'package:saathiai/managePatients.dart';
import 'package:saathiai/patients.dart';
import 'package:saathiai/userview.dart';

class UserHomeScreen extends StatefulWidget {
  const UserHomeScreen({super.key});

  @override
  State<UserHomeScreen> createState() => _UserHomeScreenState();
}

class _UserHomeScreenState extends State<UserHomeScreen> {
  final Dio _dio = Dio();
  final AudioPlayer _audioPlayer = AudioPlayer();
  final MethodChannel _smsChannel = const MethodChannel('com.example.saathiai/sms');
  
  bool _isVibrating = false;
  bool _isSoundPlaying = false;
  List<String> _emergencyContacts = [];

  @override
  void initState() {
    super.initState();
    _fetchEmergencyContacts();
  }

  /// Fetch emergency contacts when screen initializes
  Future<void> _fetchEmergencyContacts() async {
    try {
      final response = await _dio.get('$baseUrl/api/Emergencycontactsapi/$loginind');
      print("API Response: ${response.data}");
      
      if (response.statusCode == 200) {
        List<dynamic> data = response.data;
        setState(() {
          _emergencyContacts = data.map<String>((contact) => contact['phone'].toString()).toList();
        });
        print("Fetched ${_emergencyContacts.length} emergency contacts: $_emergencyContacts");
      }
    } catch (e) {
      print("Error fetching contacts: $e");
    }
  }

  /// 🔹 Send SMS via Platform Channel - SIMPLIFIED
  Future<void> _sendEmergencySMS() async {
    if (_emergencyContacts.isEmpty) {
      print("No emergency contacts to notify");
      return;
    }
    
    String message = "🚨 EMERGENCY ALERT 🚨\n"
        "A fall has been detected! Immediate assistance required.\n"
        "Time: ${DateTime.now().toString().substring(11, 16)}\n"
        "Please respond immediately.";
    
    print("Attempting to send SMS to: $_emergencyContacts");
    
    for (String phone in _emergencyContacts) {
      try {
        print("Sending SMS to: $phone");
         _fetchEmergencyContacts();
        final result = await _smsChannel.invokeMethod('sendSMS', {
          'phoneNumber': phone,
          'message': message,
        });
        print("SMS result for $phone: $result");
      } catch (e) {
        print("Error sending SMS to $phone: $e");
      }
    }
  }

  /// 🔹 Detect API - SIMPLIFIED (No permission checks)
  Future<bool> detct() async {
    try {
      print("Calling detect API...");
      final response = await _dio.post('$baseUrl/api/detect');
      bool success = response.statusCode == 200 || response.statusCode == 201;
      print("Detect API result: $success");
      
      if (success) {
        // Try to send SMS directly
        if (_emergencyContacts.isNotEmpty) {
          print("Sending emergency SMS...");
          await _sendEmergencySMS();
        } else {
          print("No emergency contacts to notify");
        }
      }
      
      return success;
    } catch (e) {
      print("Detect Error: $e");
      return false;
    }
  }

  // ... KEEP ALL YOUR EXISTING CODE BELOW (playAlertSound, _startVibration, etc.)
  // ... Just replace the detct() and _sendEmergencySMS() methods above
  
  /// Play alert sound continuously
  Future<void> _playAlertSound() async {
    if (_isSoundPlaying) return;

    _isSoundPlaying = true;
    try {
      await _audioPlayer.setReleaseMode(ReleaseMode.loop);
      await _audioPlayer.play(AssetSource('sos.mp3'));
    } catch (e) {
      print("Error playing sound: $e");
      try {
        await _audioPlayer.play(
          DeviceFileSource('/system/media/audio/alarms/Alarm_Beep_03.ogg'),
        );
      } catch (e2) {
        print("Error playing system sound: $e2");
        await SystemSound.play(SystemSoundType.alert);
      }
    }
  }

  /// Stop alert sound
  Future<void> _stopAlertSound() async {
    try {
      await _audioPlayer.stop();
      _isSoundPlaying = false;
    } catch (e) {
      print("Error stopping sound: $e");
    }
  }

  /// Start vibration continuously
  Future<void> _startVibration() async {
    if (_isVibrating) return;

    _isVibrating = true;
    bool? canVibrate = await Vibration.hasVibrator();
    if (canVibrate == true) {
      Vibration.vibrate(
        pattern: [0, 1000, 500, 1000],
        intensities: [128, 255, 128, 255],
        repeat: -1,
      );
    }
  }

  /// Stop vibration
  Future<void> _stopVibration() async {
    await Vibration.cancel();
    _isVibrating = false;
  }

  /// Show alert with sound and vibration
  Future<void> _showAlert(bool success) async {
    _playAlertSound();
    _startVibration();

    await Future.delayed(const Duration(milliseconds: 200));

    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black.withOpacity(0.8),
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        elevation: 0,
        backgroundColor: Colors.transparent,
        child: Stack(
          children: [
            // Main Content
            Container(
              padding: const EdgeInsets.all(30),
              margin: const EdgeInsets.only(top: 30),
              decoration: BoxDecoration(
                gradient: success
                    ? LinearGradient(
                        colors: [
                          Colors.green.shade50,
                          Colors.lightGreen.shade50,
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      )
                    : LinearGradient(
                        colors: [Colors.red.shade50, Colors.orange.shade50],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                  color: success ? Colors.green.shade200 : Colors.red.shade200,
                  width: 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: (success ? Colors.green : Colors.red).withOpacity(0.3),
                    blurRadius: 25,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 20),
                  // Animated pulsing icon
                  TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0.9, end: 1.1),
                    duration: const Duration(milliseconds: 500),
                    builder: (context, value, child) {
                      return Transform.scale(
                        scale: value,
                        child: Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: success
                                ? Colors.green.shade100
                                : Colors.red.shade100,
                            border: Border.all(
                              color: success ? Colors.green : Colors.red,
                              width: 3,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: (success ? Colors.green : Colors.red)
                                    .withOpacity(0.3),
                                blurRadius: 15,
                                spreadRadius: 3,
                              ),
                            ],
                          ),
                          child: Icon(
                            success
                                ? Icons.check_circle
                                : Icons.warning_rounded,
                            color: success ? Colors.green : Colors.red,
                            size: 60,
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 25),
                  // Title
                  Text(
                    success ? "FALL DETECTED" : "DETECTION FAILED",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      color: success
                          ? Colors.green.shade800
                          : Colors.red.shade800,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(height: 15),
                  // Message with contact info
                  Column(
                    children: [
                      Text(
                        success
                            ? "Emergency alert has been triggered!"
                            : "System unable to detect.",
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.black87,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 10),
                      if (success && _emergencyContacts.isNotEmpty) ...[
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.blue.shade50,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.blue.shade100),
                          ),
                          child: Column(
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.sms, color: Colors.blue, size: 16),
                                  const SizedBox(width: 6),
                                  Text(
                                    "Notified ${_emergencyContacts.length} contacts",
                                    style: TextStyle(
                                      color: Colors.blue.shade800,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                "${_emergencyContacts.length} emergency contact(s) via SMS",
                                style: TextStyle(
                                  color: Colors.blue.shade600,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ] else if (success && _emergencyContacts.isEmpty) ...[
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.orange.shade50,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.orange.shade100),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.warning, color: Colors.orange, size: 16),
                              const SizedBox(width: 6),
                              Text(
                                "No emergency contacts configured",
                                style: TextStyle(
                                  color: Colors.orange.shade800,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 25),
                  // Time Stamp
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: success
                          ? Colors.green.shade100
                          : Colors.red.shade100,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.access_time,
                          size: 18,
                          color: success ? Colors.green : Colors.red,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          DateTime.now().toString().substring(11, 16),
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: success
                                ? Colors.green.shade800
                                : Colors.red.shade800,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 25),
                  // Action Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        _stopAlertSound();
                        _stopVibration();
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: success ? Colors.green : Colors.red,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        elevation: 5,
                        shadowColor: (success ? Colors.green : Colors.red)
                            .withOpacity(0.5),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(success ? Icons.check : Icons.close, size: 22),
                          const SizedBox(width: 10),
                          const Text(
                            "ACKNOWLEDGE",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Top Indicator
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: success ? Colors.green : Colors.red,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: (success ? Colors.green : Colors.red)
                            .withOpacity(0.5),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.notifications_active,
                        color: Colors.white,
                        size: 16,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        success ? "EMERGENCY ALERT" : "SYSTEM ERROR",
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                          letterSpacing: 2,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    Vibration.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    /// ✅ OPTIONS MUST BE INSIDE build()
    final List<_HomeOption> options = [
      const _HomeOption(
        icon: Icons.person_search,
        label: "Request Caretaker",
        screen: CaretakerManagementScreen(),
        color: Colors.purple,
      ),
      const _HomeOption(
        icon: Icons.contact_phone,
        label: "Emergency Contacts",
        screen: EmergencyScreenUser(),
        color: Colors.teal,
      ),
      const _HomeOption(
        icon: Icons.person,
        label: "Manage Patients",
        screen: PatientManagementScreen(),
        color: Colors.orange,
      ),
      const _HomeOption(
        icon: Icons.report_problem,
        label: "Send Complaint",
        screen: ComplaintManagementScreen(),
        color: Colors.redAccent,
      ),
      const _HomeOption(
        icon: Icons.feedback,
        label: "App Feedback",
        screen: RatingReviewScreen(),
        color: Colors.blueAccent,
      ),
      const _HomeOption(
        icon: Icons.star,
        label: "Caretaker Booking History",
        screen: CaretakerBookingHistoryScreen(),
        color: Colors.amber,
      ),
      const _HomeOption(
        icon: Icons.star,
        label: "Patient Data",
        screen: PatientListScreen(),
        color: Colors.amber,
      ),
      const _HomeOption(
        icon: Icons.person,
        label: "Profile",
        screen: UserProfileScreen(),
        color: Colors.green,
      ),

      /// 🔹 CAPTURE → API CALL + POPUP
      _HomeOption(
        icon: Icons.video_camera_back,
        label: "Detection",
        color: const Color.fromARGB(255, 172, 56, 56),
        onTap: () async {
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (_) => const Center(
              child: CircularProgressIndicator(color: Colors.white),
            ),
          );

          bool success = await detct();

          Navigator.pop(context);

          await _showAlert(success);
        },
      ),

      const _HomeOption(
        icon: Icons.camera,
        label: "Capture",
        screen: CameraApiPage(),
        color: Colors.green,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("User Home"),
        backgroundColor: Colors.black,
        centerTitle: true,
      ),
      body: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF000000), Color(0xFF434343)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: GridView.builder(
          itemCount: options.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemBuilder: (context, index) {
            return _buildOptionCard(context, options[index]);
          },
        ),
      ),
    );
  }

  Widget _buildOptionCard(BuildContext context, _HomeOption option) {
    return GestureDetector(
      onTap: () {
        if (option.onTap != null) {
          option.onTap!();
        } else if (option.screen != null) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => option.screen!),
          );
        }
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: option.color,
          boxShadow: [
            BoxShadow(
              color: option.color.withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(option.icon, size: 32, color: Colors.white),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                option.label,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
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
  final Widget? screen;
  final Color color;
  final VoidCallback? onTap;

  const _HomeOption({
    required this.icon,
    required this.label,
    this.screen,
    required this.color,
    this.onTap,
  });
}