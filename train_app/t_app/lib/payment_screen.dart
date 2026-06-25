import 'package:flutter/material.dart';
import 'booking_confirmation.dart';

class PaymentScreen extends StatefulWidget {
  final String trainName;
  final String trainNumber;
  final String fromCity;
  final String toCity;
  final DateTime departureDate;
  final int passengerCount;
  final String selectedClass;
  final bool isOneWay;
  final List<String> selectedSeats;
  final int totalPrice;
  final String userEmail;

  const PaymentScreen({
    super.key,
    required this.trainName,
    required this.trainNumber,
    required this.fromCity,
    required this.toCity,
    required this.departureDate,
    required this.passengerCount,
    required this.selectedClass,
    required this.isOneWay,
    required this.selectedSeats,
    required this.totalPrice,
    required this.userEmail,
  });

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String selectedPaymentMethod = 'JazzCash';
  String selectedOffer = 'No Offer';

  final List<Map<String, String>> paymentMethods = [
    {'name': 'JazzCash', 'icon': '💰'},
    {'name': 'EasyPaisa', 'icon': '💳'},
    {'name': 'Bank Transfer', 'icon': '🏦'},
    {'name': 'NayPal', 'icon': '💳'},
    {'name': 'Cash on Train', 'icon': '💵'},
  ];

  final List<Map<String, String>> offers = [
    {'name': 'NO Offer', 'discount': '0%'},
    {'name': 'Student Discount', 'discount': '15%'},
    {'name': 'Family Package', 'discount': '20%'},
    {'name': 'Early Bird', 'discount': '10%'},
    {'name': 'Weekend Special', 'discount': '5%'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'Payment Section',
          style: TextStyle(color: Colors.white),
        ),
        actions: [Icon(Icons.train_rounded)],
        backgroundColor: const Color(0xFF005D67),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Booking Summary Card
              _buildBookingSummary(),
              const SizedBox(height: 20),

              // Selected Seats
              _buildSelectedSeats(),
              const SizedBox(height: 20),

              // Payment Methods
              _buildPaymentMethods(),
              const SizedBox(height: 20),

              // Special Offers
              _buildSpecialOffers(),
              const SizedBox(height: 20),

              // Total Amount
              _buildTotalAmount(),
              const SizedBox(height: 30),

              // Pay Now Button
              _buildPayNowButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBookingSummary() {
    return Card(
      color: const Color.fromARGB(255, 250, 248, 248),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Booking Summary',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF005D67),
              ),
            ),
            const SizedBox(height: 15),

            Row(
              children: [
                const Icon(Icons.train, color: Colors.orange, size: 20),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    widget.trainName,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Text(
                  widget.trainNumber,
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),

            const SizedBox(height: 10),
            Row(
              children: [
                const Icon(Icons.location_on, color: Colors.blue, size: 20),
                const SizedBox(width: 10),
                Text(
                  '${widget.fromCity} → ${widget.toCity}',
                  style: const TextStyle(fontSize: 16),
                ),
              ],
            ),

            const SizedBox(height: 10),
            Row(
              children: [
                const Icon(Icons.calendar_today, color: Colors.green, size: 20),
                const SizedBox(width: 10),
                Text(
                  'Date: ${widget.departureDate.day}/${widget.departureDate.month}/${widget.departureDate.year}',
                  style: const TextStyle(fontSize: 14),
                ),
              ],
            ),

            const SizedBox(height: 10),
            Row(
              children: [
                const Icon(Icons.people, color: Colors.purple, size: 20),
                const SizedBox(width: 10),
                Text(
                  '${widget.passengerCount} Passenger${widget.passengerCount > 1 ? 's' : ''}',
                  style: const TextStyle(fontSize: 14),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF005D67),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    widget.selectedClass,
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSelectedSeats() {
    return Card(
      color: Colors.white,
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Selected Seats',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF005D67),
              ),
            ),
            const SizedBox(height: 10),

            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: widget.selectedSeats.map((seat) {
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF005D67),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    seat,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentMethods() {
    return Card(
      color: Colors.white,
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Select Payment Method',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF005D67),
              ),
            ),
            const SizedBox(height: 15),

            Column(
              children: paymentMethods.map((method) {
                bool isSelected = selectedPaymentMethod == method['name'];

                return ListTile(
                  leading: Text(
                    method['icon']!,
                    style: const TextStyle(fontSize: 24),
                  ),
                  title: Text(method['name']!),
                  trailing: isSelected
                      ? const Icon(Icons.check_circle, color: Colors.green)
                      : null,
                  tileColor: isSelected ? Colors.blue[50] : null,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  onTap: () =>
                      setState(() => selectedPaymentMethod = method['name']!),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSpecialOffers() {
    return Card(
      color: Colors.white,
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Special Offers',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF005D67),
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Select an offer to apply:',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 15),

            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: offers.map((offer) {
                bool isSelected = selectedOffer == offer['name'];

                return ChoiceChip(
                  label: Text('${offer['name']!} (${offer['discount']!} OFF)'),
                  selected: isSelected,
                  selectedColor: Colors.green,
                  onSelected: (selected) {
                    setState(() => selectedOffer = offer['name']!);

                    if (selected && offer['name'] != 'No Offer') {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            '✅ ${offer['name']!} selected successfully!',
                          ),
                          backgroundColor: Colors.green,
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    }
                  },
                );
              }).toList(),
            ),

            const SizedBox(height: 10),
            const Text(
              'Note: Selected offer details will be emailed to you shortly.',
              style: TextStyle(color: Colors.orange, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTotalAmount() {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      color: Colors.green[50],
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Total Amount',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            const SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Base Fare:', style: TextStyle(fontSize: 16)),
                Text(
                  'Rs ${widget.totalPrice}',
                  style: const TextStyle(fontSize: 16),
                ),
              ],
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Service Charges:', style: TextStyle(fontSize: 16)),
                Text(
                  'Rs ${(widget.totalPrice * 0.05).toInt()}',
                  style: const TextStyle(fontSize: 16),
                ),
              ],
            ),

            const Divider(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Total Payable:',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF005D67),
                  ),
                ),
                Text(
                  'Rs ${widget.totalPrice + (widget.totalPrice * 0.05).toInt()}',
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
    );
  }

  Widget _buildPayNowButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => BookingConfirmation(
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
                paymentMethod: selectedPaymentMethod,
                selectedOffer: selectedOffer,
              ),
            ),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF005D67),
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          elevation: 5,
        ),
        child: const Text(
          'PAY NOW & CONFIRM BOOKING',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
