import 'package:flutter/material.dart';
import 'room_chat.dart';

void main() => runApp(MiliteApp());

class MiliteApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.purple),
      home: LoginPage(),
    );
  }
}

// ============ HALAMAN LOGIN UTAMA ============
class LoginPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF6A1B9A),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("MILITE", style: TextStyle(color: Colors.white, fontSize: 48, fontWeight: FontWeight.bold)),
              Text("Live • Chat • Gift", style: TextStyle(color: Colors.white70, fontSize: 16)),
              SizedBox(height: 40),
              _btn(context, "Lanjutkan dengan No HP", Icons.phone, Colors.green, PhoneLoginPage()),
              _btn(context, "Lanjutkan dengan Gmail", Icons.email, Colors.red, GmailLoginPage()),
              _btn(context, "Lanjutkan dengan Facebook", Icons.facebook, Color(0xFF1877F2), FacebookLoginPage()),
              _btn(context, "Lanjutkan dengan WhatsApp", Icons.chat, Colors.teal, PhoneLoginPage()),
              _btn(context, "Lanjutkan dengan TikTok", Icons.music_note, Colors.black, PhoneLoginPage()),
              _btn(context, "Lanjutkan dengan Apple", Icons.apple, Colors.black87, PhoneLoginPage()),
              _btn(context, "Lanjutkan dengan Email", Icons.mail, Colors.grey, EmailLoginPage()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _btn(BuildContext ctx, String text, IconData icon, Color color, Widget page) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 12),
      child: ElevatedButton.icon(
        icon: Icon(icon, color: Colors.white),
        label: Text(text, style: TextStyle(color: Colors.white)),
        style: ElevatedButton.styleFrom(backgroundColor: color, padding: EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
        onPressed: () => Navigator.push(ctx, MaterialPageRoute(builder: (_) => page)),
      ),
    );
  }
}

// ============ 1. LOGIN NO HP ============
class PhoneLoginPage extends StatefulWidget {
  @override
  _PhoneLoginPageState createState() => _PhoneLoginPageState();
}
class _PhoneLoginPageState extends State<PhoneLoginPage> {
  TextEditingController hp = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login dengan No HP"), backgroundColor: Colors.purple),
      body: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Masukkan Nomor HP", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 16),
            TextField(controller: hp, keyboardType: TextInputType.phone, decoration: InputDecoration(prefixText: "+62 ", hintText: "812-3456-7890", border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)))),
            SizedBox(height: 16),
            SizedBox(width: double.infinity, child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.purple, padding: EdgeInsets.symmetric(vertical: 14)),
              onPressed: () {
                if (hp.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Isi nomor HP dulu!")));
                  return;
                }
                Navigator.push(context, MaterialPageRoute(builder: (_) => OtpPage(nomor: hp.text)));
              },
              child: Text("Kirim Kode OTP", style: TextStyle(color: Colors.white)),
            )),
            SizedBox(height: 12),
            Text("Kode OTP akan dikirim ke +62 ${hp.text} via SMS", style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}

class OtpPage extends StatelessWidget {
  final String nomor;
  OtpPage({required this.nomor});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Verifikasi OTP"), backgroundColor: Colors.purple),
      body: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          children: [
            Text("Kode dikirim ke +62 $nomor", style: TextStyle(fontSize: 16)),
            SizedBox(height: 20),
            TextField(keyboardType: TextInputType.number, maxLength: 6, textAlign: TextAlign.center, style: TextStyle(fontSize: 24, letterSpacing: 8), decoration: InputDecoration(hintText: "123456", border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)))),
            SizedBox(height: 20),
            SizedBox(width: double.infinity, child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.purple, padding: EdgeInsets.symmetric(vertical: 14)),
              onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HomePage())),
              child: Text("Verifikasi & Masuk", style: TextStyle(color: Colors.white)),
            )),
          ],
        ),
      ),
    );
  }
}

