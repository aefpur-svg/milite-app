import 'package:flutter/material.dart';
void main() => runApp(MiliteApp());
class MiliteApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: LoginPage());
  }
}
class LoginPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF7C3AED),
      body: Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text("MILITE", style: TextStyle(fontSize: 52, fontWeight: FontWeight.bold, color: Colors.white)),
          Text("Live Voice Room", style: TextStyle(color: Colors.white70)),
          SizedBox(height: 30),
          btn(context, "Continue with Google / Gmail"),
          btn(context, "Continue with Facebook"),
          btn(context, "Continue with WhatsApp Number"),
          btn(context, "Continue with TikTok"),
          btn(context, "Continue with Apple"),
          btn(context, "Continue with Email"),
        ]),
      ),
    );
  }
  Widget btn(BuildContext context, String t) {
    return Container(margin: EdgeInsets.all(6), width: 300, child: ElevatedButton(onPressed: () { Navigator.push(context, MaterialPageRoute(builder: (_) => HomePage())); }, child: Text(t)));
  }
}
class HomePage extends StatefulWidget { @override _HomePageState createState() => _HomePageState(); }
class _HomePageState extends State<HomePage> {
  int diamond = 1250;
  List<String> emot1 = ["❤️","😭","👍","😡","😴","🤨","🎶"];
  List<String> gift1 = ["👍","❤️","👏","⭐","😘","😂","😭","😡","😱","🔥"];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("MILITE - Lv.1"), backgroundColor: Color(0xFF7C3AED), actions: [Center(child: Padding(padding: EdgeInsets.all(8), child: Text("💎 $diamond")))]),
      body: Column(children: [
        Padding(padding: EdgeInsets.all(12), child: Text("🔴 LIVE - Chill Vibes - Host No.1 Ava 👑 - 2.4K nonton", style: TextStyle(fontWeight: FontWeight.bold))),
        Padding(padding: EdgeInsets.all(8), child: Text("EMOT LEVEL 1")),
        Wrap(children: emot1.map((e) => Padding(padding: EdgeInsets.all(6), child: Text(e, style: TextStyle(fontSize: 32)))).toList()),
        Padding(padding: EdgeInsets.all(8), child: Text("GIFT 1 DIAMOND - Pencet buat kirim")),
        Wrap(children: gift1.map((g) => GestureDetector(onTap: () { setState(() { if (diamond >= 1) diamond -= 1; }); }, child: Padding(padding: EdgeInsets.all(6), child: Text(g, style: TextStyle(fontSize: 28))))).toList()),
      ]),
    );
  }
}
