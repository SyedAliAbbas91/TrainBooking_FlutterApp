import 'package:flutter/material.dart';
import 'search_ticket.dart';
import 'chatbot_screen.dart';

class HomePage extends StatefulWidget {
  final String userEmail;
  const HomePage({super.key, required this.userEmail});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool isOneWay = true;
  String fromCity = "Lahore (LHR)";
  String toCity = "Karachi (KHI)";
  DateTime departureDate = DateTime.now();
  String selectedClass = "Economy";
  int passengerCount = 1;

  final List<String> cities = [
    "Lahore (LHR)",
    "Karachi (KHI)",
    "Islamabad (ISB)",
    "Rawalpindi (RWP)",
    "Faisalabad (FSD)",
    "Multan (MUX)",
    "Peshawar (PEW)",
    "Quetta (UET)",
    "Gujranwala (GRW)",
    "Sialkot (SKT)",
    "Bahawalpur (BHV)",
    "Sargodha (SRG)",
    "Sukkur (SKZ)",
    "Larkana (LRK)",
    "Hyderabad (HDD)",
    "Mardan (MKD)",
    "Mingora (MGR)",
    "Sheikhupura (SHP)",
    "Rahim Yar Khan (RYK)",
    "Jhang (JHG)",
  ];

  final List<String> classTypes = [
    "Economy",
    "AC Standard",
    "AC Business",
    "Sleeper",
    "First Class",
  ];

  final List<Map<String, dynamic>> trainReviews = [
    {
      'name': 'Ahmed Raza',
      'date': '1 day ago',
      'rating': 5,
      'comment':
          'بہترین سفر! ٹرین بالکل وقت پر تھی اور سروس شاندار تھی۔ دوبارہ ضرور سفر کروں گا۔',
      'train': 'Green Line Express',
    },
    {
      'name': 'Fatima Khan',
      'date': '2 days ago',
      'rating': 4,
      'comment':
          'اچھا تجربہ رہا۔ AC اچھی طرح کام کر رہا تھا۔ کھانے میں بہتری کی گنجائش ہے۔',
      'train': 'Karakoram Express',
    },
    {
      'name': 'Javed Iqbal',
      'date': '2 days ago',
      'rating': 4,
      'comment': 'بکنگ پراسیس بہت آسان تھا۔ سفری تجربہ تسلی بخش رہا۔',
      'train': 'Lahore Express',
    },
    {
      'name': 'Sara Ali',
      'date': '3 days ago',
      'rating': 5,
      'comment':
          'Very comfortable seats and friendly staff. دوبارہ سفر کرنا چاہوں گی۔',
      'train': 'Shalimar Express',
    },
    {
      'name': 'Hassan Siddiqui',
      'date': '4 days ago',
      'rating': 3,
      'comment': 'Train was late but overall experience was fine.',
      'train': 'Awam Express',
    },
    {
      'name': 'Ayesha Khan',
      'date': '5 days ago',
      'rating': 4,
      'comment': 'AC worked perfectly. کھانے کا معیار اچھا تھا۔',
      'train': 'Tezgam Express',
    },
    {
      'name': 'Bilal Ahmed',
      'date': '1 week ago',
      'rating': 5,
      'comment': 'Amazing journey, punctual and clean trains.',
      'train': 'Green Line Express',
    },
    {
      'name': 'Nida Shah',
      'date': '1 week ago',
      'rating': 4,
      'comment': 'Friendly staff and easy booking process.',
      'train': 'Karakoram Express',
    },
    {
      'name': 'Omar Farooq',
      'date': '1 week ago',
      'rating': 3,
      'comment': 'Train was comfortable but food was not up to mark.',
      'train': 'Lahore Express',
    },
    {
      'name': 'Zara Ali',
      'date': '2 weeks ago',
      'rating': 5,
      'comment': 'بہت آرام دہ سفر، تمام سہولیات بہترین تھیں۔',
      'train': 'Shalimar Express',
    },
    {
      'name': 'Usman Malik',
      'date': '2 weeks ago',
      'rating': 4,
      'comment': 'Seats were spacious and clean. Good experience.',
      'train': 'Awam Express',
    },
    {
      'name': 'Iqra Khan',
      'date': '2 weeks ago',
      'rating': 5,
      'comment': 'Service was excellent! دوبارہ ضرور استعمال کروں گی۔',
      'train': 'Tezgam Express',
    },
    {
      'name': 'Fawad Khan',
      'date': '3 weeks ago',
      'rating': 4,
      'comment': 'Train timing was perfect. سروس کافی اچھی تھی۔',
      'train': 'Green Line Express',
    },
    {
      'name': 'Sana Iqbal',
      'date': '3 weeks ago',
      'rating': 3,
      'comment': 'Some delays but staff was helpful.',
      'train': 'Karakoram Express',
    },
    {
      'name': 'Ali Raza',
      'date': '1 month ago',
      'rating': 5,
      'comment': 'بہترین تجربہ! ہر چیز صاف ستھری تھی۔',
      'train': 'Lahore Express',
    },
    {
      'name': 'Hina Malik',
      'date': '1 month ago',
      'rating': 4,
      'comment': 'Comfortable journey, AC and seats were good.',
      'train': 'Shalimar Express',
    },
    {
      'name': 'Mohsin Ali',
      'date': '1 month ago',
      'rating': 4,
      'comment': 'Booking process was easy. دوبارہ بھی استعمال کروں گا۔',
      'train': 'Awam Express',
    },
    {
      'name': 'Zoya Ahmed',
      'date': '1 month ago',
      'rating': 5,
      'comment': 'Excellent staff and service. ٹرین بالکل وقت پر پہنچی۔',
      'train': 'Tezgam Express',
    },
    {
      'name': 'Rizwan Khan',
      'date': '6 weeks ago',
      'rating': 4,
      'comment': 'Overall good journey, کچھ دیر ہوئی مگر مسئلہ نہیں تھا۔',
      'train': 'Green Line Express',
    },
    {
      'name': 'Maryam Shah',
      'date': '6 weeks ago',
      'rating': 5,
      'comment': 'Amazing experience! Highly recommend this train.',
      'train': 'Karakoram Express',
    },
  ];

