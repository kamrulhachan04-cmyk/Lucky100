import 'dart:math';
import 'package:flutter/material.dart';

void main() => runApp(const Lucky100App());

const gold = Color(0xFFFFD45C);
const emerald = Color(0xFF005B4F);
const panel = Color(0xFF073C36);
const bg = Color(0xFF031F1C);

class Lucky100App extends StatefulWidget {
  const Lucky100App({super.key});
  @override
  State<Lucky100App> createState() => _Lucky100AppState();
}

class _Lucky100AppState extends State<Lucky100App> {
  bool bn = true;
  int tab = 0;
  int coins = 1000;
  final history = <String>[];
  String tr(String a, String b) => bn ? a : b;
  void record(String s) => setState(() => history.insert(0, s));

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(tr: tr, coins: coins, onOpen: (p) => setState(() => tab = p)),
      OffersPage(tr: tr),
      WalletPage(tr: tr, coins: coins),
      StatsPage(tr: tr, history: history),
      ProfilePage(tr: tr, bn: bn, onLanguage: () => setState(() => bn = !bn)),
    ];
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lucky 100',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bg,
        colorScheme: ColorScheme.fromSeed(seedColor: gold, brightness: Brightness.dark),
        appBarTheme: const AppBarTheme(backgroundColor: emerald, foregroundColor: Colors.white),
        useMaterial3: true,
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('👑 Lucky 100', style: TextStyle(fontWeight: FontWeight.w900, color: gold)),
          actions: [
            IconButton(onPressed: () => setState(() => bn = !bn), icon: const Icon(Icons.language)),
            IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none)),
          ],
        ),
        body: pages[tab],
        bottomNavigationBar: NavigationBar(
          backgroundColor: const Color(0xFF064C43),
          indicatorColor: const Color(0xFF947126),
          selectedIndex: tab,
          onDestinationSelected: (v) => setState(() => tab = v),
          destinations: [
            NavigationDestination(icon: const Icon(Icons.home), label: tr('হোম', 'Home')),
            NavigationDestination(icon: const Icon(Icons.card_giftcard), label: tr('অফার', 'Offers')),
            NavigationDestination(icon: const Icon(Icons.account_balance_wallet), label: tr('ওয়ালেট', 'Wallet')),
            NavigationDestination(icon: const Icon(Icons.bar_chart), label: tr('পরিসংখ্যান', 'Stats')),
            NavigationDestination(icon: const Icon(Icons.person), label: tr('প্রোফাইল', 'Profile')),
          ],
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  final String Function(String, String) tr;
  final int coins;
  final ValueChanged<int> onOpen;
  const HomePage({super.key, required this.tr, required this.coins, required this.onOpen});

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(14),
    children: [
      Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [Color(0xFF08745D), Color(0xFF062E29)]),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: gold, width: 1.2),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(tr('স্বাগতম, Player!', 'Welcome, Player!'), style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(tr('ডেমো কয়েন ব্যালেন্স', 'Demo Coin Balance'), style: const TextStyle(color: Colors.white70)),
          Text('🪙 $coins', style: const TextStyle(fontSize: 32, color: gold, fontWeight: FontWeight.w900)),
          Text(tr('শুধু ভার্চুয়াল কয়েন • বাস্তব অর্থমূল্য নেই', 'Virtual coins only • No real-money value'), style: const TextStyle(fontSize: 11, color: Colors.white70)),
        ]),
      ),
      const SizedBox(height: 14),
      Container(
        height: 135,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: const LinearGradient(colors: [Color(0xFF123E77), Color(0xFF08745D), Color(0xFF39206D)]),
          border: Border.all(color: gold),
        ),
        child: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          const Text('🎁  👑  🪙', style: TextStyle(fontSize: 34)),
          Text(tr('Lucky 100-এ স্বাগতম', 'Welcome to Lucky 100'), style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: gold)),
          Text(tr('খেলো • শিখো • মজা করো', 'Play • Learn • Have Fun')),
        ])),
      ),
      const SizedBox(height: 18),
      Text(tr('গেম ক্যাটাগরি', 'Game Categories'), style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      const SizedBox(height: 10),
      GridView.count(
        crossAxisCount: 2, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 10, crossAxisSpacing: 10, childAspectRatio: 1.5,
        children: [
          _tile(context, '🎡', tr('লাকি স্পিন', 'Lucky Spin'), () => Navigator.push(context, MaterialPageRoute(builder: (_) => SpinPage(tr: tr)))),
          _tile(context, '🎁', tr('লাকি ড্র', 'Lucky Draw'), () => Navigator.push(context, MaterialPageRoute(builder: (_) => DrawPage(tr: tr)))),
          _tile(context, '⚔️', tr('ব্যাটল রুম', 'Battle Room'), () => Navigator.push(context, MaterialPageRoute(builder: (_) => BattlePage(tr: tr)))),
          _tile(context, '🏆', tr('লিডারবোর্ড', 'Leaderboard'), () => Navigator.push(context, MaterialPageRoute(builder: (_) => LeaderPage(tr: tr)))),
        ],
      ),
      const SizedBox(height: 16),
      Text(tr('জনপ্রিয় গেম', 'Popular Games'), style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      Row(children: [
        Expanded(child: _miniGame('🎲', 'Dice Fun')),
        const SizedBox(width: 8),
        Expanded(child: _miniGame('🧩', 'Puzzle Quest')),
        const SizedBox(width: 8),
        Expanded(child: _miniGame('🧠', 'Brain Play')),
      ]),
      const SizedBox(height: 14),
      Card(color: panel, child: ListTile(
        leading: const Icon(Icons.card_giftcard, color: gold),
        title: Text(tr('দৈনিক চ্যালেঞ্জ', 'Daily Challenge')),
        subtitle: Text(tr('আজকের ফ্রি চ্যালেঞ্জ দেখো', 'Explore today’s free challenge')),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => onOpen(1),
      )),
    ],
  );

  Widget _tile(BuildContext c, String emoji, String title, VoidCallback tap) => InkWell(
    onTap: tap,
    borderRadius: BorderRadius.circular(16),
    child: Container(
      decoration: BoxDecoration(
        color: panel, borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFB58C31), width: 1),
      ),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Text(emoji, style: const TextStyle(fontSize: 34)),
        const SizedBox(height: 5),
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: gold)),
      ]),
    ),
  );
  Widget _miniGame(String e, String name) => Container(
    padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 6),
    decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(14), border: Border.all(color: Colors.white12)),
    child: Column(children: [Text(e, style: const TextStyle(fontSize: 28)), Text(name, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12))]),
  );
}

