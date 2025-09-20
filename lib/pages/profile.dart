import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../widgets/custom_button.dart'; // زر مخصص

class ProfilePage extends StatefulWidget {
  final int userId;

  const ProfilePage({super.key, required this.userId});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _dobController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  bool _isLoading = true;
  bool _obscurePassword = true;

  @override
  void initState() {
    super.initState();
    fetchUserProfile();
  }

  Future<void> fetchUserProfile() async {
    final url = Uri.parse("http://localhost:84/daliaapp/get_profile.php?id=${widget.userId}");
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        if (jsonData['success'] == true) {
          final user = jsonData['data'];
          setState(() {
            _usernameController.text = user['username'];
            _dobController.text = user['dob'];
            _locationController.text = user['location'];
            _passwordController.text = user['password'];
            _phoneController.text = user['phone'];
            _emailController.text = user['email'];
            _isLoading = false;
          });
        }
      } else {
        throw Exception("Failed to load profile");
      }
    } catch (e) {
      print("Error: $e");
    }
  }

  Future<void> updateProfile() async {
    final url = Uri.parse("http://localhost:84/daliaapp/update_profile.php");
    try {
      final response = await http.post(url, body: {
        "id": widget.userId.toString(),
        "username": _usernameController.text,
        "dob": _dobController.text,
        "location": _locationController.text,
        "password": _passwordController.text,
        "phone": _phoneController.text,
        "email": _emailController.text,
      });

      final jsonData = json.decode(response.body);
      if (jsonData['success'] == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("✅ Profile updated successfully")),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(jsonData['message'] ?? 'Update failed')),
        );
      }
    } catch (e) {
      print("Error: $e");
    }
  }

  Widget _buildCardTextField({
    required String label,
    required TextEditingController controller,
    IconData? icon,
    bool isPassword = false,
  }) {
    return Card(
      elevation: 4,
      color: const Color(0xFFFFF8E1), // كريمي فاتح
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      margin: const EdgeInsets.symmetric(vertical: 10),
      shadowColor: Colors.orange.shade100,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        child: TextField(
          controller: controller,
          obscureText: isPassword ? _obscurePassword : false,
          cursorColor: Colors.deepOrange,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          decoration: InputDecoration(
            labelText: label,
            labelStyle: TextStyle(color: Colors.deepOrange.shade300, fontWeight: FontWeight.w600),
            border: InputBorder.none,
            icon: icon != null ? Icon(icon, color: Colors.deepOrange) : null,
            suffixIcon: isPassword
                ? IconButton(
                    icon: Icon(
                      _obscurePassword ? Icons.visibility_off : Icons.visibility,
                      color: Colors.orange,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscurePassword = !_obscurePassword;
                      });
                    },
                  )
                : null,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFDF7), // خلفية كريمية
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.deepOrange),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: Colors.deepOrange))
          : SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const LinearGradient(
                        colors: [Color(0xFFFF7043), Color(0xFFFFA726)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.orange.withOpacity(0.3),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        )
                      ],
                    ),
                    child: const CircleAvatar(
                      radius: 65,
                      backgroundColor: Colors.white,
                      child: Icon(Icons.person, size: 80, color: Colors.deepOrange),
                    ),
                  ),
                  const SizedBox(height: 20),
                  _buildCardTextField(
                    label: "Username",
                    controller: _usernameController,
                    icon: Icons.person,
                  ),
                  _buildCardTextField(
                    label: "Date of Birth",
                    controller: _dobController,
                    icon: Icons.cake,
                  ),
                  _buildCardTextField(
                    label: "Location",
                    controller: _locationController,
                    icon: Icons.location_on,
                  ),
                  _buildCardTextField(
                    label: "Password",
                    controller: _passwordController,
                    icon: Icons.lock,
                    isPassword: true,
                  ),
                  _buildCardTextField(
                    label: "Phone",
                    controller: _phoneController,
                    icon: Icons.phone,
                  ),
                  _buildCardTextField(
                    label: "Email",
                    controller: _emailController,
                    icon: Icons.email,
                  ),
                  const SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    child: CustomButton(
                      text: "Save Changes",
                      onPressed: updateProfile,
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
