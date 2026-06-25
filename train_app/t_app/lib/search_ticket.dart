import 'package:flutter/material.dart';
import 'payment_screen.dart';

class SearchResultsScreen extends StatefulWidget {
  final String fromCity, toCity, selectedClass, userEmail;
  final DateTime departureDate;
  final int passengerCount;
  final bool isOneWay;

  const SearchResultsScreen({
    super.key,
    required this.fromCity,
    required this.toCity,
    required this.departureDate,
    required this.passengerCount,
    required this.selectedClass,
    required this.isOneWay,
    required this.userEmail,
  });

  @override
  State<SearchResultsScreen> createState() => _SearchResultsScreenState();
}

class _SearchResultsScreenState extends State<SearchResultsScreen> {
  List<String> selectedSeats = [];

  final List<Map<String, dynamic>> trains = [
    {
      'name': 'Green Line Express',
      'number': '101-GLE',
      'departure': '08:00 AM',
      'arrival': '08:00 PM',
      'duration': '12h 00m',
      'oneWayPrice': 3500,
      'rating': 4.5,
      'availableSeats': [
        'A1',
        'A2',
        'A3',
        'A4',
        'B1',
        'B2',
        'B3',
        'B4',
        'C1',
        'C2',
        'C3',
        'C4',
      ],
    },
    {
      'name': 'Shalimar Express',
      'number': '202-SEX',
      'departure': '10:30 AM',
      'arrival': '11:00 PM',
      'duration': '12h 30m',
      'oneWayPrice': 2800,
      'rating': 4.2,
      'availableSeats': ['A1', 'A2', 'A3', 'B1', 'B2', 'B3', 'C1', 'C2', 'C3'],
    },
    {
      'name': 'Karakoram Express',
      'number': '303-KKE',
      'departure': '07:00 PM',
      'arrival': '07:30 AM',
      'duration': '12h 30m',
      'oneWayPrice': 4200,
      'rating': 4.7,
      'availableSeats': ['A1', 'A2', 'B1', 'B2', 'C1', 'C2'],
    },
    {
      'name': 'Awam Express',
      'number': '404-AWE',
      'departure': '11:00 AM',
      'arrival': '11:30 PM',
      'duration': '12h 30m',
      'oneWayPrice': 1800,
      'rating': 3.9,
      'availableSeats': [
        'A1',
        'A2',
        'A3',
        'A4',
        'A5',
        'B1',
        'B2',
        'B3',
        'B4',
        'B5',
        'C1',
        'C2',
        'C3',
        'C4',
        'C5',
      ],
    },
    {
      'name': 'Tezgam Express',
      'number': '505-TZE',
      'departure': '04:00 PM',
      'arrival': '04:30 AM',
      'duration': '12h 30m',
      'oneWayPrice': 3000,
      'rating': 4.8,
      'availableSeats': ['A1', 'A2', 'B1', 'B2'],
    },
    {
      'name': 'Pakistan Express',
      'number': '606-PKE',
      'departure': '09:15 AM',
      'arrival': '09:45 PM',
      'duration': '12h 30m',
      'oneWayPrice': 2500,
      'rating': 4.3,
      'availableSeats': ['A1', 'A2', 'A3', 'B1', 'B2', 'B3', 'C1', 'C2', 'C3'],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Search Results',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF005D67),
        iconTheme: const IconThemeData(color: Colors.white),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: const [Icon(Icons.train_rounded)],
      ),
      body: Column(
        children: [
          _searchSummary(),
          Expanded(child: _trainsList()),
        ],
      ),
    );
  }

  Widget _searchSummary() {
    return Container(
      margin: const EdgeInsets.all(15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(color: Colors.grey, blurRadius: 5, spreadRadius: 2),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('From', style: TextStyle(fontSize: 12)),
                  const SizedBox(height: 5),
                  Text(
                    widget.fromCity,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const Icon(Icons.arrow_forward, color: Color(0xFF005D67)),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text('To', style: TextStyle(fontSize: 12)),
                  const SizedBox(height: 5),
                  Text(
                    widget.toCity,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.calendar_today,
                    size: 18,
                    color: Color(0xFF005D67),
                  ),
                  const SizedBox(width: 5),
                  Text(
                    '${widget.departureDate.day}/${widget.departureDate.month}/${widget.departureDate.year}',
                  ),
                ],
              ),
              Row(
                children: [
                  const Icon(Icons.people, size: 18, color: Color(0xFF005D67)),
                  const SizedBox(width: 5),
                  Text(
                    '${widget.passengerCount} Passenger${widget.passengerCount > 1 ? 's' : ''}',
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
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
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(Icons.train, color: Colors.orange, size: 18),
              const SizedBox(width: 5),
              Text(
                widget.isOneWay ? 'One Way Trip' : 'Round Trip',
                style: const TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _trainsList() => ListView.builder(
    itemCount: trains.length,
    itemBuilder: (c, i) => _trainCard(trains[i]),
  );

  Widget _trainCard(Map<String, dynamic> t) {
    int price = widget.isOneWay ? t['oneWayPrice'] : t['oneWayPrice'] * 2;
    String priceText = widget.isOneWay ? 'Rs $price' : 'Rs $price (Round Trip)';

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 3,
            spreadRadius: 1,
          ),
        ],
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    t['name'],
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Train No: ${t['number']}',
                    style: const TextStyle(fontSize: 12, color: Colors.black),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.green[50],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.star, color: Colors.orange, size: 14),
                    const SizedBox(width: 4),
                    Text(
                      '${t['rating']}',
                      style: const TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  Text(
                    t['departure'],
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF005D67),
                    ),
                  ),
                  const Text(
                    'Departure',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
              Expanded(
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Divider(color: Colors.grey[400], thickness: 1),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Text(
                            t['duration'],
                            style: const TextStyle(
                              color: Colors.orange,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Divider(color: Colors.grey[400], thickness: 1),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    const Text(
                      'Direct Train',
                      style: TextStyle(fontSize: 10, color: Colors.grey),
                    ),
                  ],
                ),
              ),
              Column(
                children: [
                  Text(
                    t['arrival'],
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF005D67),
                    ),
                  ),
                  const Text(
                    'Arrival',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 15),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: widget.isOneWay ? Colors.blue[50] : Colors.orange[50],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(
                      widget.isOneWay ? Icons.arrow_forward : Icons.swap_horiz,
                      color: widget.isOneWay ? Colors.blue : Colors.orange,
                      size: 16,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      widget.isOneWay ? 'One Way' : 'Round Trip',
                      style: TextStyle(
                        color: widget.isOneWay
                            ? Colors.blue[800]
                            : Colors.orange[800],
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Text(
                  widget.isOneWay ? 'One Way Price' : 'Round Trip Price',
                  style: TextStyle(
                    color: widget.isOneWay
                        ? Colors.blue[800]
                        : Colors.orange[800],
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.green[50],
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Text(
                      'Available Seats',
                      style: TextStyle(color: Colors.green[800], fontSize: 12),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    '${t['availableSeats'].length} seats available',
                    style: const TextStyle(color: Colors.green, fontSize: 12),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    priceText,
                    style: TextStyle(
                      fontSize: widget.isOneWay ? 18 : 16,
                      fontWeight: FontWeight.bold,
                      color: widget.isOneWay
                          ? Colors.orange
                          : Colors.deepOrange,
                    ),
                  ),
                  if (!widget.isOneWay) const SizedBox(height: 2),
                  if (!widget.isOneWay)
                    Text(
                      '(Rs ${t['oneWayPrice']} x 2)',
                      style: const TextStyle(fontSize: 11, color: Colors.grey),
                    ),
                  const SizedBox(height: 5),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF005D67),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 8,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () => _selectSeats(t, price),
                    child: const Text(
                      'Select Seats',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _selectSeats(Map<String, dynamic> t, int totalPrice) {
    selectedSeats.clear();
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: Text(
                'Select Seats - ${t['name']}',
                style: const TextStyle(color: Color(0xFF005D67)),
              ),
              content: SizedBox(
                width: double.maxFinite,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Select Seats:',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Selected: ${selectedSeats.length}/${widget.passengerCount}',
                      style: TextStyle(
                        color: selectedSeats.length == widget.passengerCount
                            ? Colors.green
                            : Colors.orange,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: (t['availableSeats'] as List).map((s) {
                        bool sel = selectedSeats.contains(s);
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              if (sel)
                                selectedSeats.remove(s);
                              else if (selectedSeats.length <
                                  widget.passengerCount)
                                selectedSeats.add(s);
                            });
                          },
                          child: Container(
                            width: 50,
                            height: 50,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: sel
                                  ? const Color(0xFF005D67)
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: sel
                                    ? const Color(0xFF005D67)
                                    : Colors.blue,
                                width: 2,
                              ),
                            ),
                            child: Text(
                              s.toString(),
                              style: TextStyle(
                                color: sel ? Colors.white : Colors.black,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: selectedSeats.length == widget.passengerCount
                      ? () {
                          Navigator.pop(context);
                          _goToPayment(t, totalPrice);
                        }
                      : null,
                  child: const Text(
                    'Confirm, ',
                    style: TextStyle(color: Color.fromARGB(255, 6, 100, 91)),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _goToPayment(Map<String, dynamic> t, int totalPrice) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PaymentScreen(
          trainName: t['name'],
          trainNumber: t['number'],
          fromCity: widget.fromCity,
          toCity: widget.toCity,
          departureDate: widget.departureDate,
          passengerCount: widget.passengerCount,
          selectedClass: widget.selectedClass,
          isOneWay: widget.isOneWay,
          selectedSeats: selectedSeats,
          totalPrice: totalPrice,
          userEmail: widget.userEmail,
        ),
      ),
    );
  }
}