class OffersPage extends StatelessWidget {
  final String Function(String, String) tr;
  const OffersPage({super.key, required this.tr});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(16), children: [
    Text(tr('অফার ও চ্যালেঞ্জ', 'Offers & Challenges'), style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
    const SizedBox(height: 12),
    _offer('🎯', tr('দৈনিক কুইজ', 'Daily Quiz'), tr('প্রতিদিন নতুন প্রশ্নের উত্তর দাও', 'Answer a new question every day')),
    _offer('🧩', tr('পাজল চ্যালেঞ্জ', 'Puzzle Challenge'), tr('মজার ধাঁধা সমাধান করো', 'Solve fun puzzles')),
    _offer('🌟', tr('লগইন স্ট্রিক', 'Login Streak'), tr('ডেমো ব্যাজ আনলক করো', 'Unlock demo badges')),
    const Padding(padding: EdgeInsets.only(top: 12), child: Text('No deposits, betting, cash prizes or cash-equivalent rewards.', style: TextStyle(color: Colors.white60))),
  ]);
  Widget _offer(String e, String title, String sub) => Card(color: panel, child: ListTile(leading: Text(e, style: const TextStyle(fontSize: 32)), title: Text(title), subtitle: Text(sub), trailing: const Icon(Icons.chevron_right)));
}

class WalletPage extends StatelessWidget {
  final String Function(String, String) tr;
  final int coins;
  const WalletPage({super.key, required this.tr, required this.coins});
  @override
  Widget build(BuildContext context) => Center(child: Padding(padding: const EdgeInsets.all(24), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
    const Icon(Icons.account_balance_wallet, size: 76, color: gold),
    Text(tr('ভার্চুয়াল ওয়ালেট', 'Virtual Wallet'), style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
    Text('🪙 $coins', style: const TextStyle(fontSize: 34, color: gold, fontWeight: FontWeight.bold)),
    Text(tr('এই কয়েন শুধু অ্যাপের ডেমোর জন্য। টাকা জমা বা উত্তোলন করা যায় না।', 'These coins are for demo use only. No deposits or withdrawals.'), textAlign: TextAlign.center, style: const TextStyle(color: Colors.white60)),
  ])));
}

class StatsPage extends StatelessWidget {
  final String Function(String, String) tr;
  final List<String> history;
  const StatsPage({super.key, required this.tr, required this.history});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(16), children: [
    Text(tr('পরিসংখ্যান ও ইতিহাস', 'Statistics & History'), style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
    const SizedBox(height: 12),
    if (history.isEmpty) Text(tr('এখনো কোনো গেম খেলা হয়নি।', 'No games played yet.')),
    ...history.map((s) => Card(color: panel, child: ListTile(leading: const Icon(Icons.history), title: Text(s)))),
  ]);
}

