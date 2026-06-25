import 'package:flutter/material.dart';

// ----------------- Chat Screen -----------------
class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  List<Map<String, String>> messages = [];
  bool waitingForSelection = false;

  final Map<String, Map<String, String>> trains = {
    'awam express': {
      'name': 'Awam Express',
      'rating': '4.2/5',
      'route': 'Karachi to Peshawar',
      'speed': '90-110 km/h',
      'facilities': 'Economy, AC Standard, AC Business',
      'journey_time': 'Approximately 24 hours',
      'frequency': 'Daily',
      'info':
          'Awam Express is one of Pakistan\'s most popular passenger trains, connecting Karachi to Peshawar via major cities. Known for its affordable fares and reliable service, it covers a distance of over 1,500 km. The train offers various classes including Economy, AC Standard, and AC Business. It has dining car facilities, comfortable seating, and is preferred by budget-conscious travelers for long-distance journeys.',
    },
    'tezgam express': {
      'name': 'Tezgam Express',
      'rating': '4.5/5',
      'route': 'Karachi to Rawalpindi',
      'speed': '100-120 km/h',
      'facilities': 'AC Lower, AC Business, AC Parlor, Dining Car',
      'journey_time': 'Approximately 22 hours',
      'frequency': 'Daily',
      'info':
          'Tezgam Express is one of Pakistan Railways\' premium trains operating between Karachi and Rawalpindi. Introduced in 1962, it\'s known for its speed and comfort. The train features modern coaches, air-conditioned compartments, and a well-maintained dining car. It stops at major stations including Hyderabad, Rohri, Lahore, and Jhelum. Tezgam is considered one of the fastest trains in Pakistan, covering the 1,386 km route efficiently.',
    },
    'pak express': {
      'name': 'Pak Express',
      'rating': '4.0/5',
      'route': 'Karachi to Lahore',
      'speed': '85-100 km/h',
      'facilities': 'Economy, AC Standard, AC Business',
      'journey_time': 'Approximately 18 hours',
      'frequency': 'Daily',
      'info':
          'Pak Express operates between Karachi and Lahore, two of Pakistan\'s largest cities. This train is popular for business travelers and families visiting relatives. It offers comfortable seating, basic amenities, and reliable timing. The train passes through Sindh and Punjab provinces, offering views of rural Pakistan. It has both economy and air-conditioned classes, making it suitable for different budget ranges.',
    },
    'greenline express': {
      'name': 'GreenLine Express',
      'rating': '4.7/5',
      'route': 'Karachi to Islamabad',
      'speed': '110-130 km/h',
      'facilities': 'Business Class, Parlor Car, WiFi, Entertainment System',
      'journey_time': 'Approximately 16 hours',
      'frequency': '6 days a week',
      'info':
          'GreenLine Express is Pakistan\'s most luxurious train, offering premium services between Karachi and Islamabad. Launched in 2015, it features state-of-the-art coaches with modern amenities including WiFi, individual entertainment systems, and comfortable sleeper berths. The train has a dining car serving quality meals and snacks. With limited stops and higher speed, it provides the fastest rail connection between these major cities. Ticket prices are higher but include all amenities.',
    },
    'karakoram express': {
      'name': 'Karakoram Express',
      'rating': '4.3/5',
      'route': 'Karachi to Lahore',
      'speed': '90-105 km/h',
      'facilities': 'AC Standard, AC Business, Economy',
      'journey_time': 'Approximately 17 hours',
      'frequency': 'Daily',
      'info':
          'Karakoram Express connects Karachi to Lahore and is named after the famous Karakoram mountain range. This train is known for its punctuality and cleanliness. It offers comfortable journey with air-conditioned coaches and economy class options. The train is popular among tourists heading to northern areas as it connects to buses for Gilgit-Baltistan. It features improved seating arrangements and basic dining facilities.',
    },
    'shalimar express': {
      'name': 'Shalimar Express',
      'rating': '4.1/5',
      'route': 'Lahore to Karachi',
      'speed': '95-110 km/h',
      'facilities': 'AC Standard, AC Business, Dining Car',
      'journey_time': 'Approximately 17 hours',
      'frequency': 'Daily',
      'info':
          'Shalimar Express operates between Lahore and Karachi, named after the famous Shalimar Gardens in Lahore. This train is known for its consistent service and comfortable travel experience. It offers air-conditioned compartments with sleeping berths and a dining car. The train passes through important agricultural and industrial regions of Punjab and Sindh. It\'s preferred by families and elderly passengers due to its smooth ride and reliable schedule.',
    },
  };

  @override
  void initState() {
    super.initState();
    // Show initial greeting
    messages.add({
      'role': 'bot',
      'content':
          "🤖 Hello! I want to help you book a ticket. Here are some of the best trains available:\n${trains.keys.join(', ')}\n\nPlease type the train name you want to know more about.",
    });
  }

  void sendMessage(String text) {
    setState(() {
      messages.add({'role': 'user', 'content': text});
      messages.add({'role': 'bot', 'content': 'typing...'});
    });
    _controller.clear();

    Future.delayed(Duration(seconds: 3), () {
      setState(() {
        messages.removeWhere((msg) => msg['content'] == 'typing...');

        // Show train info if valid train name
        String reply;
        if (trains.containsKey(text.toLowerCase().trim())) {
          final train = trains[text.toLowerCase().trim()]!;
          reply =
              "🚂 Train: ${train['name']}\n⭐ Rating: ${train['rating']}\n📍 Route: ${train['route']}\n⚡ Speed: ${train['speed']}\n⏱️ Journey Time: ${train['journey_time']}\n📅 Frequency: ${train['frequency']}\n🛋️ Facilities: ${train['facilities']}\n📝 Info: ${train['info']}";
        } else {
          // Guide user to select correct train
          reply =
              "🤖 Please select a train from the available list:\n${trains.keys.join(', ')}";
        }

        messages.add({'role': 'bot', 'content': reply});
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 6, 109, 99),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back),
          color: Colors.white,
        ),
        title: Text(
          'Pakistan Railways Chatbot',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final msg = messages[index];
                return Container(
                  padding: EdgeInsets.all(8),
                  alignment: msg['role'] == 'user'
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: msg['role'] == 'user'
                          ? Colors.blue[200]
                          : Colors.green[200],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(msg['content']!),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: EdgeInsets.all(8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: 'Type train name...',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                SizedBox(width: 8),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(
                      255,
                      5,
                      118,
                      107,
                    ), // button background
                    foregroundColor: Colors.white, // icon/text color
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {
                    if (_controller.text.trim().isNotEmpty) {
                      sendMessage(_controller.text.trim());
                    }
                  },
                  child: Icon(Icons.send),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
