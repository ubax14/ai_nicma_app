// import 'package:ai_nicma_app/models/class_model.dart';
// import 'package:flutter/material.dart';
// import '../../services/class_service.dart';

// class AddClassScreen extends StatefulWidget {
//     final ClassModel? existingClass; // 1. Ku dar line-kan
//   const AddClassScreen({super.key,this.existingClass});

//   @override
//   State<AddClassScreen> createState() => _AddClassScreenState();
// }

// class _AddClassScreenState extends State<AddClassScreen> {

//   final _nameController = TextEditingController();
//   final _studentCountController = TextEditingController();
//   final _subjectsController = TextEditingController();
//   bool isLoading = false;

//   @override
//   Widget build(BuildContext context) {

//     return Scaffold(
//       appBar: AppBar(title: const Text("Add New Class")),
//       body: Padding(
//         padding: const EdgeInsets.all(20.0),
//         child: Column(
//           children: [
//             TextField(controller: _nameController, decoration: const InputDecoration(labelText: "Class Name (e.g. Form One B)")),
//             TextField(controller: _studentCountController, decoration: const InputDecoration(labelText: "Student Count"), keyboardType: TextInputType.number),
//             TextField(controller: _subjectsController, decoration: const InputDecoration(labelText: "Subjects (separate with comma: Math, English)")),
//             const SizedBox(height: 30),
//             isLoading 
//               ? const CircularProgressIndicator() 
//               : ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: const Color(0xFF6200EE),
//                     minimumSize: const Size(double.infinity, 50),
//                   ),
//                   onPressed: () async {
//                     setState(() => isLoading = true);
//                     List<String> subjs = _subjectsController.text.split(',').map((e) => e.trim()).toList();
                    
//                     // Hubi in IP-ga uu yahay kanaga cusub
//                     bool success = await ClassService().addClass(
//                       _nameController.text, 
//                       int.parse(_studentCountController.text), 
//                       subjs
//                     );

//                     setState(() => isLoading = false);
//                     if (success) {
//                       Navigator.pop(context, true); // Dib ugu laabo oo u sheeg inuu ku guulaystay
//                     }
//                   },
//                   child: const Text("Create Class", style: TextStyle(color: Colors.white)),
//                 ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../models/class_model.dart';
import '../../services/class_service.dart';

class AddClassScreen extends StatefulWidget {
  final ClassModel? existingClass; 
  const AddClassScreen({super.key, this.existingClass});

  @override
  State<AddClassScreen> createState() => _AddClassScreenState();
}

class _AddClassScreenState extends State<AddClassScreen> {
  final _nameController = TextEditingController();
  final _studentCountController = TextEditingController();
  final _subjectsController = TextEditingController();
  bool isLoading = false;

  @override
 // lib/screens/admin/add_class_screen.dart

@override
void initState() {
  super.initState();
  // Line-kan ayaa mas'uul ka ah inuu xogta hore TextField-yada ku shubo
  if (widget.existingClass != null) {
    _nameController.text = widget.existingClass!.className;
    _studentCountController.text = widget.existingClass!.numberOfStudents.toString();
    _subjectsController.text = widget.existingClass!.subjects.join(', ');
    
    // Debug: Ku dar kan si aad u hubiso in xogtu soo gaartay Terminal-ka
    print("Xogta la soo diray: ${widget.existingClass!.className}");
  }
}

  @override
  Widget build(BuildContext context) {
    bool isEditMode = widget.existingClass != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditMode ? "Update Class" : "Add New Class"),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF6200EE),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView( // Si uusan keyboard-ka u daboolin field-yada
          child: Column(
            children: [
              TextField(
                controller: _nameController, 
                decoration: const InputDecoration(labelText: "Class Name (e.g. Form One B)")
              ),
              const SizedBox(height: 15),
              TextField(
                controller: _studentCountController, 
                decoration: const InputDecoration(labelText: "Student Count"), 
                keyboardType: TextInputType.number
              ),
              const SizedBox(height: 15),
              TextField(
                controller: _subjectsController, 
                maxLines: null, // Qoraalku hoos ayuu u dhacayaa hadduu bato
                decoration: const InputDecoration(
                  labelText: "Subjects (separate with comma: Math, English)",
                  hintText: "Math, Arabic, English..."
                )
              ),
              const SizedBox(height: 40),
              isLoading 
                ? const CircularProgressIndicator() 
                : ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isEditMode ? Colors.orange : const Color(0xFF6200EE),
                      minimumSize: const Size(double.infinity, 55),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    ),
                    onPressed: () async {
                      if (_nameController.text.isEmpty || _studentCountController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Fadlan buuxi meelaha banaan!"))
                        );
                        return;
                      }

                      setState(() => isLoading = true);
                      List<String> subjs = _subjectsController.text.split(',').map((e) => e.trim()).toList();
                      
                      bool success;
                      if (isEditMode) {
                        // Halkan waxaan ka wacaynaa Update-ka
                        success = await ClassService().updateClass(
                          widget.existingClass!.id,
                          _nameController.text, 
                          int.parse(_studentCountController.text), 
                          subjs
                        );
                      } else {
                        // Halkan waa Create-ka caadiga ah
                        success = await ClassService().addClass(
                          _nameController.text, 
                          int.parse(_studentCountController.text), 
                          subjs
                        );
                      }

                      setState(() => isLoading = false);
                      
                      if (success) {
                        if (mounted) Navigator.pop(context, true); 
                      } else {
                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Cilad ayaa dhacday, isku day mar kale!"))
                          );
                        }
                      }
                    },
                    child: Text(
                      isEditMode ? "Update Changes" : "Create Class", 
                      style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)
                    ),
                  ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _studentCountController.dispose();
    _subjectsController.dispose();
    super.dispose();
  }
}