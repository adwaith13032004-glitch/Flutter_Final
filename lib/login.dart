// import 'package:flutter/material.dart';
// import 'package:saathiai/Api/loginApi.dart';
// import 'package:saathiai/register.dart';

// class UserLoginScreen extends StatefulWidget {
//   const UserLoginScreen({super.key});

//   @override
//   State<UserLoginScreen> createState() => _UserLoginScreenState();
// }

// class _UserLoginScreenState extends State<UserLoginScreen> {
//   final TextEditingController _usernameController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();

//   bool _obscurePassword = true;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         width: double.infinity,
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             colors: [Color(0xFF0D0D0D), Color(0xFF434343)],
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//           ),
//         ),
//         child: Center(
//           child: SingleChildScrollView(
//             padding: const EdgeInsets.symmetric(horizontal: 24),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 // Logo / Icon
//                 Container(
//                   padding: const EdgeInsets.all(16),
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     gradient: const LinearGradient(
//                       colors: [Colors.blueAccent, Colors.purpleAccent],
//                     ),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withOpacity(0.4),
//                         blurRadius: 10,
//                         offset: const Offset(0, 5),
//                       ),
//                     ],
//                   ),
//                   child: const Icon(
//                     Icons.health_and_safety,
//                     color: Colors.white,
//                     size: 60,
//                   ),
//                 ),
//                 const SizedBox(height: 20),
//                 const Text(
//                   "Welcome",
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 28,
//                     fontWeight: FontWeight.bold,
//                     letterSpacing: 0.5,
//                     shadows: [
//                       Shadow(
//                         blurRadius: 4,
//                         color: Colors.black45,
//                         offset: Offset(2, 2),
//                       )
//                     ],
//                   ),
//                 ),
//                 const SizedBox(height: 10),
//                 const Text(
//                   "Login to continue",
//                   style: TextStyle(color: Colors.white70, fontSize: 16),
//                 ),
//                 const SizedBox(height: 30),

//                 // Card with login form
//                 Container(
//                   padding: const EdgeInsets.all(24),
//                   decoration: BoxDecoration(
//                     color: Colors.grey[900]?.withOpacity(0.85),
//                     borderRadius: BorderRadius.circular(24),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withOpacity(0.5),
//                         blurRadius: 12,
//                         offset: const Offset(0, 6),
//                       ),
//                     ],
//                   ),
//                   child: Column(
//                     children: [
//                       // Username
//                       TextFormField(
//                         controller: _usernameController,
//                         style: const TextStyle(color: Colors.white),
//                         decoration: _inputDecoration("Username", Icons.person),
//                       ),
//                       const SizedBox(height: 20),

//                       // Password
//                       TextFormField(
//                         controller: _passwordController,
//                         obscureText: _obscurePassword,
//                         style: const TextStyle(color: Colors.white),
//                         decoration: InputDecoration(
//                           hintText: "Password",
//                           hintStyle: const TextStyle(color: Colors.white54),
//                           prefixIcon: const Icon(Icons.lock, color: Colors.white70),
//                           suffixIcon: IconButton(
//                             icon: Icon(
//                               _obscurePassword ? Icons.visibility_off : Icons.visibility,
//                               color: Colors.white70,
//                             ),
//                             onPressed: () {
//                               setState(() {
//                                 _obscurePassword = !_obscurePassword;
//                               });
//                             },
//                           ),
//                           filled: true,
//                           fillColor: Colors.grey[850],
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(12),
//                             borderSide: BorderSide.none,
//                           ),
//                         ),
//                       ),
//                       const SizedBox(height: 25),

//                       // Simple Login Button
//                       SizedBox(
//                         width: double.infinity,
//                         child: ElevatedButton(
//                           onPressed: () {
//                             login(
//                               username: _usernameController.text,
//                               password: _passwordController.text,
//                               context: context,
//                             );
//                           },
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: Colors.blueAccent,
//                             padding: const EdgeInsets.symmetric(vertical: 16),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(12),
//                             ),
//                           ),
//                           child: const Text(
//                             "Login",
//                             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                           ),
//                         ),
//                       ),
//                       const SizedBox(height: 15),

//                       // Register Link
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           const Text(
//                             "Don't have an account?",
//                             style: TextStyle(color: Colors.white70),
//                           ),
//                           TextButton(
//                             onPressed: () {
//                               Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                   builder: (context) => const UserRegisterScreen(),
//                                 ),
//                               );
//                             },
//                             child: const Text(
//                               "Register",
//                               style: TextStyle(color: Colors.blueAccent),
//                             ),
//                           ),
//                         ],
//                       ),

//                       // Forgot Password
//                       TextButton(
//                         onPressed: () {
//                           // TODO: Add forgot password logic
//                         },
//                         child: const Text(
//                           "Forgot Password?",
//                           style: TextStyle(color: Colors.white70),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   InputDecoration _inputDecoration(String hint, IconData icon) {
//     return InputDecoration(
//       hintText: hint,
//       hintStyle: const TextStyle(color: Colors.white54),
//       prefixIcon: Icon(icon, color: Colors.white70),
//       filled: true,
//       fillColor: Colors.grey[850],
//       border: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(12),
//         borderSide: BorderSide.none,
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:saathiai/Api/loginApi.dart';
// import 'package:saathiai/register.dart';

// class UserLoginScreen extends StatefulWidget {
//   const UserLoginScreen({super.key});

//   @override
//   State<UserLoginScreen> createState() => _UserLoginScreenState();
// }

// class _UserLoginScreenState extends State<UserLoginScreen> {
//   final TextEditingController _usernameController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();

//   bool _obscurePassword = true;
//   bool _isLoading = false; // Loading flag

//   Future<void> _handleLogin() async {
//     setState(() {
//       _isLoading = true; // Start loading
//     });

//     await login(
//       username: _usernameController.text,
//       password: _passwordController.text,
//       context: context,
//     );

//     setState(() {
//       _isLoading = false; // Stop loading
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         width: double.infinity,
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             colors: [Color(0xFF0D0D0D), Color(0xFF434343)],
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//           ),
//         ),
//         child: Center(
//           child: SingleChildScrollView(
//             padding: const EdgeInsets.symmetric(horizontal: 24),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 // Logo / Icon
//                 Container(
//                   padding: const EdgeInsets.all(16),
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     gradient: const LinearGradient(
//                       colors: [Colors.blueAccent, Colors.purpleAccent],
//                     ),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withOpacity(0.4),
//                         blurRadius: 10,
//                         offset: const Offset(0, 5),
//                       ),
//                     ],
//                   ),
//                   child: const Icon(
//                     Icons.health_and_safety,
//                     color: Colors.white,
//                     size: 60,
//                   ),
//                 ),
//                 const SizedBox(height: 20),
//                 const Text(
//                   "Welcome",
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 28,
//                     fontWeight: FontWeight.bold,
//                     letterSpacing: 0.5,
//                     shadows: [
//                       Shadow(
//                         blurRadius: 4,
//                         color: Colors.black45,
//                         offset: Offset(2, 2),
//                       )
//                     ],
//                   ),
//                 ),
//                 const SizedBox(height: 10),
//                 const Text(
//                   "Login to continue",
//                   style: TextStyle(color: Colors.white70, fontSize: 16),
//                 ),
//                 const SizedBox(height: 30),

//                 // Card with login form
//                 Container(
//                   padding: const EdgeInsets.all(24),
//                   decoration: BoxDecoration(
//                     color: Colors.grey[900]?.withOpacity(0.85),
//                     borderRadius: BorderRadius.circular(24),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withOpacity(0.5),
//                         blurRadius: 12,
//                         offset: const Offset(0, 6),
//                       ),
//                     ],
//                   ),
//                   child: Column(
//                     children: [
//                       // Username
//                       TextFormField(
//                         controller: _usernameController,
//                         style: const TextStyle(color: Colors.white),
//                         decoration: _inputDecoration("Username", Icons.person),
//                       ),
//                       const SizedBox(height: 20),

//                       // Password
//                       TextFormField(
//                         controller: _passwordController,
//                         obscureText: _obscurePassword,
//                         style: const TextStyle(color: Colors.white),
//                         decoration: InputDecoration(
//                           hintText: "Password",
//                           hintStyle: const TextStyle(color: Colors.white54),
//                           prefixIcon: const Icon(Icons.lock, color: Colors.white70),
//                           suffixIcon: IconButton(
//                             icon: Icon(
//                               _obscurePassword ? Icons.visibility_off : Icons.visibility,
//                               color: Colors.white70,
//                             ),
//                             onPressed: () {
//                               setState(() {
//                                 _obscurePassword = !_obscurePassword;
//                               });
//                             },
//                           ),
//                           filled: true,
//                           fillColor: Colors.grey[850],
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(12),
//                             borderSide: BorderSide.none,
//                           ),
//                         ),
//                       ),
//                       const SizedBox(height: 25),

//                       // Login Button with Loading
//                       SizedBox(
//                         width: double.infinity,
//                         child: ElevatedButton(
//                           onPressed: _isLoading ? null : _handleLogin,
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: Colors.blueAccent,
//                             padding: const EdgeInsets.symmetric(vertical: 16),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(12),
//                             ),
//                           ),
//                           child: _isLoading
//                               ? const SizedBox(
//                                   height: 20,
//                                   width: 20,
//                                   child: CircularProgressIndicator(
//                                     color: Colors.white,
//                                     strokeWidth: 2.5,
//                                   ),
//                                 )
//                               : const Text(
//                                   "Login",
//                                   style: TextStyle(
//                                       fontSize: 18, fontWeight: FontWeight.bold),
//                                 ),
//                         ),
//                       ),
//                       const SizedBox(height: 15),

//                       // Register Link
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           const Text(
//                             "Don't have an account?",
//                             style: TextStyle(color: Colors.white70),
//                           ),
//                           TextButton(
//                             onPressed: () {
//                               Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                   builder: (context) => const UserRegisterScreen(),
//                                 ),
//                               );
//                             },
//                             child: const Text(
//                               "Register",
//                               style: TextStyle(color: Colors.blueAccent),
//                             ),
//                           ),
//                         ],
//                       ),

//                       // Forgot Password
//                       TextButton(
//                         onPressed: () {
//                           // TODO: Add forgot password logic
//                         },
//                         child: const Text(
//                           "Forgot Password?",
//                           style: TextStyle(color: Colors.white70),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   InputDecoration _inputDecoration(String hint, IconData icon) {
//     return InputDecoration(
//       hintText: hint,
//       hintStyle: const TextStyle(color: Colors.white54),
//       prefixIcon: Icon(icon, color: Colors.white70),
//       filled: true,
//       fillColor: Colors.grey[850],
//       border: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(12),
//         borderSide: BorderSide.none,
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:saathiai/Api/loginApi.dart';
import 'package:saathiai/Caretaker/careregister.dart';
import 'package:saathiai/emailTypo.dart';
import 'package:saathiai/forgot.dart';
import 'package:saathiai/register.dart';

class UserLoginScreen extends StatefulWidget {
  const UserLoginScreen({super.key});

  @override
  State<UserLoginScreen> createState() => _UserLoginScreenState();
}

class _UserLoginScreenState extends State<UserLoginScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _obscurePassword = true;
  bool _isLoading = false;

  String _selectedRole = 'user'; // user | caretaker

  Future<void> _handleLogin() async {
    setState(() => _isLoading = true);

    await login(
      username: _usernameController.text,
      password: _passwordController.text,
      context: context,
    );

    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0D0D0D), Color(0xFF434343)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logo
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      colors: [Colors.blueAccent, Colors.purpleAccent],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.4),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.health_and_safety,
                    color: Colors.white,
                    size: 60,
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  "Welcome",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  "Login to continue",
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),

                const SizedBox(height: 15),

                // 🔹 Role Selector
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.grey[900]?.withOpacity(0.8),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _roleButton("User", Icons.person, 'USER'),
                      _roleButton("Caretaker", Icons.volunteer_activism, 'CARETAKER'),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                // 🔹 Login Card
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.grey[900]?.withOpacity(0.85),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _usernameController,
                        style: const TextStyle(color: Colors.white),
                        decoration:
                            _inputDecoration("Username", Icons.person),
                      ),

                      const SizedBox(height: 20),

                      TextFormField(
                        controller: _passwordController,
                        obscureText: _obscurePassword,
                        style: const TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          hintText: "Password",
                          hintStyle:
                              const TextStyle(color: Colors.white54),
                          prefixIcon:
                              const Icon(Icons.lock, color: Colors.white70),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscurePassword
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                              color: Colors.white70,
                            ),
                            onPressed: () => setState(() {
                              _obscurePassword = !_obscurePassword;
                            }),
                          ),
                          filled: true,
                          fillColor: Colors.grey[850],
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),

                      const SizedBox(height: 25),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed:
                              _isLoading ? null : _handleLogin,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blueAccent,
                            padding:
                                const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: _isLoading
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2.5,
                                  ),
                                )
                              : const Text(
                                  "Login",
                                  style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold),
                                ),
                        ),
                      ),

                      const SizedBox(height: 15),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            "Don't have an account?",
                            style: TextStyle(color: Colors.white70),
                          ),
                          TextButton(
                            onPressed: () {
                              if (_selectedRole == 'USER') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        const UserRegisterScreen(),
                                  ),
                                );
                              } else {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        const CaretakerRegisterScreen(),
                                  ),
                                );
                              }
                            },
                            child: const Text(
                              "Register",
                              style:
                                  TextStyle(color: Colors.blueAccent),
                            ),
                          ),
                        ],
                      ),

                     TextButton(
  onPressed: (){Navigator.push(
  context,
  MaterialPageRoute(
    builder: (_) => ForgotPasswordEmailScreen(),
  ),
);},
  child: const Text(
    "Forgot Password?",
    style: TextStyle(color: Colors.white70),
  ),
),

                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // 🔹 Role Button Widget
  Widget _roleButton(String title, IconData icon, String role) {
    final bool isSelected = _selectedRole == role;

    return GestureDetector(
      onTap: () => setState(() => _selectedRole = role),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color:
              isSelected ? Colors.blueAccent : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.white, size: 18),
            const SizedBox(width: 6),
            Text(title,
                style: const TextStyle(color: Colors.white)),
          ],
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint, IconData icon) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Colors.white54),
      prefixIcon: Icon(icon, color: Colors.white70),
      filled: true,
      fillColor: Colors.grey[850],
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
    );
  }

 
 
