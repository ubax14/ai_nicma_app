import 'package:ai_nicma_app/screens/admin/new_message_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart'; // ✅ Tan ku dar
import '../../services/message_service.dart';

class MessagesScreen extends StatefulWidget {
  const MessagesScreen({super.key});

  @override
  State<MessagesScreen> createState() => _MessagesScreenState();
}

class _MessagesScreenState extends State<MessagesScreen> {
  String activeTab = "All";
  final MessageService _messageService = MessageService();
  
  // ✅ 1. Variable-ka Token-ka lagu haynayo
  String? userToken;
  bool isLoadingToken = true;

  @override
  void initState() {
    super.initState();
    _loadToken(); // ✅ 2. Soo rar token-ka marka bogga la furayo
  }

  // ✅ 3. Function-ka soo saaraya Token-ka
  Future<void> _loadToken() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      userToken = prefs.getString('token'); // Hubi in magacu yahay 'token'
      isLoadingToken = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    // 4. Haddii token-ka wali la raadinayo, tuso Loading screen
    if (isLoadingToken) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator(color: Color(0xFF6200EE))),
      );
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Color(0xFF6200EE)),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Messages",
          style: GoogleFonts.poppins(color: const Color(0xFF6200EE), fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: CircleAvatar(
              backgroundColor: const Color(0xFF6200EE),
              radius: 18,
              child: IconButton(
                icon: const Icon(Icons.edit, color: Colors.white, size: 18),
                onPressed: () {
  Navigator.push(context, MaterialPageRoute(builder: (context) => const NewMessageScreen()));
}
              ),
            ),
          )
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 10),
          // --- TAB SYSTEM ---
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: const Color(0xFF6200EE),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                children: [
                  _buildTab("All"),
                  _buildTab("Unread"),
                  _buildTab("Archived"),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          
          // --- DYNAMIC MESSAGES LIST ---
          Expanded(
            child: FutureBuilder<List<dynamic>>(
              // ✅ 5. Halkan waxaa loogu dhiibay Token-kii uu sugayay
              future: _messageService.fetchMessages(userToken ?? ""), 
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                
                if (snapshot.hasError) {
                  return Center(child: Text("Cilad: ${snapshot.error}"));
                }

                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text("Fariimo ma jiraan."));
                }

                List<dynamic> messages = snapshot.data!;
                
                // Filtering
                if (activeTab == "Unread") {
                  messages = messages.where((m) => m['isRead'] == false).toList();
                }

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: messages.length,
                  itemBuilder: (context, index) {
                    final msg = messages[index];
                    return _buildMessageItem(
                      msg['sender']['fullName'] ?? "Unknown",
                      msg['content'] ?? "",
                      "Hadda", 
                      msg['isRead'] == false ? 1 : 0,
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTab(String label) {
    bool isActive = activeTab == label;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => activeTab = label),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isActive ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              color: isActive ? const Color(0xFF6200EE) : Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMessageItem(String name, String msg, String time, int count) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.orange.withOpacity(0.2)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 5))],
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 28,
            backgroundColor: Color(0xFFF1F1F1),
            child: Icon(Icons.person, color: Colors.grey),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(name, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 15)),
                    Text(time, style: GoogleFonts.poppins(color: Colors.grey, fontSize: 11)),
                  ],
                ),
                const SizedBox(height: 5),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(msg, maxLines: 1, overflow: TextOverflow.ellipsis, 
                        style: GoogleFonts.poppins(color: Colors.grey, fontSize: 13)),
                    ),
                    if (count > 0)
                      CircleAvatar(
                        radius: 10,
                        backgroundColor: const Color(0xFF9E9EFE),
                        child: Text(count.toString(), style: const TextStyle(color: Colors.white, fontSize: 10)),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}