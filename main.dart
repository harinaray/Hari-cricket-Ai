import 'package:flutter/material.dart';

void main() => runApp(const HarinarayanApp());

const gold = Color(0xFFF3C969);
const navy = Color(0xFF0B1220);
const panel = Color(0xFF151F32);

class HarinarayanApp extends StatefulWidget {
  const HarinarayanApp({super.key});
  @override
  State<HarinarayanApp> createState() => _HarinarayanAppState();
}

class _HarinarayanAppState extends State<HarinarayanApp> {
  bool hindi = true;
  int index = 0;
  String t(String hi, String en) => hindi ? hi : en;

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(t: t, onNavigate: (i) => setState(() => index = i)),
      LivePage(t: t),
      PredictionPage(t: t),
      PlayersPage(t: t),
      DreamPage(t: t),
    ];
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Harinarayan Cricket AI',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: navy,
        colorScheme: ColorScheme.fromSeed(seedColor: gold, brightness: Brightness.dark),
        appBarTheme: const AppBarTheme(backgroundColor: navy, elevation: 0),
        cardTheme: CardThemeData(color: panel, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18))),
        inputDecorationTheme: InputDecorationTheme(
          filled: true, fillColor: panel,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
        ),
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Row(children: [Icon(Icons.sports_cricket, color: gold), SizedBox(width: 8), Text('HARINARAYAN ', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1)), Text('AI', style: TextStyle(color: gold, fontWeight: FontWeight.w900))]),
          actions: [TextButton(onPressed: () => setState(() => hindi = !hindi), child: Text(hindi ? 'EN' : 'हिंदी', style: const TextStyle(color: gold, fontWeight: FontWeight.bold))), const SizedBox(width: 8)],
        ),
        body: SafeArea(child: pages[index]),
        bottomNavigationBar: NavigationBar(
          backgroundColor: panel, indicatorColor: gold.withOpacity(.18), selectedIndex: index,
          onDestinationSelected: (i) => setState(() => index = i),
          destinations: [
            NavigationDestination(icon: const Icon(Icons.home_outlined), label: t('होम','Home')),
            NavigationDestination(icon: const Icon(Icons.scoreboard_outlined), label: t('स्कोर','Scores')),
            NavigationDestination(icon: const Icon(Icons.auto_awesome), label: t('AI अनुमान','AI')),
            NavigationDestination(icon: const Icon(Icons.person_outline), label: t('खिलाड़ी','Players')),
            NavigationDestination(icon: const Icon(Icons.groups_outlined), label: t('फैंटेसी','Fantasy')),
          ],
        ),
      ),
    );
  }
}

typedef Tr = String Function(String, String);

class HomePage extends StatelessWidget {
  final Tr t; final ValueChanged<int> onNavigate;
  const HomePage({super.key, required this.t, required this.onNavigate});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(16), children: [
    Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF1C3150), Color(0xFF111B2D)]), borderRadius: BorderRadius.circular(22), border: Border.all(color: gold.withOpacity(.3))), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('🏏  CRICKET INTELLIGENCE', style: TextStyle(color: gold, letterSpacing: 2, fontSize: 11, fontWeight: FontWeight.bold)), const SizedBox(height: 12),
      Text(t('क्रिकेट को समझें, बेहतर फैसला लें','Understand the game. Make informed decisions.'), style: const TextStyle(fontSize: 23, fontWeight: FontWeight.w800)), const SizedBox(height: 8),
      Text(t('लाइव स्कोर, खिलाड़ी डेटा और AI विश्लेषण एक जगह।','Live scores, player data and AI insights in one place.'), style: const TextStyle(color: Colors.white70)), const SizedBox(height: 18),
      FilledButton.icon(onPressed: () => onNavigate(2), icon: const Icon(Icons.auto_awesome), label: Text(t('मैच विश्लेषण शुरू करें','Start match analysis'))),
    ])),
    const SizedBox(height: 20), Text(t('मुख्य सुविधाएँ','KEY FEATURES'), style: const TextStyle(color: gold, fontWeight: FontWeight.bold, letterSpacing: 1)), const SizedBox(height: 10),
    FeatureTile(icon: Icons.scoreboard, title: t('लाइव स्कोर','Live scores'), subtitle: t('मैच स्कोर और कमेंट्री','Match scores and commentary'), onTap: () => onNavigate(1)),
    FeatureTile(icon: Icons.analytics, title: t('AI मैच अनुमान','AI match insights'), subtitle: t('टीम फॉर्म और जीत की संभावना','Team form and win probability'), onTap: () => onNavigate(2)),
    FeatureTile(icon: Icons.insights, title: t('खिलाड़ी प्रदर्शन','Player performance'), subtitle: t('फॉर्म और आँकड़े','Form and statistics'), onTap: () => onNavigate(3)),
    FeatureTile(icon: Icons.groups, title: t('फैंटेसी टीम रिसर्च','Fantasy team research'), subtitle: t('भूमिका और संतुलन विश्लेषण','Role and balance analysis'), onTap: () => onNavigate(4)),
    const SizedBox(height: 12), const NoticeBox(),
  ]);
}