// void _showForgotPasswordDialog() {
//   final TextEditingController emailController = TextEditingController();

//   showDialog(
//     context: context,
//     builder: (context) {
//       return AlertDialog(
//         backgroundColor: Colors.grey[900],
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(16),
//         ),
//         title: const Text(
//           'Forgot Password',
//           style: TextStyle(color: Colors.white),
//         ),
//         content: TextField(
//           controller: emailController,
//           keyboardType: TextInputType.emailAddress,
//           style: const TextStyle(color: Colors.white),
//           decoration: InputDecoration(
//             hintText: 'Enter registered email',
//             hintStyle: const TextStyle(color: Colors.white54),
//             filled: true,
//             fillColor: Colors.grey[850],
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(12),
//               borderSide: BorderSide.none,
//             ),
//           ),
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text(
//               'Cancel',
//               style: TextStyle(color: Colors.white70),
//             ),
//           ),
//           ElevatedButton(
//             onPressed: () {
//               final email = emailController.text.trim();

//               if (!email.contains('@') || !email.contains('.')) {
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   const SnackBar(
//                     content: Text("Enter a valid email address"),
//                   ),
//                 );
//                 return;
//               }

//               Navigator.pop(context);

//               sendOtpToEmail(
//                 email: email,
//                 context: context,
//               );

//               // 👉 Next step: Navigate to OTP verification screen
//             },
//             child: const Text('Send OTP'),
//           ),
//         ],
//       );
//     },
//   );
// }

// Sends an OTP to the given email and shows feedback.
// Replace the body with your API call if you have one.
Future<void> sendOtpToEmail({
  required String email,
  required BuildContext context,
}) async {
  try {
    // TODO: call your backend API to send OTP, e.g. await Api.sendOtp(email);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('OTP sent to email')),
    );
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Failed to send OTP: $e')),
    );
  }
}
}