  Future<void> _selectDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: departureDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2026, 12, 31),
    );
    if (picked != null) setState(() => departureDate = picked);
  }

  Widget buildDropdown(
    String label,
    String value,
    List<String> items,
    Function(String?) onChange,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 5),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey[300]!),
            borderRadius: BorderRadius.circular(8),
          ),
          child: DropdownButton<String>(
            value: value,
            isExpanded: true,
            underline: const SizedBox(),
            items: items
                .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                .toList(),
            onChanged: onChange,
          ),
        ),
        const SizedBox(height: 15),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => ChatScreen()),
        ),
        backgroundColor: const Color(0xFF005D67),
        child: const Icon(Icons.chat, color: Colors.white, size: 28),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              color: const Color(0xFF005D67),
              child: Column(
                children: [
                  const SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 13, 141, 145),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.train,
                          color: Color.fromARGB(255, 230, 232, 234),
                          size: 30,
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            widget.userEmail,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                            ),
                          ),
                          const Text(
                            'Welcome back!',
                            style: TextStyle(color: Colors.white, fontSize: 12),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Welcome! to Pakistan Railways',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text(
                    "Let's Book Your Next Trip!",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),

            // Booking Form
            Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Trip Type
                  Row(
                    children: [
                      buildTripType(
                        'One Way',
                        isOneWay,
                        () => setState(() => isOneWay = true),
                      ),
                      buildTripType(
                        'Round Trip',
                        !isOneWay,
                        () => setState(() => isOneWay = false),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  buildDropdown(
                    'From',
                    fromCity,
                    cities,
                    (v) => setState(() => fromCity = v!),
                  ),
                  buildDropdown(
                    'To',
                    toCity,
                    cities,
                    (v) => setState(() => toCity = v!),
                  ),
                  // Date Picker
                  Text(
                    'Departure Date',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 5),
                  GestureDetector(
                    onTap: () => _selectDate(context),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey[300]!),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '${departureDate.day}/${departureDate.month}/${departureDate.year}',
                          ),
                          const Icon(
                            Icons.calendar_month,
                            color: Color(0xFF005D67),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  buildDropdown(
                    'Class',
                    selectedClass,
                    classTypes,
                    (v) => setState(() => selectedClass = v!),
                  ),
                  // Passenger Count
                  Text(
                    'Passengers',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          if (passengerCount > 1)
                            setState(() => passengerCount--);
                        },
                        icon: const Icon(
                          Icons.remove_circle_outline,
                          color: Color(0xFF0066B3),
                        ),
                      ),
                      Text(
                        '$passengerCount',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          if (passengerCount < 10)
                            setState(() => passengerCount++);
                        },
                        icon: const Icon(
                          Icons.add_circle_outline,
                          color: Color(0xFF0066B3),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  // Search Ticket Button
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF005D67),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => SearchResultsScreen(
                            fromCity: fromCity,
                            toCity: toCity,
                            departureDate: departureDate,
                            passengerCount: passengerCount,
                            selectedClass: selectedClass,
                            isOneWay: isOneWay,
                            userEmail: widget.userEmail,
                          ),
                        ),
                      ),
                      child: const Text(
                        'Search Ticket',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 25),
                  const Text(
                    'Passenger Reviews',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: trainReviews.length,
                    itemBuilder: (context, index) {
                      final r = trainReviews[index];
                      return Container(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey[300]!),
                          borderRadius: BorderRadius.circular(8),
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
                                      r['name'],
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      r['train'],
                                      style: const TextStyle(
                                        color: Colors.blue,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.green[50],
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Row(
                                    children: [
                                      const Icon(
                                        Icons.star,
                                        color: Colors.orange,
                                        size: 16,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        '${r['rating']}.0',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.green,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Text(r['comment']),
                            const SizedBox(height: 10),
                            Text(
                              r['date'],
                              style: TextStyle(
                                color: Colors.grey[600],
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Expanded buildTripType(String text, bool active, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: active ? const Color(0xFF005D67) : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Center(
            child: Text(
              text,
              style: TextStyle(
                color: active ? Colors.white : Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