// ============ 2. LOGIN GMAIL ============
class GmailLoginPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    List<String> emails = ["kamu@gmail.com", "akun.kedua@gmail.com"];
    return Scaffold(
      appBar: AppBar(title: Text("Pilih Akun Google"), backgroundColor: Colors.white, foregroundColor: Colors.black, elevation: 1),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [Text("G", style: TextStyle(fontSize: 32, color: Colors.red, fontWeight: FontWeight.bold)), SizedBox(width: 8), Text("Masuk dengan Google", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))]),
            SizedBox(height: 8),
            Text("Untuk melanjutkan ke MILITE", style: TextStyle(color: Colors.grey)),
            SizedBox(height: 20),
            ...emails.map((e) => Card(child: ListTile(
              leading: CircleAvatar(child: Text(e[0].toUpperCase()), backgroundColor: Colors.purple, foregroundColor: Colors.white),
              title: Text(e),
              subtitle: Text("Akun Google"),
              onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HomePage())),
            ))),
            Card(child: ListTile(leading: Icon(Icons.add), title: Text("Gunakan akun lain"), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => EmailLoginPage())))),
          ],
        ),
      ),
    );
  }
}

// ============ 3. LOGIN FACEBOOK ============
class FacebookLoginPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF0F2F5),
      appBar: AppBar(title: Text("Facebook"), backgroundColor: Color(0xFF1877F2)),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24),
        child: Column(
          children: [
            SizedBox(height: 20),
            Text("facebook", style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Color(0xFF1877F2))),
            SizedBox(height: 24),
            TextField(decoration: InputDecoration(hintText: "Nomor HP atau Email FB", filled: true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)))),
            SizedBox(height: 12),
            TextField(obscureText: true, decoration: InputDecoration(hintText: "Kata Sandi Facebook", filled: true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)))),
            SizedBox(height: 16),
            SizedBox(width: double.infinity, child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF1877F2), padding: EdgeInsets.symmetric(vertical: 14)),
              onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HomePage())),
              child: Text("Masuk", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            )),
            SizedBox(height: 12),
            Text("Lupa kata sandi?", style: TextStyle(color: Color(0xFF1877F2))),
            Divider(height: 40),
            ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.green, padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12)), onPressed: () {}, child: Text("Buat Akun Baru", style: TextStyle(color: Colors.white))),
          ],
        ),
      ),
    );
  }
}

// ============ 4. LOGIN EMAIL ============
class EmailLoginPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login dengan Email"), backgroundColor: Colors.purple),
      body: Padding(
        padding: EdgeInsets.all(24),
        child: Column(children: [
          TextField(decoration: InputDecoration(labelText: "Email", border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)))),
          SizedBox(height: 12),
          TextField(obscureText: true, decoration: InputDecoration(labelText: "Password", border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)))),
          SizedBox(height: 20),
          SizedBox(width: double.infinity, child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.purple, padding: EdgeInsets.symmetric(vertical: 14)), onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HomePage())), child: Text("Masuk", style: TextStyle(color: Colors.white)))),
          SizedBox(height: 12),
          TextButton(onPressed: () {}, child: Text("Belum punya akun? Daftar di sini")),
        ]),
      ),
    );
  }
}

// ============ HOME SEMENTARA (ROOM LAMA) ============
 class HomePage extends StatefulWidget {
  @override
      State<HomePage> createState() => _HomePageState();
    }
 class _HomePageState extends State<HomePage> {
  int diamond = 1250;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("MILITE - Lv.1"), backgroundColor: Colors.purple, actions: [Padding(padding: EdgeInsets.all(16), child: Text("💎 $diamond"))]),
      body: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Text("Berhasil Login! 🎉", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        SizedBox(height: 20),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.purple, padding: EdgeInsets.symmetric(horizontal: 40, vertical: 16)),
          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => RoomChatPage())),
          child: Text("MASUK ROOM OBROLAN 🔥", style: TextStyle(color: Colors.white, fontSize: 16)),
        ),
      ])),
    );
  }
  }
