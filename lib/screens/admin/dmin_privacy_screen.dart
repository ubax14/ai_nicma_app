import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AdminPrivacyScreen extends StatefulWidget {
  const AdminPrivacyScreen({super.key});

  @override
  State<AdminPrivacyScreen> createState() => _AdminPrivacyScreenState();
}

class _AdminPrivacyScreenState extends State<AdminPrivacyScreen> {
  final _oldPassController = TextEditingController();
  final _newPassController = TextEditingController();
  final _confirmPassController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Privacy", style: GoogleFonts.poppins(color: Colors.black)),
        backgroundColor: Colors.white, elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios, color: Colors.black), onPressed: () => Navigator.pop(context)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          children: [
            _buildPasswordField("Old Password", _oldPassController),
            const SizedBox(height: 20),
            _buildPasswordField("New Password", _newPassController),
            const SizedBox(height: 20),
            _buildPasswordField("Confirm New Password", _confirmPassController),
            const Spacer(),
            SizedBox(
              width: double.infinity, height: 55,
              child: ElevatedButton(
                onPressed: () => print("Password Changing..."),
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF6200EE), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
                child: Text("Update Password", style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildPasswordField(String label, TextEditingController controller) {
    return TextField(
      controller: controller,
      obscureText: true,
      decoration: InputDecoration(
        labelText: label,
        filled: true, fillColor: Colors.grey[100],
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
      ),
    );
  }
}