class FeatureTile extends StatelessWidget {
  final IconData icon; final String title, subtitle; final VoidCallback onTap;
  const FeatureTile({super.key, required this.icon, required this.title, required this.subtitle, required this.onTap});
  @override Widget build(BuildContext context) => Card(child: ListTile(onTap: onTap, leading: Icon(icon, color: gold, size: 28), title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)), subtitle: Text(subtitle, style: const TextStyle(color: Colors.white60)), trailing: const Icon(Icons.chevron_right)));
}

class NoticeBox extends StatelessWidget {
  const NoticeBox({super.key});
  @override Widget build(BuildContext context) => Container(padding: const EdgeInsets.all(13), decoration: BoxDecoration(color: Colors.orange.withOpacity(.09), borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.orange.withOpacity(.3))), child: const Text('DEMO BUILD: Live scores, official player statistics and AI predictions are not connected yet. Do not use demo content for betting or financial decisions.', style: TextStyle(color: Colors.orangeAccent, fontSize: 12)));
}

class LivePage extends StatelessWidget {
  final Tr t; const LivePage({super.key, required this.t});
  @override Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(16), children: [Text(t('लाइव स्कोर सेंटर','LIVE SCORE CENTRE'), style: const TextStyle(color: gold, fontWeight: FontWeight.bold)), const SizedBox(height: 14), const NoticeBox(), const SizedBox(height: 14), Card(child: Padding(padding: const EdgeInsets.all(18), child: Column(children: [const Icon(Icons.sports_cricket, size: 42, color: gold), const SizedBox(height: 10), Text(t('अभी लाइव डेटा कनेक्ट नहीं है','Live data is not connected yet'), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17)), const SizedBox(height: 6), Text(t('API जोड़ने के बाद यहाँ मैच, स्कोर, ओवर और कमेंट्री दिखेगी।','After connecting a cricket API, matches, scores, overs and commentary will appear here.'), textAlign: TextAlign.center, style: const TextStyle(color: Colors.white60))])))]);
}

