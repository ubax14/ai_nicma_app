import 'package:ai_nicma_app/screens/admin/admin_dashboard.dart';
import 'package:ai_nicma_app/screens/signup_screen.dart';
import 'package:ai_nicma_app/screens/student/student_dashboard.dart';
import 'package:ai_nicma_app/screens/teacher/teacher_main_wrapper.dart';
import 'package:ai_nicma_app/services/auth_service.dart';
// Hubi magacan inuu sax yahay
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginScreen extends StatefulWidget {
  final String role; 
  const LoginScreen({super.key, required this.role});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isPasswordVisible = false;
  bool _isLoading = false;

  // --- FUNCTION-KA LOGIN-KA ---
  void _handleLogin() async {
    if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Fadlan buuxi meelaha banaan!"), backgroundColor: Colors.orange),
      );
      return;
    }

    setState(() => _isLoading = true);

    final result = await AuthService().login(
      _emailController.text.trim(), 
      _passwordController.text.trim(), 
      widget.role
    );

    setState(() => _isLoading = false);

    if (result['success']) {
      // 1. Muuji fariinta soo dhawaynta
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Soo dhawoow ${result['user']['fullName']}"),
          backgroundColor: Colors.green,
        ),
      );

      // 2. NAVIGATOR LOGIC (Halkaan ayaan ku darnay)
      String userRole = result['user']['role'];

      if (userRole == 'Admin') {
        Navigator.pushReplacement(
          context, 
          MaterialPageRoute(builder: (context) => AdminDashboard(userData: result['user']))
        );
      }
      
      if (userRole == 'Teacher') {
        Navigator.pushReplacement(
          context, 
          MaterialPageRoute(builder: (context) => TeacherMainWrapper(userData: result['user']),));
        
      } 
      if (userRole == 'Student') {
        Navigator.pushReplacement(
          context, 
          MaterialPageRoute(builder: (context) => StudentDashboard(userData: result['user']),));
        
      } 
      // Halkan ku dar Teacher iyo Student haddii bogaggooda aad diyaarisid
      /* else if (userRole == 'Teacher') {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => TeacherDashboard(userData: result['user'])));
      } 
      */

    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result['message']), backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Column(
              children: [
                const SizedBox(height: 10),
                Align(
                  alignment: Alignment.centerLeft,
                  child: IconButton(
                    icon: const Icon(Icons.reply, color: Color(0xFF0000FF), size: 30),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
                Image.asset('assets/images/logo.png', width: 220),
                const SizedBox(height: 50),

                Text(
                  "${widget.role} login",
                  style: GoogleFonts.poppins(fontSize: 28, fontWeight: FontWeight.bold, color: const Color(0xFF1A237E)),
                ),
                Text("Login to get started!", style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey)),
                const SizedBox(height: 40),

                _buildTextField(controller: _emailController, hint: "Email Address", icon: Icons.email_outlined),
                const SizedBox(height: 15),

                if (widget.role != "Admin")
                  _buildTextField(hint: "${widget.role} ID", icon: Icons.badge_outlined),
                if (widget.role != "Admin") const SizedBox(height: 15),

                _buildTextField(
                  controller: _passwordController,
                  hint: "Password",
                  icon: Icons.lock_outline,
                  isPassword: true,
                  showVisibilityIcon: true,
                ),

                const SizedBox(height: 40),
                
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _handleLogin,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0000FF),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: _isLoading 
                      ? const CircularProgressIndicator(color: Colors.white) 
                      : Text("Login", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                  ),
                ),

                const SizedBox(height: 20),
                TextButton(
                  onPressed: () {},
                  child: Text("Forgot Password?", style: GoogleFonts.poppins(color: const Color(0xFF0000FF), fontWeight: FontWeight.w600)),
                ),

                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Don't have an account? ", style: GoogleFonts.poppins(color: Colors.grey)),
                    GestureDetector(
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => SignUpScreen(role: widget.role))),
                      child: Text("Sign Up", style: GoogleFonts.poppins(color: const Color(0xFF0000FF), fontWeight: FontWeight.bold, decoration: TextDecoration.underline)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({TextEditingController? controller, required String hint, required IconData icon, bool isPassword = false, bool showVisibilityIcon = false}) {
    return Container(
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10), border: Border.all(color: const Color(0xFF0000FF).withOpacity(0.3))),
      child: TextField(
        controller: controller,
        obscureText: isPassword && !_isPasswordVisible,
        decoration: InputDecoration(
          hintText: hint,
          prefixIcon: Icon(icon, color: Colors.grey),
          suffixIcon: showVisibilityIcon
              ? IconButton(
                  icon: Icon(_isPasswordVisible ? Icons.visibility : Icons.visibility_off, color: Colors.grey),
                  onPressed: () => setState(() => _isPasswordVisible = !_isPasswordVisible),
                )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
        ),
      ),
    );
  }
}