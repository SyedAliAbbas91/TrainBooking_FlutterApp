import 'package:flutter/material.dart';

class CancellationScreen extends StatefulWidget {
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

  const CancellationScreen({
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
  State<CancellationScreen> createState() => _CancellationScreenState();
}

class _CancellationScreenState extends State<CancellationScreen> {
  bool _cancelled = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          _cancelled ? 'Booking Cancelled' : 'Cancel Booking',
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: _cancelled ? Colors.orange : Colors.red,
        iconTheme: const IconThemeData(color: Colors.white),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: _cancelled
          ? _buildCancellationSuccess()
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Warning Header
                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.red[50],
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.red),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.warning, color: Colors.red, size: 30),
                        const SizedBox(width: 15),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                '⚠️ Booking Cancellation',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.red,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                'Are you sure you want to cancel your booking for ${widget.trainName}?',
                                style: const TextStyle(color: Colors.red),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  // Booking Details Card
                  Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Booking Details',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                          const SizedBox(height: 15),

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
                            'Offer Applied:',
                            widget.selectedOffer,
                          ),

                          const Divider(height: 20),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Total Paid:',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                'Rs ${widget.totalPrice}',
                                style: const TextStyle(
                                  fontSize: 18,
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

                  const SizedBox(height: 25),

                  // Cancellation Policy
                  Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    color: Colors.orange[50],
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Row(
                            children: [
                              Icon(Icons.info, color: Colors.orange),
                              SizedBox(width: 10),
                              Text(
                                'Cancellation Policy',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.orange,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          _buildPolicyItem(
                            '• 80% refund if cancelled before 24 hours',
                          ),
                          _buildPolicyItem(
                            '• 50% refund if cancelled before 12 hours',
                          ),
                          _buildPolicyItem(
                            '• No refund if cancelled less than 2 hours before departure',
                          ),
                          _buildPolicyItem(
                            '• Refund processed within 5-7 working days',
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  // Refund Details
                  Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    color: Colors.blue[50],
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Refund Calculation',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                            ),
                          ),
                          const SizedBox(height: 10),
                          _buildRefundRow(
                            'Original Amount:',
                            'Rs ${widget.totalPrice}',
                          ),
                          _buildRefundRow(
                            'Cancellation Fee (20%):',
                            'Rs ${(widget.totalPrice * 0.2).toInt()}',
                          ),
                          const Divider(height: 15),
                          _buildRefundRow(
                            'Refund Amount:',
                            'Rs ${(widget.totalPrice * 0.8).toInt()}',
                            isBold: true,
                            color: Colors.green,
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Cancel Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _cancelled = true;
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        'CONFIRM CANCELLATION',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  // Back Button
                  SizedBox(
                    width: double.infinity,
                    child: TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text(
                        'Go Back',
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 130,
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  Widget _buildPolicyItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Text(text),
    );
  }

  Widget _buildRefundRow(
    String label,
    String value, {
    bool isBold = false,
    Color? color,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              fontSize: isBold ? 18 : 16,
              color: color ?? Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCancellationSuccess() {
    return SingleChildScrollView(
      // <-- Added SingleChildScrollView here
      padding: const EdgeInsets.all(15),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Cancelled Icon
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: Colors.orange,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.orange,
                  blurRadius: 20,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: const Icon(Icons.cancel, color: Colors.white, size: 60),
          ),

          const SizedBox(height: 30),

          // Success Message
          const Text(
            'Booking Cancelled',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.orange,
            ),
          ),

          const SizedBox(height: 10),

          const Text(
            'Your booking has been cancelled successfully.',
            style: TextStyle(fontSize: 18, color: Colors.grey),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 20),

          // Refund Details Card
          Card(
            elevation: 5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const Text(
                    'Refund Details',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.orange,
                    ),
                  ),

                  const SizedBox(height: 10),

                  _buildSuccessDetail(Icons.train, widget.trainName),
                  _buildSuccessDetail(
                    Icons.event_seat,
                    'Seats: ${widget.selectedSeats.join(', ')}',
                  ),
                  _buildSuccessDetail(
                    Icons.money,
                    'Original Amount: Rs ${widget.totalPrice}',
                  ),
                  _buildSuccessDetail(
                    Icons.money_off,
                    'Deduction: Rs ${(widget.totalPrice * 0.2).toInt()} (20%)',
                  ),

                  const Divider(height: 20),

                  _buildSuccessDetail(
                    Icons.account_balance_wallet,
                    'Refund Amount: Rs ${(widget.totalPrice * 0.8).toInt()}',
                    color: Colors.green,
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    'Refund will be credited to your account\nwithin 5-7 working days.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 30),

          // Email Confirmation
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
                      'Cancellation Confirmation Sent',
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
                  'Cancellation details sent to: ${widget.userEmail}',
                  style: const TextStyle(color: Colors.grey),
                  textAlign: TextAlign.center,
                ),
              ],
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
                      content: Text('Cancellation receipt downloaded!'),
                      backgroundColor: Colors.orange,
                    ),
                  );
                },
                child: const Text(
                  '📄 Download Receipt',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSuccessDetail(IconData icon, String text, {Color? color}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: color ?? Colors.orange, size: 20),
          const SizedBox(width: 15),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 16,
                color: color ?? Colors.black,
                fontWeight: color == Colors.green ? FontWeight.bold : null,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
