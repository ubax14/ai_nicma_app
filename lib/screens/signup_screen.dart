import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../services/auth_service.dart';
import '../../services/class_service.dart'; // Soo dar koodkan
import '../../models/class_model.dart'; // Soo dar koodkan

class SignUpScreen extends StatefulWidget {
  final String role; 
  const SignUpScreen({super.key, required this.role});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _fullName = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirmPassword = TextEditingController();
  final _extraField1 = TextEditingController(); // ID Number
  final _extraField2 = TextEditingController(); // Subject / School Name
  final _phone = TextEditingController(); // Admin Phone

  String? _selectedClassId; // Halkan ayaa lagu kaydinayaa Class-ka la doorto
  bool _isLoading = false;
  late Future<List<ClassModel>> _futureClasses;

  @override
  void initState() {
    super.initState();
    // Haddii uu qofku yahay Student, soo dhowee liiska fasallada
    if (widget.role == "Student") {
      _futureClasses = ClassService().getAllClasses(subject: ''); 
    }
  }

  void _handleSignUp() async {
    if (_password.text != _confirmPassword.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Passwords-ku isma laha!"), backgroundColor: Colors.red),
      );
      return;
    }

    // Haddii uu yahay arday, waa inuu Class doortaa khasab
    if (widget.role == "Student" && _selectedClassId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Fadlan dooro fasalkaaga!"), backgroundColor: Colors.orange),
      );
      return;
    }

    setState(() => _isLoading = true);

    Map<String, dynamic> data = {
      "fullName": _fullName.text.trim(),
      "email": _email.text.trim(),
      "password": _password.text.trim(),
      "role": widget.role,
      "idNumber": _extraField1.text.trim(),
    };

    // Ku dar classId haddii uu yahay arday
    if (widget.role == "Student") {
      data["classId"] = _selectedClassId;
    } else if (widget.role == "Teacher") {
      data["subject"] = _extraField2.text.trim();
    } else if (widget.role == "Admin") {
      data["schoolName"] = _extraField2.text.trim();
      data["phoneNumber"] = _phone.text.trim();
    }

    try {
      final result = await AuthService().register(data);
      if (result['success']) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(result['message']), backgroundColor: Colors.green),
        );
        Navigator.pop(context); 
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(result['message']), backgroundColor: Colors.red),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Cilad dhacday: $e"), backgroundColor: Colors.red),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent, 
        elevation: 0, 
        iconTheme: const IconThemeData(color: Colors.blue)
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          children: [
            Image.asset('assets/images/logo.png', width: 180, 
              errorBuilder: (context, error, stackTrace) => const Icon(Icons.school, size: 100, color: Colors.blue)),
            const SizedBox(height: 20),
            Text(
              "${widget.role} Sign Up", 
              style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold, color: const Color(0xFF1A237E))
            ),
            const SizedBox(height: 30),

            _buildField(_fullName, "Full Name", Icons.person_outline),
            _buildField(_email, "Email Address", Icons.email_outlined),
            
            // --- DROPDOWN FOR STUDENTS ---
            if (widget.role == "Student") _buildClassDropdown(),
            
            if (widget.role == "Admin") _buildField(_phone, "Phone Number", Icons.phone_android),
            if (widget.role == "Admin") _buildField(_extraField2, "School Name", Icons.school_outlined),
            
            _buildField(_extraField1, "${widget.role} ID", Icons.badge_outlined),
            
            if (widget.role == "Teacher") _buildField(_extraField2, "Subject", Icons.book_outlined),
            
            _buildField(_password, "Password", Icons.lock_outline, isPass: true),
            _buildField(_confirmPassword, "Confirm Password", Icons.lock_outline, isPass: true),

            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity, height: 55,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _handleSignUp,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0000FF), 
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))
                ),
                child: _isLoading 
                  ? const CircularProgressIndicator(color: Colors.white) 
                  : Text("Sign Up", style: GoogleFonts.poppins(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // Dropdown UI widget
  Widget _buildClassDropdown() {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.blue.withOpacity(0.3))),
      child: FutureBuilder<List<ClassModel>>(
        future: _futureClasses,
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const LinearProgressIndicator();
          return DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: _selectedClassId,
              hint: const Text("Select Your Class"),
              isExpanded: true,
              items: snapshot.data!.map((cls) {
                return DropdownMenuItem(
                  value: cls.id,
                  child: Text(cls.className),
                );
              }).toList(),
              onChanged: (val) => setState(() => _selectedClassId = val),
            ),
          );
        },
      ),
    );
  }

  Widget _buildField(TextEditingController controller, String hint, IconData icon, {bool isPass = false}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Colors.white, 
        borderRadius: BorderRadius.circular(10), 
        border: Border.all(color: Colors.blue.withOpacity(0.3))
      ),
      child: TextField(
        controller: controller,
        obscureText: isPass,
        decoration: InputDecoration(
          hintText: hint, 
          prefixIcon: Icon(icon, color: Colors.grey), 
          border: InputBorder.none, 
          contentPadding: const EdgeInsets.all(15)
        ),
      ),
    );
  }
}