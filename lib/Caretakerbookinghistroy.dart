import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:saathiai/Api/loginApi.dart';
import 'package:saathiai/Api/userRegisterapi.dart';
import 'package:saathiai/caretakerrating.dart';

class CaretakerBookingHistoryScreen extends StatefulWidget {

  const CaretakerBookingHistoryScreen({super.key, });

  @override
  State<CaretakerBookingHistoryScreen> createState() =>
      _CaretakerBookingHistoryScreenState();
}

class _CaretakerBookingHistoryScreenState
    extends State<CaretakerBookingHistoryScreen> {
  final Dio dio = Dio();

  bool loading = true;
  List bookings = [];

  @override
  void initState() {
    super.initState();
    fetchBookings();
  }

  // -----------------------------
  // FETCH BOOKINGS (GET API)
  // -----------------------------
  Future<void> fetchBookings() async {
    try {
      final String url =
          "$baseUrl/api/BookingHistoryApi/$loginind";

      final response = await dio.get(url);print(response.data);

      if (response.statusCode == 200) {
        setState(() {
          bookings = response.data; // Expecting List
          loading = false;
        });
      }
    } catch (e) {
      setState(() => loading = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Error fetching: $e")));
    }
  }

  // -----------------------------
  // CANCEL BOOKING (PUT API)
  // -----------------------------
  Future<void> cancelBooking(String bookingId) async {
    try {
      final String url =
          "$baseUrl/api/cancel-request/$bookingId";

      final response = await dio.post(url);
      print(response);

      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Booking cancelled")),
        );

        fetchBookings(); // refresh list
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Failed to cancel")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Error: $e")));
    }
  }

  // -----------------------------
  // UI
  // -----------------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Caretaker Booking History"),
        centerTitle: true,
        backgroundColor: Colors.black,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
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
            : bookings.isEmpty
                ? const Center(
                    child: Text(
                      "No bookings found",
                      style: TextStyle(color: Colors.white70, fontSize: 16),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: bookings.length,
                    itemBuilder: (context, index) {
                      final booking = bookings[index];

                      return Card(
                        color: Colors.grey[900],
                        elevation: 6,
                        margin: const EdgeInsets.symmetric(vertical: 10),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20)),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Caretaker: ${booking["name"] ?? "N/A"}",
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                "Date: ${booking["Date"] ?? "N/A"}",
                                style:
                                    const TextStyle(color: Colors.white70),
                              ), const SizedBox(height: 6),
                              Text(
                                "Description: ${booking["Description"] ?? "N/A"}",
                                style:
                                    const TextStyle(color: Colors.white70),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                "Status: ${booking["Status"]}",
                                style: TextStyle(
                                  color: booking["Status"] == "cancelled"
                                      ? Colors.redAccent
                                      : Colors.greenAccent,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            const SizedBox(height: 12),

// WHEN STATUS IS ACCEPTED
if (booking["Status"] == "Accepted")
  Row(
    children: [
      // CANCEL BUTTON
      Expanded(
        child: ElevatedButton(
          onPressed: () {
            cancelBooking(booking["id"].toString());
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.redAccent,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12)),
          ),
          child: const Text("Cancel"),
        ),
      ),
      const SizedBox(width: 12),

      // FEEDBACK BUTTON → NAVIGATE
      Expanded(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => CaretakerReviewScreen(
                  caretakerId: booking["CARETAKERID"].toString(),
                ),
              ),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.amber,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12)),
          ),
          child: const Text(
            "Feedback",
            style: TextStyle(color: Colors.black),
          ),
        ),
      ),
    ],
  )

// WHEN STATUS IS NOT CANCELLED & NOT ACCEPTED
else if (booking["Status"] != "cancelled")
  SizedBox(
    width: double.infinity,
    child: ElevatedButton(
      onPressed: () {
        cancelBooking(booking["id"].toString());
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.redAccent,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12)),
      ),
      child: const Text("Cancel Booking"),
    ),
  ),

                            ],
                          ),
                        ),
                      );
                    },
                  ),
      ),
    );
  }
}
