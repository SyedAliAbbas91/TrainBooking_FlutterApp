import 'package:flutter/material.dart';
import 'cancellation_screen.dart'; // Add this import

class BookingConfirmation extends StatefulWidget {
  final String trainName;
  final String trainNumber;
  final String fromCity;
  final String toCity;
  final DateTime departureDate;
  final int passengerCount;
  final String selectedClass;
  final List<String> selectedSeats;
  final int totalPrice;
  final String userEmail;
  final String paymentMethod;
  final String selectedOffer;

  const BookingConfirmation({
    super.key,
    required this.trainName,
    required this.trainNumber,
    required this.fromCity,
    required this.toCity,
    required this.departureDate,
    required this.passengerCount,
    required this.selectedClass,
    required this.selectedSeats,
    required this.totalPrice,
    required this.userEmail,
    required this.paymentMethod,
    required this.selectedOffer,
  });

  @override
  State<BookingConfirmation> createState() => _BookingConfirmationState();
}

class _BookingConfirmationState extends State<BookingConfirmation> {
  bool _bookingConfirmed = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'Booking Confirmation',
          style: TextStyle(color: Colors.white),
        ),
        actions: [Icon(Icons.train_rounded)],
        backgroundColor: const Color(0xFF005D67),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: _bookingConfirmed
          ? _buildConfirmationSuccess()
          : SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Booking Details
                    Card(
                      elevation: 3,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Center(
                              child: Text(
                                'Confirm Your Booking',
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF005D67),
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),

                            _buildDetailRow('Train:', widget.trainName),
                            _buildDetailRow('Train No:', widget.trainNumber),
                            _buildDetailRow(
                              'Route:',
                              '${widget.fromCity} → ${widget.toCity}',
                            ),
                            _buildDetailRow(
                              'Date:',
                              '${widget.departureDate.day}/${widget.departureDate.month}/${widget.departureDate.year}',
                            ),
                            _buildDetailRow(
                              'Passengers:',
                              '${widget.passengerCount} (${widget.selectedClass})',
                            ),
                            _buildDetailRow(
                              'Seats:',
                              widget.selectedSeats.join(', '),
                            ),
                            _buildDetailRow(
                              'Payment Method:',
                              widget.paymentMethod,
                            ),
                            _buildDetailRow(
                              'Selected Offer:',
                              widget.selectedOffer,
                            ),

                            const Divider(height: 20),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'Total Amount:',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  'Rs ${widget.totalPrice}',
                                  style: const TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.green,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 20),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    // Action Buttons
                    Column(
                      children: [
                        // Done Button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              setState(() => _bookingConfirmed = true);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              padding: const EdgeInsets.symmetric(vertical: 18),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                            child: const Text(
                              '✅ DONE - CONFIRM BOOKING',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 15),

                        // Cancel Booking Button - NAVIGATES TO NEW SCREEN
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              // Navigate to separate cancellation screen
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => CancellationScreen(
                                    trainName: widget.trainName,
                                    trainNumber: widget.trainNumber,
                                    fromCity: widget.fromCity,
                                    toCity: widget.toCity,
                                    departureDate: widget.departureDate,
                                    passengerCount: widget.passengerCount,
                                    selectedClass: widget.selectedClass,
                                    selectedSeats: widget.selectedSeats,
                                    totalPrice: widget.totalPrice,
                                    userEmail: widget.userEmail,
                                    paymentMethod: widget.paymentMethod,
                                    selectedOffer: widget.selectedOffer,
                                  ),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                              padding: const EdgeInsets.symmetric(vertical: 18),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                            child: const Text(
                              '❌ CANCEL BOOKING',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
          ),
          Expanded(child: Text(value, style: const TextStyle(fontSize: 16))),
        ],
      ),
    );
  }

  Widget _buildConfirmationSuccess() {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Success Icon
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: Colors.green,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.green,
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: const Icon(Icons.check, color: Colors.white, size: 60),
            ),

            const SizedBox(height: 30),

            // Success Message
            const Text(
              '🎉 Congratulations!',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              'Your booking has been confirmed successfully!',
              style: TextStyle(fontSize: 18, color: Colors.grey),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 30),

            // Booking Details Card
            Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Text(
                      'Booking Details',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF005D67),
                      ),
                    ),

                    const SizedBox(height: 20),

                    _buildSuccessDetail(Icons.train, widget.trainName),
                    _buildSuccessDetail(
                      Icons.confirmation_number,
                      'Train: ${widget.trainNumber}',
                    ),
                    _buildSuccessDetail(
                      Icons.location_on,
                      '${widget.fromCity} → ${widget.toCity}',
                    ),
                    _buildSuccessDetail(
                      Icons.calendar_today,
                      '${widget.departureDate.day}/${widget.departureDate.month}/${widget.departureDate.year}',
                    ),
                    _buildSuccessDetail(
                      Icons.people,
                      '${widget.passengerCount} Passenger${widget.passengerCount > 1 ? 's' : ''} - ${widget.selectedClass}',
                    ),
                    _buildSuccessDetail(
                      Icons.event_seat,
                      'Seats: ${widget.selectedSeats.join(', ')}',
                    ),
                    _buildSuccessDetail(
                      Icons.payment,
                      'Paid via: ${widget.paymentMethod}',
                    ),
                    _buildSuccessDetail(
                      Icons.local_offer,
                      'Offer: ${widget.selectedOffer}',
                    ),

                    const Divider(height: 30),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Total Paid:',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Rs ${widget.totalPrice}',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Additional Information
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                children: [
                  const Row(
                    children: [
                      Icon(Icons.email, color: Colors.blue),
                      SizedBox(width: 10),
                      Text(
                        'E-Ticket Sent!',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Your e-ticket has been sent to: ${widget.userEmail}',
                    style: const TextStyle(color: Colors.grey),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // Important Instructions
            Card(
              color: Colors.orange[50],
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.info, color: Colors.orange),
                        SizedBox(width: 10),
                        Text(
                          'Important Instructions:',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.orange,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    _buildInstruction(
                      '• Arrive at station 1 hour before departure',
                    ),
                    _buildInstruction('• Bring original CNIC for verification'),
                    _buildInstruction('• E-ticket on mobile is acceptable'),
                    _buildInstruction('• No refund for no-show'),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Action Buttons
            Column(
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.popUntil(context, (route) => route.isFirst);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF005D67),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 40,
                      vertical: 15,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'Back to Home',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),

                const SizedBox(height: 15),

                TextButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Ticket downloaded successfully!'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  },
                  child: const Text(
                    '📄 Download Ticket',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSuccessDetail(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF005D67), size: 20),
          const SizedBox(width: 15),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 16))),
        ],
      ),
    );
  }

  Widget _buildInstruction(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Text(text, style: const TextStyle(fontSize: 14)),
    );
  }
}
