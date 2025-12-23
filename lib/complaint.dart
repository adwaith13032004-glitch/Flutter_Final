import 'package:flutter/material.dart';
import 'package:saathiai/Api/complaint.dart';

class ComplaintManagementScreen extends StatefulWidget {
  const ComplaintManagementScreen({super.key});

  @override
  State<ComplaintManagementScreen> createState() =>
      _ComplaintManagementScreenState();
}

class _ComplaintManagementScreenState extends State<ComplaintManagementScreen> {
  final TextEditingController _complaintController = TextEditingController();
  List<Map<String, String>> complaints = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadComplaints();
  }

  Future<void> _loadComplaints() async {
    setState(() => _isLoading = true);
    final data = await fetchComplaints();
    setState(() {
      complaints = data
          .map(
            (e) => {
              "complaint": e["complaint"].toString(),
              "reply": e["reply"].toString(),
            },
          )
          .toList();
      _isLoading = false;
    });
  }

  Future<void> _sendComplaint() async {
    if (_complaintController.text.isEmpty) return;

    bool success = await sendComplaint(complaint: _complaintController.text);

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Complaint sent successfully")),
      );
      _complaintController.clear();
      _loadComplaints(); // Refresh complaints
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Failed to send complaint")),
      );
    }
  }

  void _showComplaintDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.grey[900],
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Text(
          "Send Complaint",
          style: TextStyle(color: Colors.white),
        ),
        content: TextFormField(
          controller: _complaintController,
          maxLines: 4,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            hintText: "Enter your complaint...",
            hintStyle: const TextStyle(color: Colors.white60),
            filled: true,
            fillColor: Colors.white.withOpacity(0.05),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              _sendComplaint();
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepPurpleAccent,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
            ),
            child: const Text("Send"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: _showComplaintDialog,
        backgroundColor: Colors.deepPurpleAccent,
        child: const Icon(Icons.add_comment, color: Colors.white),
      ),
      appBar: AppBar(
        title: const Text("Complaints & Replies"),
        centerTitle: true,
        backgroundColor: Colors.deepPurpleAccent,
        foregroundColor:const Color.fromARGB(255, 244, 244, 246), 
        elevation: 6,
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(24))),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1E1E2C), Color(0xFF575FCF)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: _isLoading
              ? const Center(child: CircularProgressIndicator())
              : complaints.isEmpty
                  ? const Center(
                      child: Text(
                        "No complaints sent yet",
                        style: TextStyle(color: Colors.white70, fontSize: 16),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: complaints.length,
                      itemBuilder: (context, index) {
                        final complaint = complaints[index];
                        bool hasReply = complaint["reply"]!.isNotEmpty;

                        return Card(
                          color: Colors.white.withOpacity(0.05),
                          shadowColor: Colors.black45,
                          elevation: 6,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20)),
                          margin: const EdgeInsets.symmetric(vertical: 8),
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    CircleAvatar(
                                      backgroundColor: Colors.deepPurpleAccent,
                                      child: Text(
                                        complaint["complaint"]![0].toUpperCase(),
                                        style: const TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text(
                                        complaint["complaint"]!,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  hasReply
                                      ? "Reply: ${complaint["reply"]}"
                                      : "No reply yet",
                                  style: TextStyle(
                                    color: hasReply
                                        ? Colors.greenAccent
                                        : Colors.redAccent,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
        ),
      ),
    );
  }
}
