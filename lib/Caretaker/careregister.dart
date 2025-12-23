import 'package:flutter/material.dart';
import 'package:saathiai/Api/caretakerRegisterapi.dart';
import 'package:saathiai/Api/userRegisterapi.dart';

class CaretakerRegisterScreen extends StatefulWidget {
  const CaretakerRegisterScreen({super.key});

  @override
  State<CaretakerRegisterScreen> createState() =>
      _CaretakerRegisterScreenState();
}

class _CaretakerRegisterScreenState extends State<CaretakerRegisterScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _statusController = TextEditingController();
  final TextEditingController _experienceController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  String _selectedGender = "Male";
  final ApiServices _apiService = ApiServices();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF000000), Color(0xFF434343)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const Icon(
                  Icons.health_and_safety,
                  color: Colors.white,
                  size: 80,
                ),
                const SizedBox(height: 20),
                const Text(
                  "Caretaker Registration",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 30),

                Card(
                  elevation: 8,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        _buildField(
                          _usernameController,
                          "Username",
                          Icons.person,
                        ),
                        const SizedBox(height: 15),

                        _buildField(
                          _nameController,
                          "Full Name",
                          Icons.person_outline,
                        ),
                        const SizedBox(height: 15),

                        _buildField(
                          _ageController,
                          "Age",
                          Icons.cake,
                          keyboard: TextInputType.number,
                        ),
                        const SizedBox(height: 15),

                        _buildField(
                          _phoneController,
                          "Phone Number",
                          Icons.phone,
                          keyboard: TextInputType.phone,
                        ),
                        const SizedBox(height: 15),

                        _buildField(
                          _emailController,
                          "Email",
                          Icons.email,
                          keyboard: TextInputType.emailAddress,
                        ),
                        const SizedBox(height: 15),

                        _buildField(_addressController, "Address", Icons.home),
                        const SizedBox(height: 15),

                        /// ✅ Gender Choice Chips
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "Gender",
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 6),
                              Row(
                                children: ["Male", "Female"].map((gender) {
                                  bool selected = _selectedGender == gender;
                                  return Padding(
                                    padding: const EdgeInsets.only(right: 12),
                                    child: ChoiceChip(
                                      label: Text(
                                        gender,
                                        style: TextStyle(
                                          color: selected
                                              ? Colors.white
                                              : Colors.black,
                                        ),
                                      ),
                                      selected: selected,
                                      selectedColor: Colors.black,
                                      backgroundColor: Colors.grey[300],
                                      onSelected: (_) {
                                        setState(() {
                                          _selectedGender = gender;
                                        });
                                      },
                                    ),
                                  );
                                }).toList(),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 15),

                        _buildField(_statusController, "Status", Icons.info),
                        const SizedBox(height: 15),

                        _buildField(
                          _experienceController,
                          "Experience (Years)",
                          Icons.work,
                          keyboard: TextInputType.number,
                        ),
                        const SizedBox(height: 15),

                        _buildField(
                          _passwordController,
                          "Password",
                          Icons.lock,
                          obscure: true,
                        ),
                        const SizedBox(height: 15),

                        _buildField(
                          _confirmPasswordController,
                          "Confirm Password",
                          Icons.lock_outline,
                          obscure: true,
                        ),
                        const SizedBox(height: 25),

                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              _apiService.registerCare(
                                username: _usernameController.text,
                                fullName: _nameController.text,
                                age: int.parse(_ageController.text),
                                phoneNumber: int.parse(_phoneController.text),
                                email: _emailController.text,
                                address: _addressController.text,
                                gender: _selectedGender,
                                status: _statusController.text,
                                experienceYears: 
                                  _experienceController.text,
                                
                                password: _passwordController.text,
                                confirmPassword:
                                    _confirmPasswordController.text,
                                context: context,
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.black,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              "Register",
                              style: TextStyle(fontSize: 16),
                            ),
                          ),
                        ),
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

  /// 🔹 Reusable TextField Widget
  Widget _buildField(
    TextEditingController controller,
    String hint,
    IconData icon, {
    bool obscure = false,
    TextInputType keyboard = TextInputType.text,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscure,
      keyboardType: keyboard,
      decoration: InputDecoration(
        prefixIcon: Icon(icon),
        hintText: hint,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
