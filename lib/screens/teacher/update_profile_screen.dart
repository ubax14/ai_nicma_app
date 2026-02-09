import 'package:flutter/material.dart';

class UpdateProfileScreen extends StatefulWidget {
  final Map<String, dynamic> userData;
  const UpdateProfileScreen({super.key, required this.userData});

  @override
  State<UpdateProfileScreen> createState() => _UpdateProfileScreenState();
}

class _UpdateProfileScreenState extends State<UpdateProfileScreen> {
  late TextEditingController _nameController;
  late TextEditingController _phoneController;
  late TextEditingController _emailController;

  @override
  void initState() {
    super.initState();
    // Ku shub xogta hadda jirta TextFields-ka
    _nameController = TextEditingController(text: widget.userData['fullName']);
    _phoneController = TextEditingController(text: widget.userData['phoneNumber'] ?? "");
    _emailController = TextEditingController(text: widget.userData['email']);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Update Profile", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF6200EE),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Qaybta sare ee guduudka/purple ah
            Container(
              height: 100,
              decoration: const BoxDecoration(
                color: Color(0xFF6200EE),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
            ),
            
            Padding(
              padding: const EdgeInsets.all(25.0),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  
                  // 👤 Name Field
                  _buildTextField("Full Name", Icons.person_outline, _nameController),
                  const SizedBox(height: 20),
                  
                  // 📧 Email Field (Badanaa waa Read-only ama waa la bedelaa)
                  _buildTextField("Email Address", Icons.email_outlined, _emailController),
                  const SizedBox(height: 20),
                  
                  // 📞 Phone Field
                  _buildTextField("Phone Number", Icons.phone_outlined, _phoneController),
                  const SizedBox(height: 40),

                  // 💾 Save Button
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: () {
                        // Halkan waxaad dhigi doontaa API Call-ka update-ka
                        _handleUpdate();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF6200EE),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      ),
                      child: const Text("Save Changes", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String label, IconData icon, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: const Color(0xFF6200EE)),
            filled: true,
            fillColor: Colors.grey[100],
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }

  void _handleUpdate() {
    // Tusaale ahaan:
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Profile-kaaga waa la cusubaysiiyay!")),
    );
    Navigator.pop(context); // Dib ugu noqo Profile-ka
  }
}