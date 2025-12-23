import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:dio/dio.dart';
import 'package:saathiai/Api/loginApi.dart';
import 'package:saathiai/Api/userRegisterapi.dart'; // baseUrl

class UserReviewsScreen extends StatefulWidget {

  const UserReviewsScreen({super.key, });

  @override
  State<UserReviewsScreen> createState() => _UserReviewsScreenState();
}

class _UserReviewsScreenState extends State<UserReviewsScreen> {
  final Dio dio = Dio();
  bool loading = true;
  List<Map<String, dynamic>> reviews = [];

  @override
  void initState() {
    super.initState();
    fetchReviews();
  }

  // ==============================
  // FETCH REVIEWS
  // ==============================
  Future<void> fetchReviews() async {
    setState(() => loading = true);
    try {
      final response = await dio.get(
        "$baseUrl/api/userreview/$loginind",
      );
print(response.data);
      if (response.statusCode == 200) {
        setState(() {
          reviews = List<Map<String, dynamic>>.from(response.data);
          loading = false;
        });
      }
    } catch (e) {
      setState(() => loading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error loading reviews: $e")),
      );
    }
  }

  // ==============================
  // POST REPLY
  // ==============================
  Future<void> sendReply(String reviewId, String replyText) async {
    if (replyText.isEmpty) return;

    try {
      final response = await dio.post(
       "$baseUrl/api/userreview/$loginind",
        data: {"Reply": replyText,
               "REVIEWID": reviewId},
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Reply sent successfully")),
        );
        fetchReviews(); // Refresh after reply
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error sending reply: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text(
          "User Reviews",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        elevation: 3,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: loading
            ? const Center(child: CircularProgressIndicator(color: Colors.white))
            : reviews.isEmpty
                ? const Center(
                    child: Text(
                      "No user reviews available.",
                      style: TextStyle(color: Colors.white70, fontSize: 18),
                    ),
                  )
                : ListView.separated(
                    itemCount: reviews.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 14),
                    itemBuilder: (context, index) {
                      final review = reviews[index];
                      return _buildReviewCard(review);
                    },
                  ),
      ),
    );
  }
Widget _buildReviewCard(Map<String, dynamic> review) {
  final TextEditingController replyController = TextEditingController();

  return Card(
    elevation: 5,
    color: const Color(0xFF1E1E1E),
    shadowColor: Colors.black54,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    child: Padding(
      padding: const EdgeInsets.all(18.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Name / Email + Date
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "User Name: ${review["name"]}", // replace Email with USERID
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold),
              ),
              Text(
                review["Date"] ?? "", // replace created_at with Date
                style: const TextStyle(color: Colors.white54, fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Rating bar
          RatingBarIndicator(
            rating: double.tryParse(review["Rating"]?.toString() ?? "0") ?? 0,
            itemBuilder: (context, _) => const Icon(
              Icons.star,
              color: Colors.amber,
            ),
            itemCount: 5,
            itemSize: 24.0,
            direction: Axis.horizontal,
          ),
          const SizedBox(height: 12),

          // Comment
          Container(
            decoration: BoxDecoration(
              color: Colors.grey[850],
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.all(12),
            child: Text(
              review["Review"] ?? "",
              style:
                  const TextStyle(color: Colors.white70, fontSize: 15, height: 1.4),
            ),
          ),
          const SizedBox(height: 12),

          // Existing reply (if any)
          if (review["Reply"] != null && review["Reply"].toString().isNotEmpty)
            Container(
              decoration: BoxDecoration(
                color: Colors.grey[700],
                borderRadius: BorderRadius.circular(10),
              ),
              padding: const EdgeInsets.all(12),
              child: Text(
                "Reply: ${review["Reply"]}",
                style: const TextStyle(color: Colors.white, fontSize: 14),
              ),
            ),

          const SizedBox(height: 8),

          // Reply input + send button
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: replyController,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: "Write a reply...",
                    hintStyle: const TextStyle(color: Colors.white54),
                    filled: true,
                    fillColor: Colors.grey[800],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 12),
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.send, color: Colors.blueAccent),
                onPressed: () {
                  sendReply(review["id"].toString(), replyController.text);
                  replyController.clear();
                },
              )
            ],
          ),
        ],
      ),
    ),
  );
}
}