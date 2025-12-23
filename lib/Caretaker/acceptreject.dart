import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:saathiai/Api/loginApi.dart';
import 'package:saathiai/Api/userRegisterapi.dart';

class CaretakerRequestScreen extends StatefulWidget {
  const CaretakerRequestScreen({super.key});

  @override
  State<CaretakerRequestScreen> createState() =>
      _CaretakerRequestScreenState();
}

class _CaretakerRequestScreenState
    extends State<CaretakerRequestScreen> {
  final Dio dio = Dio();

  bool loading = true;
  String? error;

  /// Requests sent by users to caretaker
  List<Map<String, dynamic>> userRequests = [];

  @override
  void initState() {
    super.initState();
    fetchCaretakerRequests();
  }

  // --------------------------------------------------
  // FETCH REQUESTS SENT BY USERS TO THIS CARETAKER
  // --------------------------------------------------
  Future<void> fetchCaretakerRequests() async {
    try {
      final response = await dio.get(
        "$baseUrl/view-requests/$loginind",
      );
      print(response.data);

      if (response.statusCode == 200) {
        setState(() {
          userRequests =
              List<Map<String, dynamic>>.from(response.data);
          loading = false;
        });
      } else {
        setState(() {
          error = "Failed to load requests";
          loading = false;
        });
      }
    } catch (e) {
      setState(() {
        error = e.toString();
        loading = false;
      });
    }
  }

  // --------------------------------------------------
  // ACCEPT / REJECT REQUEST
  // --------------------------------------------------
  Future<void> updateRequestStatus(
      int requestId, String status) async {
    try {
      await dio.post(
        "$baseUrl/acceptreq/$requestId",
        data: {
          "request_id": requestId,
          "status": status,
        },
      );

      // Refresh list after action
      fetchCaretakerRequests();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content:
              Text("Request ${status.toLowerCase()} successfully"),
          backgroundColor:
              status == "Accepted" ? Colors.green : Colors.red,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Action failed: $e"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
Future<void> updateRequestStatuss(
      int requestId, String status) async {
    try {
      await dio.post(
        "$baseUrl/rejectreq/$requestId",
        data: {
          "request_id": requestId,
          "status": status,
        },
      );

      // Refresh list after action
      fetchCaretakerRequests();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content:
              Text("Request ${status.toLowerCase()} successfully"),
          backgroundColor:
              status == "Accepted" ? Colors.green : Colors.red,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Action failed: $e"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  // --------------------------------------------------
  // UI
  // --------------------------------------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text("User Requests"),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : error != null
              ? Center(
                  child: Text(
                    error!,
                    style:
                        const TextStyle(color: Colors.white70),
                  ),
                )
              : userRequests.isEmpty
                  ? const Center(
                      child: Text(
                        "No requests received",
                        style: TextStyle(
                            color: Colors.white70,
                            fontSize: 18),
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.all(16),
                      itemCount: userRequests.length,
                      separatorBuilder: (_, __) =>
                          const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final request = userRequests[index];
                        final status = request["Status"];

                        final Color statusColor = status ==
                                "Accepted"
                            ? Colors.green
                            : status == "Rejected"
                                ? Colors.red
                                : Colors.amberAccent;

                        return Card(
                          color: const Color(0xFF1E1E1E),
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(16),
                          ),
                          child: Padding(
                            padding:
                                const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment
                                          .spaceBetween,
                                  children: [
                                    Text(
                                      request["name"],
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontWeight:
                                            FontWeight.bold,
                                      ),
                                    ),
                                    Chip(
                                      backgroundColor:
                                          statusColor,
                                      label: Text(
                                        status,
                                        style: const TextStyle(
                                            color:
                                                Colors.black),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                // Text(
                                //   request["service"],
                                //   style: const TextStyle(
                                //       color:
                                //           Colors.white70),
                                // ),
                                const SizedBox(height: 6),
                                Text(
                                  request["Description"],
                                  style: const TextStyle(
                                      color:
                                          Colors.white60),
                                ),
                                const SizedBox(height: 12),
                                if (status == "Requested")
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment
                                            .end,
                                    children: [
                                      _actionButton(
                                        label: "Accept",
                                        icon: Icons
                                            .check_circle,
                                        color:
                                            Colors.green,
                                        onTap: () =>
                                            updateRequestStatus(
                                          request["id"],
                                          "Accepted",
                                        ),
                                      ),
                                      const SizedBox(
                                          width: 10),
                                      _actionButton(
                                        label: "Reject",
                                        icon: Icons.cancel,
                                        color:
                                            Colors.redAccent,
                                        onTap: () =>
                                            updateRequestStatuss(
                                          request["id"],
                                          "Rejected",
                                        ),
                                      ),
                                    ],
                                  )
                              ],
                            ),
                          ),
                        );
                      },
                    ),
    );
  }

  Widget _actionButton({
    required String label,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return ElevatedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 18),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}
