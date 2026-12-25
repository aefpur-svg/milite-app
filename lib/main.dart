import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  bool udahLogin = prefs.getBool('udahLogin') ?? false;
  runApp(MaterialApp(debugShowCheckedModeBanner: false, home: udahLogin ? MainMenuPage() : LoginPage()));
}

class LoginPage extends StatelessWidget {
  @override Widget build(BuildContext context) {
    return Scaffold(backgroundColor: Colors.purple[100], body: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Text("MILITE", style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold, color: Colors.purple)),
      Text("Have A Good Online-party"),
      SizedBox(height: 40),
      ElevatedButton.icon(icon: Icon(Icons.g_mobiledata, size: 30), label: Text("LOGIN DENGAN GOOGLE"), style: ElevatedButton.styleFrom(backgroundColor: Colors.yellow, foregroundColor: Colors.black, padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15)), onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DaftarPage()))),
      SizedBox(height: 12), Text("Masuk untuk mendapatkan 4000 koin"),
    ])));
  }
}

class DaftarPage extends StatefulWidget { @override _DaftarPageState createState() => _DaftarPageState(); }
class _DaftarPageState extends State<DaftarPage> {
  TextEditingController namaC = TextEditingController();
  String gender = "Pria"; String tgl = "25/05/1995";
  @override Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text("Lengkapi Profil")), body: Padding(padding: EdgeInsets.all(20), child: Column(children: [
      CircleAvatar(radius: 40, backgroundColor: Colors.pink, child: Text("A", style: TextStyle(fontSize: 30, color: Colors.white))),
      SizedBox(height: 20),
      TextField(controller: namaC, decoration: InputDecoration(hintText: "Masukkan nama panggilanmu", border: OutlineInputBorder())),
      SizedBox(height: 12),
      ListTile(title: Text(tgl), trailing: Icon(Icons.arrow_forward_ios), onTap: () async { DateTime? d = await showDatePicker(context: context, initialDate: DateTime(1995,5,25), firstDate: DateTime(1970), lastDate: DateTime.now()); if(d!=null) setState(()=> tgl = "${d.day}/${d.month}/${d.year}"); }),
      SizedBox(height: 12),
      Row(children: [Expanded(child: ElevatedButton(onPressed: ()=>setState(()=>gender="Pria"), child: Text("♂ Pria"), style: ElevatedButton.styleFrom(backgroundColor: gender=="Pria"?Colors.blue:Colors.grey[300]))), SizedBox(width: 10), Expanded(child: ElevatedButton(onPressed: ()=>setState(()=>gender="Wanita"), child: Text("♀ Wanita"), style: ElevatedButton.styleFrom(backgroundColor: gender=="Wanita"?Colors.pink:Colors.grey[300])))]),
      SizedBox(height: 30),
      ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.yellow, minimumSize: Size(double.infinity, 50)), onPressed: () async {
        if(namaC.text.isEmpty) return;
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool('udahLogin', true);
        await prefs.setString('nama', namaC.text);
        await prefs.setString('tgl', tgl);
        await prefs.setString('gender', gender);
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => MainMenuPage()));
      }, child: Text("SELESAIKAN", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold))),
    ])));
  }
}

class MainMenuPage extends StatefulWidget { @override _MainMenuPageState createState() => _MainMenuPageState(); }
class _MainMenuPageState extends State<MainMenuPage> {
  int index = 4; String nama = "rompis";
  @override void initState() { super.initState(); _load(); }
  _load() async { final p = await SharedPreferences.getInstance(); setState(()=> nama = p.getString('nama') ?? "rompis"); }
    @override Widget build(BuildContext context) {
    List<Widget> pages = [PestaPage(), Center(child: Text("GAME - Segera Hadir")), Center(child: Text("TEMUKAN - Segera Hadir")), Center(child: Text("PESAN - Segera Hadir")), ProfilPage(nama: nama)];
    return Scaffold(body: pages[index], bottomNavigationBar: BottomNavigationBar(currentIndex: index, type: BottomNavigationBarType.fixed, selectedItemColor: Colors.purple, onTap: (i)=>setState(()=>index=i), items: [
      BottomNavigationBarItem(icon: Icon(Icons.celebration), label: "Pesta"),
      BottomNavigationBarItem(icon: Icon(Icons.games), label: "Game"),
      BottomNavigationBarItem(icon: Icon(Icons.search), label: "Temukan"),
      BottomNavigationBarItem(icon: Icon(Icons.message), label: "Pesan"),
      BottomNavigationBarItem(icon: Icon(Icons.person), label: "Aku"),
    ]));
  }
}