class PredictionPage extends StatefulWidget {
  final Tr t; const PredictionPage({super.key, required this.t});
  @override State<PredictionPage> createState() => _PredictionPageState();
}
class _PredictionPageState extends State<PredictionPage> {
  final teams = ['India','Australia','England','Pakistan','South Africa','New Zealand','Sri Lanka','Bangladesh','Afghanistan','West Indies'];
  String a = 'India', b = 'Australia', format = 'T20'; bool shown = false;
  @override Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(16), children: [
    Text(widget.t('AI मैच विश्लेषण','AI MATCH ANALYSIS'), style: const TextStyle(color: gold, fontWeight: FontWeight.bold)), const SizedBox(height: 14),
    DropdownButtonFormField<String>(value: a, decoration: InputDecoration(labelText: widget.t('टीम 1','Team 1')), items: teams.map((x)=>DropdownMenuItem(value:x,child:Text(x))).toList(), onChanged:(v){ if(v!=null) setState(() { a=v; shown=false; }); }), const SizedBox(height: 12),
    DropdownButtonFormField<String>(value: b, decoration: InputDecoration(labelText: widget.t('टीम 2','Team 2')), items: teams.where((x)=>x!=a).map((x)=>DropdownMenuItem(value:x,child:Text(x))).toList(), onChanged:(v){ if(v!=null) setState(() { b=v; shown=false; }); }), const SizedBox(height: 12),
    DropdownButtonFormField<String>(value: format, decoration: InputDecoration(labelText: widget.t('फॉर्मेट','Format')), items: ['T20','ODI','Test'].map((x)=>DropdownMenuItem(value:x,child:Text(x))).toList(), onChanged:(v){ if(v!=null) setState(() { format=v; shown=false; }); }), const SizedBox(height: 18),
    FilledButton.icon(onPressed: ()=>setState(()=>shown=true), icon: const Icon(Icons.auto_awesome), label: Text(widget.t('विश्लेषण तैयार करें','Generate analysis'))),
    if(shown) ...[const SizedBox(height: 16), Card(child: Padding(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('$a  vs  $b', style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold)), Text('$format • ${widget.t('डेमो चयन','Demo selection')}', style: const TextStyle(color: gold)), const SizedBox(height: 12), Text(widget.t('अभी वास्तविक जीत प्रतिशत नहीं दिया जा सकता क्योंकि लाइव आँकड़े और टीम फॉर्म API से जुड़े नहीं हैं।','A real win probability cannot be calculated until live statistics and team form are connected.')), const SizedBox(height: 10), const NoticeBox()])))]
  ]);
}

class PlayersPage extends StatelessWidget {
  final Tr t; const PlayersPage({super.key, required this.t});
  @override Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(16), children: [Text(t('खिलाड़ी प्रदर्शन','PLAYER PERFORMANCE'), style: const TextStyle(color: gold, fontWeight: FontWeight.bold)), const SizedBox(height: 12), ...['Virat Kohli','Rohit Sharma','Jasprit Bumrah','Hardik Pandya','Babar Azam','Steve Smith','Travis Head'].map((p)=>Card(child: ListTile(leading: const CircleAvatar(backgroundColor: Color(0xFF263751), child: Icon(Icons.person, color: gold)), title: Text(p), subtitle: Text(t('आँकड़े API कनेक्शन के बाद उपलब्ध होंगे','Stats available after API connection')), trailing: const Icon(Icons.chevron_right)))), const NoticeBox()]);
}

class DreamPage extends StatelessWidget {
  final Tr t; const DreamPage({super.key, required this.t});
  @override Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(16), children: [Text(t('फैंटेसी टीम रिसर्च','FANTASY TEAM RESEARCH'), style: const TextStyle(color: gold, fontWeight: FontWeight.bold)), const SizedBox(height: 12), Card(child: Padding(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(t('खिलाड़ी चयन में मदद','Player selection research'), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), const SizedBox(height: 10), ...[t('बल्लेबाज़ों की हालिया फॉर्म','Recent batter form'),t('ऑलराउंडर की भूमिका','All-rounder role'),t('गेंदबाज़ों का प्रदर्शन','Bowler performance'),t('विकेटकीपर विकल्प','Wicketkeeper options'),t('कप्तान और उप-कप्तान तुलना','Captain and vice-captain comparison')].map((x)=>Padding(padding: const EdgeInsets.symmetric(vertical: 7), child: Row(children:[const Icon(Icons.check_circle_outline, color: gold, size: 18), const SizedBox(width: 9), Expanded(child:Text(x))])))])), const SizedBox(height: 12), const NoticeBox()]);
}
