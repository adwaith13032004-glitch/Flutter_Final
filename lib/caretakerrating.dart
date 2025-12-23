import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:dio/dio.dart';
import 'package:saathiai/Api/loginApi.dart';
import 'package:saathiai/Api/userRegisterapi.dart'; // baseUrl

class CaretakerReviewScreen extends StatefulWidget {
  final String caretakerId;

  const CaretakerReviewScreen({
    super.key,
    required this.caretakerId,
  });

  @override
  State<CaretakerReviewScreen> createState() => _CaretakerReviewScreenState();
}

class _CaretakerReviewScreenState extends State<CaretakerReviewScreen> {
  final TextEditingController _reviewController = TextEditingController();
  final Dio dio = Dio();

  double _selectedRating = 0.0;
  bool loading = true;

  List<Map<String, dynamic>> reviews = [];

  @override
  void initState() {
    super.initState();
    fetchReviews();
  }

  // =============================
  // FETCH REVIEWS
  // =============================
Future<void> fetchReviews() async {
  try {
    final response = await dio.get(
      "$baseUrl/api/caretakerrating/$loginind",
    
    );

    print(response.data);

    if (response.statusCode == 200) {
      setState(() {
        reviews = List<Map<String, dynamic>>.from(response.data);
        loading = false;
      });
    }
  } catch (e) {
    loading = false;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Error loading reviews: $e")),
    );
  }
}


  // =============================
  // ADD REVIEW
  // =============================
  Future<void> addReview() async {
    if (_selectedRating == 0 || _reviewController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please select rating and enter review"),
        ),
      );
      return;
    }

    try {
      final response = await dio.post(
        "$baseUrl/api/caretakerrating/$loginind",
        data: {
          "Caretakerid": widget.caretakerId,
          // "USERID": loginind,
          "rating": _selectedRating,
          "review": _reviewController.text,
        },
      );
print(response.data);
      if (response.statusCode == 200 || response.statusCode == 201) {
        _reviewController.clear();
        setState(() => _selectedRating = 0);
        fetchReviews();

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Review submitted")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error submitting review: $e")),
      );
    }
  }

  // =============================
  // DELETE REVIEW
  // =============================
  Future<void> deleteReview(String reviewId) async {
    try {
      await dio.delete(
        "$baseUrl/api/caretaker-reviews/$reviewId/",
      );
      fetchReviews();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Delete failed: $e")),
      );
    }
  }

  // =============================
  // UI
  // =============================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Review Caretaker #${widget.caretakerId}"),
        backgroundColor: Colors.black,
        centerTitle: true,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1C1C1C), Color(0xFF434343)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: loading
            ? const Center(
                child: CircularProgressIndicator(color: Colors.white),
              )
            : Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    // CARETAKER CARD
                    Card(
                      color: Colors.grey[900],
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: ListTile(
                        leading: const CircleAvatar(
                          backgroundColor: Colors.amber,
                          child: Icon(Icons.person, color: Colors.black),
                        ),
                        title: const Text(
                          "Caretaker",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        subtitle: Text(
                          "ID: ${widget.caretakerId}",
                          style: const TextStyle(color: Colors.white70),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // RATING INPUT
                    RatingBar.builder(
                      initialRating: _selectedRating,
                      minRating: 1,
                      allowHalfRating: true,
                      itemCount: 5,
                      itemBuilder: (context, _) =>
                          const Icon(Icons.star, color: Colors.amber),
                      onRatingUpdate: (rating) {
                        setState(() => _selectedRating = rating);
                      },
                    ),

                    const SizedBox(height: 10),

                    // REVIEW INPUT
                    TextFormField(
                      controller: _reviewController,
                      maxLines: 3,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        hintText: "Write your review...",
                        hintStyle: const TextStyle(color: Colors.white54),
                        filled: true,
                        fillColor: Colors.grey[850],
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    // SUBMIT BUTTON
                    ElevatedButton(
                      onPressed: addReview,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: const Text("Submit Review"),
                    ),

                    const SizedBox(height: 20),

                    // REVIEW LIST
                    Expanded(
                      child: reviews.isEmpty
                          ? const Center(
                              child: Text(
                                "No reviews yet",
                                style: TextStyle(color: Colors.white70),
                              ),
                            )
                          : ListView.builder(
                              itemCount: reviews.length,
                              itemBuilder: (context, index) {
                                final review = reviews[index];

                                final double rating = double.tryParse(
                                      review["Rating"]?.toString() ?? "0",
                                    ) ??
                                    0;

                                return Card(
                                  color: Colors.grey[900],
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: ListTile(
                                    title: RatingBarIndicator(
                                      rating: rating,
                                      itemBuilder: (context, _) =>
                                          const Icon(Icons.star,
                                              color: Colors.amber),
                                      itemCount: 5,
                                      itemSize: 20,
                                    ),
                                    subtitle: Column(crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          review["Review"] ?? "",
                                          style: const TextStyle(
                                              color: Colors.white70),
                                        ),
                                                            const SizedBox(height: 10),

                                         Text(
                                          review["Reply"] ?? "Yet to reply",
                                          style: const TextStyle(
                                              color: Colors.white70),
                                        ),
                                      ],
                                    ),
                                    // trailing: IconButton(
                                    //   icon: const Icon(Icons.delete,
                                    //       color: Colors.red),
                                    //   onPressed: () => deleteReview(
                                    //     review["id"].toString(),
                                    //   ),
                                    // ),
                                  ),
                                );
                              },
                            ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