class ProfilPage extends StatefulWidget { final String nama; ProfilPage({required this.nama}); @override _ProfilPageState createState() => _ProfilPageState(); }
class _ProfilPageState extends State<ProfilPage> {
  void _buka(String judul) {
    Navigator.pop(context);
    if (judul == "Pengaturan Profil") Navigator.push(context, MaterialPageRoute(builder: (_) => PengaturanProfilPage(nama: widget.nama)));
    else if (judul == "Paket Hak Istimewa") Navigator.push(context, MaterialPageRoute(builder: (_) => PaketPage()));
    else if (judul == "Toko Hak Istimewa") Navigator.push(context, MaterialPageRoute(builder: (_) => PaketPage()));
    else ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Buka: $judul")));
  }
  Future<void> _logout() async {
    Navigator.pop(context);
    final p = await SharedPreferences.getInstance();
    await p.setBool('udahLogin', false);
    Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => LoginPage()), (r) => false);
  }
  @override Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(child: ListView(children: [
        DrawerHeader(decoration: BoxDecoration(color: Colors.purple), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [CircleAvatar(radius: 30, backgroundColor: Colors.pink, child: Text(widget.nama.isNotEmpty ? widget.nama[0].toUpperCase() : "A", style: TextStyle(fontSize: 28, color: Colors.white))), SizedBox(height: 8), Text(widget.nama, style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)), Text("ID:1095829647", style: TextStyle(color: Colors.white70))])),
        ListTile(leading: Icon(Icons.card_giftcard, color: Colors.pink), title: Text("Hadiah Undangan"), onTap: () => _buka("Hadiah Undangan")),
        ListTile(leading: Icon(Icons.list_alt, color: Colors.blue), title: Text("Tugas Mengundang"), onTap: () => _buka("Tugas Mengundang")),
        ListTile(leading: Icon(Icons.groups, color: Colors.orange), title: Text("Square"), onTap: () => _buka("Square")),
        ListTile(leading: Icon(Icons.shopping_bag, color: Colors.purple), title: Text("Paket Hak Istimewa"), onTap: () => _buka("Paket Hak Istimewa")),
        ListTile(leading: Icon(Icons.diamond, color: Colors.cyan), title: Text("Toko Hak Istimewa"), onTap: () => _buka("Toko Hak Istimewa")),
        ListTile(leading: Icon(Icons.star, color: Colors.amber), title: Text("Pusat Level"), subtitle: Text("EXP"), onTap: () => _buka("Pusat Level")),
        ListTile(leading: Icon(Icons.person_add, color: Colors.green), title: Text("Undang Teman"), onTap: () => _buka("Undang Teman")),
        ListTile(leading: Icon(Icons.history, color: Colors.red), title: Text("Riwayat Gift Spesial"), onTap: () => _buka("Riwayat Gift Spesial")),
        Divider(),
        ListTile(leading: Icon(Icons.settings), title: Text("Pengaturan Profil"), onTap: () => _buka("Pengaturan Profil")),
        ListTile(leading: Icon(Icons.help), title: Text("Pusat Bantuan"), onTap: () => _buka("Pusat Bantuan")),
        ListTile(leading: Icon(Icons.rule), title: Text("Aturan dan Kebijakan"), onTap: () => _buka("Aturan dan Kebijakan")),
        Divider(),
        ListTile(leading: Icon(Icons.logout, color: Colors.red), title: Text("Log Out", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)), onTap: _logout),
      ])),
      body: SingleChildScrollView(child: Column(children: [
        Container(padding: EdgeInsets.fromLTRB(16, 50, 16, 16), decoration: BoxDecoration(gradient: LinearGradient(colors: [Colors.orange.shade200, Colors.pink.shade200], begin: Alignment.topLeft, end: Alignment.bottomRight)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [Builder(builder: (ctx) => IconButton(icon: Icon(Icons.more_vert, size: 28), onPressed: () => Scaffold.of(ctx).openDrawer())), Spacer(), Icon(Icons.emoji_events), SizedBox(width: 10), Icon(Icons.edit), SizedBox(width: 10), Icon(Icons.share)]),
          SizedBox(height: 10),
          Container(padding: EdgeInsets.all(8), decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(8)), child: Text("🎁 Undang Teman dan Tukar Hadiah Utama", style: TextStyle(color: Colors.white, fontSize: 12))),
          SizedBox(height: 10),
          CircleAvatar(radius: 40, backgroundColor: Colors.pink, child: Text(widget.nama.isNotEmpty ? widget.nama[0].toUpperCase() : "A", style: TextStyle(fontSize: 40, color: Colors.white))),
          SizedBox(height: 8),
          Row(children: [Text(widget.nama, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)), SizedBox(width: 8), Container(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: Colors.blue, borderRadius: BorderRadius.circular(10)), child: Text("♂ 31", style: TextStyle(color: Colors.white)))]),
          SizedBox(height: 4), Text("ID:1095829647 📋  |  📍 Tidak diizinkan >", style: TextStyle(color: Colors.white)),
          SizedBox(height: 12), Row(children: List.generate(8, (i) => Padding(padding: EdgeInsets.only(right: 8), child: CircleAvatar(radius: 18, backgroundColor: Colors.white38, child: Icon(Icons.add, size: 16))))),
        ])),
        Padding(padding: EdgeInsets.all(16), child: Column(children: [
          Row(children: [Text("0 ", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)), Text("Pengikut  "), Text("0 ", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)), Text("Diikuti  "), Text("0 ", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)), Text("Daftar Teman")]),
          SizedBox(height: 12),
          Row(children: [Expanded(child: Container(padding: EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.pink.shade100, borderRadius: BorderRadius.circular(12)), child: Row(children: [Text("💖", style: TextStyle(fontSize: 28)), SizedBox(width: 8), Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text("Hubungan", style: TextStyle(fontWeight: FontWeight.bold)), Text("0")])]))), SizedBox(width: 10), Expanded(child: Container(padding: EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.orange.shade100, borderRadius: BorderRadius.circular(12)), child: Row(children: [Text("👑", style: TextStyle(fontSize: 28)), SizedBox(width: 8), Text("Family Square", style: TextStyle(fontWeight: FontWeight.bold))])))]),
          SizedBox(height: 12),
          Container(padding: EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.green.shade50, borderRadius: BorderRadius.circular(12)), child: Column(children: [
            Row(children: [Text("Dompet", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), Spacer(), Text("💎 0  |  💛 0 >")]),
            SizedBox(height: 10),
            Row(children: [Expanded(child: InkWell(onTap: () => _buka("Paket Hak Istimewa"), child: Container(padding: EdgeInsets.all(10), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)), child: Row(children: [Icon(Icons.shield, size: 30), SizedBox(width: 8), Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text("VIP/SVIP"), Text("VIP 0", style: TextStyle(color: Colors.orange))])])))), SizedBox(width: 10), Expanded(child: Container(padding: EdgeInsets.all(10), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)), child: Row(children: [Icon(Icons.shield, size: 30), SizedBox(width: 8), Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text("Pusat Bangsawan"), Text("IKUT", style: TextStyle(color: Colors.orange))])])))]),
          ])),
          SizedBox(height: 16),
          Row(children: [Text("Catatan pesta", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), SizedBox(width: 20), Text("Tentang saya"), SizedBox(width: 20), Text("Kehormatan")]),
          SizedBox(height: 12),
          ListTile(leading: Container(width: 60, height: 60, color: Colors.pink.shade200, child: Center(child: Text("🥤"))), title: Text("🎧 MILKSHAKE MP3 AUDIO 🎶", style: TextStyle(fontWeight: FontWeight.bold)), subtitle: Text("💬 Obrolan | MILKSHAKE"), trailing: Text("9"), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => RoomPage()))),
          ListTile(leading: Container(width: 60, height: 60, color: Colors.grey.shade300, child: Center(child: Text("🎄"))), title: Text("Happy Christmas", style: TextStyle(fontWeight: FontWeight.bold)), trailing: Text("83")),
          SizedBox(height: 10),
          ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.purple, minimumSize: Size(double.infinity, 50)), onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => RoomPage())), child: Text("MASUK ROOM OBROLAN 🔥", style: TextStyle(color: Colors.white))),
        ])),
      ])),
    );
  }
}

