
import 'package:flutter/material.dart';

void main() {
  runApp(const HariCricketAI());
}

const gold = Color(0xFFFFC857);
const navy = Color(0xFF080D18);
const panel = Color(0xFF151F32);

class HariCricketAI extends StatelessWidget {
  const HariCricketAI({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hari Cricket AI',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: navy,
        colorScheme: const ColorScheme.dark(
          primary: gold,
          surface: panel,
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int index = 0;
  bool hindi = true;

  final pages = const [
    'Home',
    'Live Scores',
    'AI Prediction',
    'Players',
    'Fantasy',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: navy,
        title: const Text(
          'HARI CRICKET AI',
          style: TextStyle(
            color: gold,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () => setState(() => hindi = !hindi),
            icon: const Icon(Icons.language, color: gold),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none, color: gold),
          ),
        ],
      ),
      body: index == 0
          ? homeContent()
          : otherContent(),
      bottomNavigationBar: NavigationBar(
        backgroundColor: panel,
        indicatorColor: gold.withOpacity(0.18),
        selectedIndex: index,
        onDestinationSelected: (value) {
          setState(() => index = value);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home, color: gold),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.sports_cricket),
            label: 'Scores',
          ),
          NavigationDestination(
            icon: Icon(Icons.auto_awesome),
            label: 'AI',
          ),
          NavigationDestination(
            icon: Icon(Icons.people_outline),
            label: 'Players',
          ),
          NavigationDestination(
            icon: Icon(Icons.emoji_events_outlined),
            label: 'Fantasy',
          ),
        ],
      ),
    );
  }

  Widget homeContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF263B62),
                  Color(0xFF111827),
                ],
              ),
              border: Border.all(color: gold.withOpacity(0.5)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'WELCOME TO',
                  style: TextStyle(color: gold, letterSpacing: 2),
                ),
                const SizedBox(height: 8),
                const Text(
                  'HARI CRICKET AI',
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  hindi
                      ? 'क्रिकेट की स्मार्ट दुनिया में आपका स्वागत है।'
                      : 'Welcome to the world of smart cricket.',
                  style: const TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 20),
                const Row(
                  children: [
                    Icon(Icons.auto_awesome, color: gold),
                    SizedBox(width: 8),
                    Text('SMART CRICKET ANALYSIS'),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 25),
          sectionTitle('CRICKET FEATURES'),
          const SizedBox(height: 12),
          featureCard(
            Icons.sports_cricket,
            'Live Cricket Scores',
            'लाइव स्कोर और मैच अपडेट',
            1,
          ),
          featureCard(
            Icons.auto_awesome,
            'AI Match Prediction',
            'AI से मैच का विश्लेषण',
            2,
          ),
          featureCard(
            Icons.person_search,
            'Player Performance',
            'खिलाड़ियों का प्रदर्शन',
            3,
          ),
          featureCard(
            Icons.emoji_events,
            'Fantasy Analysis',
            'Fantasy टीम विश्लेषण',
            4,
          ),
          const SizedBox(height: 22),
          sectionTitle('MATCH CENTRE'),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: panel,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Column(
              children: [
                Icon(Icons.sports_cricket, color: gold, size: 42),
                SizedBox(height: 10),
                Text(
                  'No Live Match Available',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 5),
                Text(
                  'Match updates will appear here.',
                  style: TextStyle(color: Colors.white54),
                ),
              ],
            ),
          ),
          const SizedBox(height: 25),
          const Center(
            child: Text(
              'POWERED BY HARI CRICKET AI',
              style: TextStyle(
                color: gold,
                letterSpacing: 1.5,
                fontSize: 11,
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: gold,
        fontSize: 17,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget featureCard(
    IconData icon,
    String title,
    String subtitle,
    int page,
  ) {
    return Card(
      color: panel,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: CircleAvatar(
          backgroundColor: gold.withOpacity(0.15),
          child: Icon(icon, color: gold),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(color: Colors.white60),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          color: gold,
          size: 16,
        ),
        onTap: () => setState(() => index = page),
      ),
    );
  }

  Widget otherContent() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.sports_cricket, color: gold, size: 65),
          const SizedBox(height: 15),
          Text(
            pages[index],
            style: const TextStyle(
              color: gold,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Coming Soon',
            style: TextStyle(color: Colors.white60),
          ),
        ],
      ),
    );
  }
}