class ProfilePage extends StatelessWidget {
  final String Function(String, String) tr;
  final bool bn;
  final VoidCallback onLanguage;
  const ProfilePage({super.key, required this.tr, required this.bn, required this.onLanguage});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(16), children: [
    const CircleAvatar(radius: 42, backgroundColor: emerald, child: Icon(Icons.person, size: 48, color: gold)),
    const SizedBox(height: 10),
    const Center(child: Text('Lucky Player', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold))),
    const Center(child: Text('DEMO ACCOUNT • VIP 0', style: TextStyle(color: gold))),
    const SizedBox(height: 20),
    Card(color: panel, child: ListTile(leading: const Icon(Icons.language), title: Text(tr('ভাষা পরিবর্তন', 'Change Language')), subtitle: Text(bn ? 'বাংলা' : 'English'), onTap: onLanguage)),
    Card(color: panel, child: ListTile(leading: const Icon(Icons.support_agent), title: Text(tr('সাপোর্ট', 'Support')), subtitle: Text(tr('ডেমো সহায়তা', 'Demo help')))),
    Card(color: panel, child: ListTile(leading: const Icon(Icons.info_outline), title: Text(tr('অ্যাপ সম্পর্কে', 'About App')), subtitle: const Text('Lucky 100 Demo v1.1'))),
  ]);
}

class SpinPage extends StatefulWidget {
  final String Function(String, String) tr;
  const SpinPage({super.key, required this.tr});
  @override
  State<SpinPage> createState() => _SpinPageState();
}
class _SpinPageState extends State<SpinPage> {
  bool busy = false;
  int? result;
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: Text(widget.tr('লাকি স্পিন', 'Lucky Spin'))),
    body: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      const Text('🎡', style: TextStyle(fontSize: 110)),
      if (result != null) Text(widget.tr('ডেমো ফলাফল: $result কয়েন', 'Demo result: $result coins'), style: const TextStyle(fontSize: 22, color: gold)),
      const SizedBox(height: 18),
      FilledButton(onPressed: busy ? null : () async {
        setState(() { busy = true; result = null; });
        await Future.delayed(const Duration(milliseconds: 800));
        if (!mounted) return;
        setState(() { result = [5, 10, 20, 50][Random().nextInt(4)]; busy = false; });
      }, child: Text(busy ? '...' : 'SPIN')),
      const SizedBox(height: 12),
      Text(widget.tr('শুধু বিনোদনের জন্য ভার্চুয়াল ডেমো', 'Virtual demo for entertainment only')),
    ])));
}

class DrawPage extends StatelessWidget {
  final String Function(String, String) tr;
  const DrawPage({super.key, required this.tr});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: Text(tr('লাকি ড্র', 'Lucky Draw'))),
    body: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      const Text('🎁', style: TextStyle(fontSize: 90)),
      Text(tr('ফ্রি ডেমো ড্র', 'Free Demo Draw'), style: const TextStyle(fontSize: 24, color: gold)),
      Text(tr('১০০টি ভার্চুয়াল স্লটের নমুনা', 'Preview of 100 virtual slots')),
      const SizedBox(height: 14),
      FilledButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(tr('ডেমোতে যোগ দেওয়া হয়েছে', 'Joined demo')))), child: Text(tr('যোগ দাও', 'Join'))),
    ])));
}

class BattlePage extends StatelessWidget {
  final String Function(String, String) tr;
  const BattlePage({super.key, required this.tr});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: Text(tr('ব্যাটল রুম', 'Battle Room'))),
    body: Center(child: Padding(padding: const EdgeInsets.all(24), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      const Text('⚔️', style: TextStyle(fontSize: 90)),
      Text(tr('১০০ প্লেয়ারের রুম প্রিভিউ', '100 Player Room Preview'), style: const TextStyle(fontSize: 22, color: gold)),
      const SizedBox(height: 14),
      const LinearProgressIndicator(value: .37),
      const Text('37 / 100 demo seats'),
      const SizedBox(height: 10),
      Text(tr('লাইভ মাল্টিপ্লেয়ার চালু করতে সার্ভার, অথেনটিকেশন ও নিরাপদ ম্যাচমেকিং প্রয়োজন।', 'Live multiplayer needs a backend, authentication and secure matchmaking.'), textAlign: TextAlign.center),
    ]))));
}

class LeaderPage extends StatelessWidget {
  final String Function(String, String) tr;
  const LeaderPage({super.key, required this.tr});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: Text(tr('লিডারবোর্ড', 'Leaderboard'))),
    body: ListView(children: const [
      ListTile(leading: Text('🥇'), title: Text('Player One'), trailing: Text('1200 pts')),
      ListTile(leading: Text('🥈'), title: Text('Player Two'), trailing: Text('980 pts')),
      ListTile(leading: Text('🥉'), title: Text('Player Three'), trailing: Text('850 pts')),
      ListTile(leading: Icon(Icons.person), title: Text('You'), trailing: Text('0 pts')),
    ]));
}