class PengaturanProfilPage extends StatelessWidget { final String nama; PengaturanProfilPage({required this.nama}); @override Widget build(BuildContext context) { return Scaffold(appBar: AppBar(title: Text("Pengaturan Profil")), body: ListView(children: [ListTile(title: Text("Nama"), subtitle:
class PaketPage extends StatelessWidget { @override Widget build(BuildContext context) { return Scaffold(appBar: AppBar(title: Text("Paket Hak Istimewa")), body: ListView(children: [ListTile(leading: Icon(Icons.star, color: Colors.amber), title: Text("VIP 1 Bulan - Rp 50.000")), ListTile(leading: Icon(Icons.star, color: Colors.orange), title: Text("SVIP 1 Bulan - Rp 150.000")), ListTile(leading: Icon(Icons.diamond, color: Colors.cyan), title: Text("Bangsawan - Rp 500.000"))])); } }
class PestaPage extends StatelessWidget { @override Widget build(BuildContext context) { return Scaffold(appBar: AppBar(title: Text("Live - Pesta"), backgroundColor: Colors.purple), body: ListView(children: [ListTile(leading: CircleAvatar(child: Text("M")), title: Text("MILKSHAKE MP3 AUDIO"), subtitle: Text("8 Orang - Lagi Live"), trailing: Icon(Icons.arrow_forward), onTap: ()=> Navigator.push(context, MaterialPageRoute(builder: (_)=>RoomPage()))), ListTile(leading: CircleAvatar(child: Text("R")), title: Text("ROOM ROMPIS"), subtitle: Text("5 Orang - Lagi Live"), trailing: Icon(Icons.arrow_forward), onTap: ()=> Navigator.push(context, MaterialPageRoute(builder: (_)=>RoomPage())))])); } }
class RoomPage extends StatelessWidget { @override Widget build(BuildContext context) { return Scaffold(appBar: AppBar(title: Text("MILKSHAKE MP3 AUDIO"), backgroundColor: Colors.purple), body: Column(children: [Expanded(child: GridView.count(crossAxisCount: 4, children: List.generate(8, (i)=> Card(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [CircleAvatar(child: Text(i==0?"R":"${i+1}")), Text(i==0?"ROMPIS":"No ${i+1}")]))))), Container(padding: EdgeInsets.all(10), child: Row(children: [Expanded(child: TextField(decoration: InputDecoration(hintText: "Tulis pesan...", border: OutlineInputBorder()))), SizedBox(width: 8), ElevatedButton(onPressed: (){}, child: Text("GIF"))]))])); } }class PestaPage extends StatelessWidget { @override Widget build(BuildContext context) { return Scaffold(appBar: AppBar(title: Text("Live - Pesta"), backgroundColor: Colors.purple), body: ListView(children: [ListTile(leading: CircleAvatar(child: Text("M")), title: Text("MILKSHAKE MP3 AUDIO"), subtitle: Text("8 Orang - Lagi Live"), trailing: Icon(Icons.arrow_forward), onTap: ()=> Navigator.push(context, MaterialPageRoute(builder: (_)=>RoomPage())))])); } }
                                                                                                                                                                                                                                                                        
                                                                                                                                                                                                                                                                        
