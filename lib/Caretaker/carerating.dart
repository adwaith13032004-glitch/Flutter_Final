import 'package:flutter/material.dart';
import 'package:saathiai/Api/complaint.dart'; // reuse api file or rename later

class CaretakerRatingScreen extends StatefulWidget {
  const CaretakerRatingScreen({super.key});

  @override
  State<CaretakerRatingScreen> createState() => _CaretakerRatingScreenState();
}

class _CaretakerRatingScreenState extends State<CaretakerRatingScreen> {
  final TextEditingController _reviewController = TextEditingController();
  final TextEditingController _caretakerController = TextEditingController();

  int _rating = 5;
  bool _isLoading = false;

  List<Map<String, String>> ratings = [];

  @override
  void initState() {
    super.initState();
    _loadRatings();
  }

  Future<void> _loadRatings() async {
    setState(() => _isLoading = true);

    final data = await fetchComplaints(); // backend returns caretaker ratings
    setState(() {
      ratings = data
          .map(
            (e) => {
              "caretaker": e["caretaker"].toString(),
              "rating": e["rating"].toString(),
              "review": e["review"].toString(),
            },
          )
          .toList();
      _isLoading = false;
    });
  }

  Future<void> _submitRating() async {
    if (_caretakerController.text.isEmpty) return;

    bool success = await sendComplaint(
      complaint:
          "Caretaker: ${_caretakerController.text}, Rating: $_rating, Review: ${_reviewController.text}",
    );

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Rating submitted successfully")),
      );
      _caretakerController.clear();
      _reviewController.clear();
      _rating = 5;
      _loadRatings();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Failed to submit rating")),
      );
    }
  }

  void _showRatingDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.grey[900],
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Text(
          "Rate Caretaker",
          style: TextStyle(color: Colors.white),
        ),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextFormField(
                controller: _caretakerController,
                style: const TextStyle(color: Colors.white),
                decoration: _inputDecoration("Caretaker Name"),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _reviewController,
                maxLines: 3,
                style: const TextStyle(color: Colors.white),
                decoration: _inputDecoration("Write a review"),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  5,
                  (index) => IconButton(
                    icon: Icon(
                      index < _rating ? Icons.star : Icons.star_border,
                      color: Colors.amber,
                    ),
                    onPressed: () {
                      setState(() => _rating = index + 1);
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              _submitRating();
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepPurpleAccent,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
            ),
            child: const Text("Submit"),
          ),
        ],
      ),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Colors.white60),
      filled: true,
      fillColor: Colors.white.withOpacity(0.05),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: _showRatingDialog,
        backgroundColor: Colors.deepPurpleAccent,
        child: const Icon(Icons.star, color: Colors.white),
      ),
      appBar: AppBar(
        title: const Text("Caretaker Ratings"),
        centerTitle: true,
        backgroundColor: Colors.deepPurpleAccent,
        foregroundColor: Colors.white,
        elevation: 6,
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(24))),
      ),
      body: Container(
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
              : ratings.isEmpty
                  ? const Center(
                      child: Text(
                        "No ratings submitted yet",
                        style: TextStyle(color: Colors.white70),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: ratings.length,
                      itemBuilder: (context, index) {
                        final r = ratings[index];

                        return Card(
                          color: Colors.white.withOpacity(0.05),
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
                                      backgroundColor:
                                          Colors.deepPurpleAccent,
                                      child: Text(
                                        r["caretaker"]![0].toUpperCase(),
                                        style: const TextStyle(
                                            color: Colors.white),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text(
                                        r["caretaker"]!,
                                        style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                    Text(
                                      "⭐ ${r["rating"]}",
                                      style: const TextStyle(
                                          color: Colors.amber, fontSize: 16),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  r["review"]!,
                                  style: const TextStyle(
                                      color: Colors.white70),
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
