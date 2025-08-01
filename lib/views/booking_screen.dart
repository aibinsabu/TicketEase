import 'package:flutter/material.dart';
import 'package:ticket_booking/models/eventmodel.dart';

class BookingScreen extends StatefulWidget {
  final EventModel event;

  const BookingScreen({super.key, required this.event});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  int numberOfSeats = 1;

  @override
  Widget build(BuildContext context) {
    // FIXED: Safe parsing of ticketPrice from String to double
    final double pricePerSeat = double.tryParse(widget.event.ticketPrice ?? '0') ?? 0.0;
    final double totalPrice = numberOfSeats * pricePerSeat;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Book Your Tickets"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.event.eventName ?? "Event",
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                const Text(
                  "Select Number of Seats:",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        if (numberOfSeats > 1) {
                          setState(() {
                            numberOfSeats--;
                          });
                        }
                      },
                      icon: const Icon(Icons.remove_circle_outline),
                    ),
                    Text(
                      numberOfSeats.toString(),
                      style: const TextStyle(fontSize: 18),
                    ),
                    IconButton(
                      onPressed: () {
                        setState(() {
                          numberOfSeats++;
                        });
                      },
                      icon: const Icon(Icons.add_circle_outline),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  "Price per Seat: ₹$pricePerSeat",
                  style: const TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 10),
                Text(
                  "Total Amount: ₹$totalPrice",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
                const Spacer(),
                Center(
                  child: ElevatedButton(
                    onPressed: () {
                      // Confirm booking logic goes here
                      showDialog(
                        context: context,
                        builder: (_) => AlertDialog(
                          title: const Text("Booking Confirmed!"),
                          content: Text(
                              "You have successfully booked $numberOfSeats seat(s) for ${widget.event.eventName}.\nTotal: ₹$totalPrice"),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.popUntil(
                                  context, (route) => route.isFirst),
                              child: const Text("OK"),
                            ),
                          ],
                        ),
                      );
                    },
                    child: const Text("Confirm Booking"),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                      textStyle: const TextStyle(fontSize: 16),
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
