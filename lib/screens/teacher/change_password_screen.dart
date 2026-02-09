import 'package:flutter/material.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  bool _obscureOld = true;
  bool _obscureNew = true;
  bool _obscureConfirm = true;

  final _oldPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Privacy & Security", 
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF6200EE),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header Decoration
            Container(
              height: 60,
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Change Password", 
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const Text("Ensure your account is using a long, random password to stay secure.",
                    style: TextStyle(color: Colors.grey, fontSize: 13)),
                  
                  const SizedBox(height: 30),

                  // 🔑 Old Password
                  _buildPasswordField(
                    "Current Password", 
                    _oldPasswordController, 
                    _obscureOld, 
                    () => setState(() => _obscureOld = !_obscureOld)
                  ),

                  const SizedBox(height: 20),

                  // 🆕 New Password
                  _buildPasswordField(
                    "New Password", 
                    _newPasswordController, 
                    _obscureNew, 
                    () => setState(() => _obscureNew = !_obscureNew)
                  ),

                  const SizedBox(height: 20),

                  // ✅ Confirm New Password
                  _buildPasswordField(
                    "Confirm New Password", 
                    _confirmPasswordController, 
                    _obscureConfirm, 
                    () => setState(() => _obscureConfirm = !_obscureConfirm)
                  ),

                  const SizedBox(height: 40),

                  // 🚀 Update Button
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: _handleChangePassword,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF6200EE),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      ),
                      child: const Text("Update Password", 
                        style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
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

  Widget _buildPasswordField(String label, TextEditingController controller, bool obscure, VoidCallback onToggle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          obscureText: obscure,
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.grey[100],
            prefixIcon: const Icon(Icons.lock_outline, color: Color(0xFF6200EE)),
            suffixIcon: IconButton(
              icon: Icon(obscure ? Icons.visibility_off : Icons.visibility, color: Colors.grey),
              onPressed: onToggle,
            ),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
          ),
        ),
      ],
    );
  }

  void _handleChangePassword() {
    if (_newPasswordController.text != _confirmPasswordController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Sirta cusub iyo xaqiijinteedu isma lahan!")),
      );
      return;
    }
    
    // Halkan API-gaaga ayaad ku xiri doontaa hadhow
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Sirta si guul leh ayaa loo beddelay!")),
    );
    Navigator.pop(context);
  }
}