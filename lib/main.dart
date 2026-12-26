import 'package:flutter/material.dart';
void main() { runApp(MyApp()); }
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: LoginPage());
  }
}
class LoginPage extends StatefulWidget {
  @override
  State<LoginPage> createState() => _LoginPageState();
}
class _LoginPageState extends State<LoginPage> {
  final namaC = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF6F0FF),
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20),
          child: Column(children: [
            CircleAvatar(radius: 45, backgroundColor: Colors.purple, child: Icon(Icons.mic, size: 50, color: Colors.white)),
            SizedBox(height: 12),
            Text("MILKSHAKE", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.purple)),
            Text("Main Bareng • Ngobrol • Mabar", style: TextStyle(color: Colors.grey)),
            SizedBox(height: 25),
            TextField(controller: namaC, decoration: InputDecoration(labelText: "Nama Kamu", border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)), prefixIcon: Icon(Icons.person), filled: true, fillColor: Colors.white)),
            SizedBox(height: 20),
            Text("Masuk Dengan:", style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 12),
            SizedBox(width: double.infinity, child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.white, padding: EdgeInsets.all(14)), onPressed: () => _masuk(context), child: Text("G  Lanjutkan dengan Gmail", style: TextStyle(color: Colors.black)))),
            SizedBox(height: 10),
            SizedBox(width: double.infinity, child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.green, padding: EdgeInsets.all(14)), onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => HpLoginPage(nama: namaC.text))), child: Text("📱  Lanjutkan dengan No HP", style: TextStyle(color: Colors.white)))),
            SizedBox(height: 10),
            SizedBox(width: double.infinity, child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF1877F2), padding: EdgeInsets.all(14)), onPressed: () => _masuk(context), child: Text("f  Lanjutkan dengan Facebook", style: TextStyle(color: Colors.white)))),
            SizedBox(height: 15),
            TextButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DaftarPage())), child: Text("Belum punya akun? Daftar Akun Baru")),
          ]),
        ),
      ),
    );
  }
  void _masuk(BuildContext context) {
    String n = namaC.text.isEmpty ? "Kamu" : namaC.text;
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => MainPage(nama: n)));
  }
}
class HpLoginPage extends StatefulWidget {
  final String nama;
  HpLoginPage({required this.nama});
  @override
  State<HpLoginPage> createState() => _HpLoginPageState();
}
class _HpLoginPageState extends State<HpLoginPage> {
  final hpC = TextEditingController();
  final otpC = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login No HP"), backgroundColor: Colors.purple),
      body: Padding(padding: EdgeInsets.all(20), child: Column(children: [
        TextField(controller: hpC, keyboardType: TextInputType.phone, decoration: InputDecoration(labelText: "No HP (08xx...)", border: OutlineInputBorder(), prefixText: "+62 ")),
        SizedBox(height: 12),
        TextField(controller: otpC, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: "Kode OTP (Isi 1234)", border: OutlineInputBorder())),
        SizedBox(height: 20),
        SizedBox(width: double.infinity, child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.purple, padding: EdgeInsets.all(15)), onPressed: () {
          String n = widget.nama.isEmpty ? "Kamu" : widget.nama;
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => MainPage(nama: n)));
        }, child: Text("MASUK", style: TextStyle(color: Colors.white)))),
      ])),
    );
  }
}
class DaftarPage extends StatefulWidget {
  @override
  State<DaftarPage> createState() => _DaftarPageState();
}
class _DaftarPageState extends State<DaftarPage> {
  final namaC = TextEditingController();
  final emailC = TextEditingController();
  final hpC = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Daftar Akun Baru"), backgroundColor: Colors.purple),
      body: SingleChildScrollView(padding: EdgeInsets.all(20), child: Column(children: [
        Text("Daftar pake Gmail / HP / FB, akun nyambung semua", style: TextStyle(color: Colors.grey)),
        SizedBox(height: 16),
        TextField(controller: namaC, decoration: InputDecoration(labelText: "Nama Kamu", border: OutlineInputBorder())),
        SizedBox(height: 12),
        TextField(controller: emailC, decoration: InputDecoration(labelText: "Email Gmail", border: OutlineInputBorder(), prefixIcon: Icon(Icons.email))),
        SizedBox(height: 12),
        TextField(controller: hpC, decoration: InputDecoration(labelText: "No HP", border: OutlineInputBorder(), prefixIcon: Icon(Icons.phone))),
        SizedBox(height: 20),
        SizedBox(width: double.infinity, child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.purple, padding: EdgeInsets.all(15)), onPressed: () {
          String n = namaC.text.isEmpty ? "Kamu" : namaC.text;
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => MainPage(nama: n)));
        }, child: Text("DAFTAR & MASUK", style: TextStyle(color: Colors.white)))),
      ])),
    );
  }
}
class MainPage extends StatefulWidget {
  final String nama;
  MainPage({required this.nama});
  @override
  State<MainPage> createState() => _MainPageState();
}
class _MainPageState extends State<MainPage> {
  int idx = 0;
  @override
  Widget build(BuildContext context) {
    List<Widget> pages = [Home(nama: widget.nama), PestaPage(nama: widget.nama), Center(child: Text("Buat Room")), PesanPage(), Profil(nama: widget.nama)];
    return Scaffold(
      body: pages[idx],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: idx,
        onTap: (i) {
          if (i == 2) { Navigator.push(context, MaterialPageRoute(builder: (_) => Room(nama: widget.nama))); return; }
          setState(() => idx = i);
        },
        selectedItemColor: Colors.purple,
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Beranda"),
          BottomNavigationBarItem(icon: Icon(Icons.mic), label: "Pesta"),
          BottomNavigationBarItem(icon: Container(decoration: BoxDecoration(color: Colors.purple, shape: BoxShape.circle), padding: EdgeInsets.all(8), child: Icon(Icons.add, color: Colors.white)), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.chat_bubble), label: "Pesan"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Saya"),
        ],
      ),
    );
  }
}
class Home extends StatelessWidget {
  final String nama;
  Home({required this.nama});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("MILKSHAKE", style: TextStyle(fontWeight: FontWeight.bold)), backgroundColor: Colors.purple),
      body: ListView(padding: EdgeInsets.all(12), children: [
        Container(height: 140, decoration: BoxDecoration(color: Colors.purple, borderRadius: BorderRadius.circular(16)), child: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text("🎉 HAPPY CHRISTMAS 🎉", style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
          Text("Halo, $nama! Mabar Yuk!", style: TextStyle(color: Colors.white)),
          SizedBox(height: 8),
          ElevatedButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => Room(nama: nama))), child: Text("MASUK ROOM")),
        ]))),
        SizedBox(height: 12),
        Text("Main Bareng", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        SizedBox(height: 8),
        Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
          Column(children: [CircleAvatar(backgroundColor: Colors.purple[100], child: Icon(Icons.casino, color: Colors.purple)), Text("Ludo")]),
          Column(children: [CircleAvatar(backgroundColor: Colors.purple[100], child: Icon(Icons.sports_esports, color: Colors.purple)), Text("Game")]),
          Column(children: [CircleAvatar(backgroundColor: Colors.purple[100], child: Icon(Icons.mic, color: Colors.purple)), Text("Voice")]),
          Column(children: [CircleAvatar(backgroundColor: Colors.purple[100], child: Icon(Icons.card_giftcard, color: Colors.purple)), Text("Hadiah")]),
        ]),
        SizedBox(height: 12),
        Text("Room Live", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        SizedBox(height: 8),
        Card(child: ListTile(leading: CircleAvatar(child: Text("M")), title: Text("MILKSHAKE MP3 AUDIO", style: TextStyle(fontWeight: FontWeight.bold)), subtitle: Text("3 Orang • Musik • Live"), trailing: Text("LIVE", style: TextStyle(color: Colors.red)), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => Room(nama: nama))))),
        Card(child: ListTile(leading: CircleAvatar(child: Text("K")), title: Text("KARAOKE MALAM", style: TextStyle(fontWeight: FontWeight.bold)), subtitle: Text("5 Orang • Nyanyi • Live"), trailing: Text("LIVE", style: TextStyle(color: Colors.red)), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => Room(nama: nama))))),
      ]),
    );
  }
}
class PestaPage extends StatelessWidget {
  final String nama;
  PestaPage({required this.nama});
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text("Pesta - Live"), backgroundColor: Colors.purple), body: ListView(children: [
      ListTile(leading: CircleAvatar(child: Text("M")), title: Text("MILKSHAKE MP3 AUDIO"), subtitle: Text("3 Orang - Live"), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => Room(nama: nama)))),
      ListTile(leading: CircleAvatar(child: Text("K")), title: Text("KARAOKE MALAM"), subtitle: Text("5 Orang - Live"), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => Room(nama: nama)))),
    ]));
  }
}
class PesanPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text("Pesan"), backgroundColor: Colors.purple), body: ListView(children: [
      ListTile(leading: CircleAvatar(child: Text("M")), title: Text("MILKSHAKE Official"), subtitle: Text("Selamat datang!")),
      ListTile(leading: CircleAvatar(child: Text("S")), title: Text("Sistem"), subtitle: Text("Kamu dapat 100 koin!")),
    ]));
  }
}
class Profil extends StatelessWidget {
  final String nama;
  Profil({required this.nama});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Saya"), backgroundColor: Colors.purple, actions: [IconButton(icon: Icon(Icons.settings), onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => PengaturanPage(nama: nama))))]),
      body: ListView(padding: EdgeInsets.all(16), children: [
        Center(child: Column(children: [
          CircleAvatar(radius: 45, child: Text(nama.isEmpty ? "+" : nama[0], style: TextStyle(fontSize: 32))),
          SizedBox(height: 10),
          Text(nama, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          Text("ID: ${nama.hashCode.abs()} • Level 1"),
        ])),
        SizedBox(height: 16),
        Card(child: ListTile(leading: Icon(Icons.wallet, color: Colors.green), title: Text("Dompet Saya"), subtitle: Text("Rp 0 • 500 Koin"), trailing: Icon(Icons.arrow_forward), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DompetPage())))),
        Card(child: ListTile(leading: Icon(Icons.note, color: Colors.orange), title: Text("Catatan Pesta"), subtitle: Text("Happy Christmas"))),
        Card(child: ListTile(leading: Icon(Icons.star, color: Colors.amber), title: Text("Paket Hak Istimewa"), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => Paket())))),
        Card(child: ListTile(leading: Icon(Icons.mic, color: Colors.purple), title: Text("MASUK ROOM"), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => Room(nama: nama))))),
      ]),
    );
  }
}
class PengaturanPage extends StatelessWidget {
  final String nama;
  PengaturanPage({required this.nama});
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text("Pengaturan Profil")), body: ListView(children: [
      ListTile(title: Text("Nama"), subtitle: Text(nama)),
      ListTile(title: Text("Email Gmail"), subtitle: Text("Belum dihubungkan")),
      ListTile(title: Text("No HP"), subtitle: Text("Belum dihubungkan")),
      ListTile(title: Text("Facebook"), subtitle: Text("Belum dihubungkan")),
      ListTile(title: Text("Jenis Kelamin"), subtitle: Text("Pilih")),
      ListTile(title: Text("Umur"), subtitle: Text("Pilih")),
    ]));
  }
}
class DompetPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Dompet Saya"), backgroundColor: Colors.purple),
      body: ListView(padding: EdgeInsets.all(16), children: [
        Container(padding: EdgeInsets.all(20), decoration: BoxDecoration(color: Colors.purple, borderRadius: BorderRadius.circular(16)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text("Saldo", style: TextStyle(color: Colors.white70)), Text("Rp 0", style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)), Text("500 Koin", style: TextStyle(color: Colors.white))])),
        SizedBox(height: 16),
        Row(children: [Expanded(child: ElevatedButton(onPressed: () {}, child: Text("TOP UP"))), SizedBox(width: 10), Expanded(child: OutlinedButton(onPressed: () {}, child: Text("TARIK")))]),
        SizedBox(height: 16),
        ListTile(leading: Icon(Icons.monetization_on, color: Colors.amber), title: Text("100 Koin - Rp 10.000")),
        ListTile(leading: Icon(Icons.monetization_on, color: Colors.amber), title: Text("500 Koin - Rp 45.000")),
        ListTile(leading: Icon(Icons.monetization_on, color: Colors.amber), title: Text("1000 Koin - Rp 85.000")),
      ]),
    );
  }
}
class Paket extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text("Paket Hak Istimewa")), body: ListView(children: [
      ListTile(leading: Icon(Icons.star, color: Colors.amber), title: Text("VIP - Rp 50.000")),
      ListTile(leading: Icon(Icons.star, color: Colors.orange), title: Text("SVIP - Rp 150.000")),
      ListTile(leading: Icon(Icons.diamond, color: Colors.cyan), title: Text("Bangsawan - Rp 500.000")),
    ]));
  }
}
class Room extends StatefulWidget {
  final String nama;
  Room({required this.nama});
  @override
  State<Room> createState() => _RoomState();
}
class _RoomState extends State<Room> {
  final chatC = TextEditingController();
  List<String> chats = [];
  bool micOn = true;
  bool speakerOn = true;
  int selectedGift = 0;
  List<Map<String, String>> gifts = [
    {"icon": "🌹", "nama": "Mawar", "harga": "10 Koin"},
    {"icon": "🎁", "nama": "Hadiah", "harga": "50 Koin"},
    {"icon": "💎", "nama": "Diamond", "harga": "100 Koin"},
    {"icon": "👑", "nama": "Mahkota", "harga": "500 Koin"},
    {"icon": "🚗", "nama": "Mobil", "harga": "1000 Koin"},
    {"icon": "🏰", "nama": "Kastil", "harga": "5000 Koin"},
  ];
  @override
  void initState() {
    super.initState();
    chats = ["Sistem: Selamat datang ${widget.nama}!"];
  }
  void kirimGift() {
    var g = gifts[selectedGift];
    setState(() { chats.add("🎁 ${widget.nama} mengirim ${g['icon']} ${g['nama']} (${g['harga']})"); });
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Gift ${g['nama']} terkirim!"), backgroundColor: Colors.purple));
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("MILKSHAKE MP3 AUDIO"), backgroundColor: Colors.purple),
      body: Column(children: [
        Container(color: Colors.purple[50], padding: EdgeInsets.all(10), child: GridView.count(shrinkWrap: true, crossAxisCount: 4, childAspectRatio: 0.85, children: List.generate(8, (i) {
          if (i == 0) {
            return Card(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              CircleAvatar(radius: 24, backgroundColor: Colors.amber, child: Text(widget.nama.isEmpty ? "+" : widget.nama[0], style: TextStyle(fontWeight: FontWeight.bold))),
              SizedBox(height: 4),
              Text(widget.nama, style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
              Text(micOn ? "🎤 On Mic" : "🔇 Mic Mati", style: TextStyle(fontSize: 10, color: micOn ? Colors.green : Colors.red)),
            ]));
          } else {
            return GestureDetector(onTap: () { setState(() { chats.add("Sistem: Kamu naik ke kursi ${i + 1}"); }); }, child: Card(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              CircleAvatar(radius: 24, backgroundColor: Colors.grey[300], child: Text("+", style: TextStyle(fontSize: 24, color: Colors.grey))),
              SizedBox(height: 4),
              Text("Kosong", style: TextStyle(fontSize: 11)),
              Text("Tap untuk naik", style: TextStyle(fontSize: 10, color: Colors.grey)),
            ])));
          }
        }))),
        Expanded(child: ListView.builder(padding: EdgeInsets.all(10), itemCount: chats.length, itemBuilder: (_, i) => Padding(padding: EdgeInsets.symmetric(vertical: 3), child: Text(chats[i])))),
        Container(height: 60, color: Colors.white, child: ListView.builder(scrollDirection: Axis.horizontal, itemCount: gifts.length, itemBuilder: (_, i) {
          var g = gifts[i];
          bool pilih = selectedGift == i;
          return GestureDetector(onTap: () => setState(() => selectedGift = i), child: Container(margin: EdgeInsets.all(5), padding: EdgeInsets.symmetric(horizontal: 12), decoration: BoxDecoration(color: pilih ? Colors.purple[100] : Colors.grey[200], borderRadius: BorderRadius.circular(20), border: Border.all(color: pilih ? Colors.purple : Colors.transparent, width: 2)), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Text(g["icon"]!, style: TextStyle(fontSize: 20)), Text("${g['nama']} - ${g['harga']}", style: TextStyle(fontSize: 10))])));
        })),
        Container(padding: EdgeInsets.all(8), color: Colors.white, child: Row(children: [
          IconButton(icon: Icon(micOn ? Icons.mic : Icons.mic_off, color: micOn ? Colors.purple : Colors.red), onPressed: () => setState(() => micOn = !micOn)),
          IconButton(icon: Icon(speakerOn ? Icons.volume_up : Icons.volume_off), onPressed: () => setState(() => speakerOn = !speakerOn)),
          IconButton(icon: Icon(Icons.card_giftcard, color: Colors.pink), onPressed: kirimGift),
          Expanded(child: TextField(controller: chatC, decoration: InputDecoration(hintText: "Tulis pesan...", border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)), contentPadding: EdgeInsets.symmetric(horizontal: 12)))),
          SizedBox(width: 6),
          ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.purple), onPressed: () { if (chatC.text.isNotEmpty) { setState(() { chats.add("${widget.nama}: ${chatC.text}"); chatC.clear(); }); } }, child: Text("Kirim", style: Tex
