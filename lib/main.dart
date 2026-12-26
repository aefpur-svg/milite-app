import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final namaC = TextEditingController();
  final passC = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purple[50],
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.mic, size: 80, color: Colors.purple),
              SizedBox(height: 10),
              Text("MILKSHAKE", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.purple)),
              Text("MP3 AUDIO - Room Obrolan"),
              SizedBox(height: 30),
              TextField(controller: namaC, decoration: InputDecoration(labelText: "Nama", border: OutlineInputBorder(), prefixIcon: Icon(Icons.person))),
              SizedBox(height: 12),
              TextField(controller: passC, obscureText: true, decoration: InputDecoration(labelText: "Password", border: OutlineInputBorder(), prefixIcon: Icon(Icons.lock))),
              SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.purple, padding: EdgeInsets.all(15)),
                  onPressed: () {
                    String n = namaC.text.isEmpty ? "ROMPIS" : namaC.text;
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => MainPage(nama: n)));
                  },
                  child: Text("MASUK", style: TextStyle(color: Colors.white)),
                ),
              ),
              SizedBox(height: 10),
              TextButton(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DaftarPage())),
                child: Text("Belum punya akun? Daftar"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class DaftarPage extends StatefulWidget {
  @override
  State<DaftarPage> createState() => _DaftarPageState();
}

class _DaftarPageState extends State<DaftarPage> {
  final namaC = TextEditingController();
  final passC = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Daftar Akun"), backgroundColor: Colors.purple),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: namaC, decoration: InputDecoration(labelText: "Nama", border: OutlineInputBorder())),
            SizedBox(height: 12),
            TextField(controller: passC, obscureText: true, decoration: InputDecoration(labelText: "Password", border: OutlineInputBorder())),
            SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.purple, padding: EdgeInsets.all(15)),
                onPressed: () {
                  String n = namaC.text.isEmpty ? "ROMPIS" : namaC.text;
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => MainPage(nama: n)));
                },
                child: Text("DAFTAR", style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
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
    List<Widget> pages = [Home(nama: widget.nama), Pesta(), Paket(), Profil(nama: widget.nama)];
    return Scaffold(
      body: pages[idx],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: idx,
        onTap: (i) { setState(() => idx = i); },
        selectedItemColor: Colors.purple,
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Beranda"),
          BottomNavigationBarItem(icon: Icon(Icons.mic), label: "Pesta"),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: "Paket"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profil"),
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
      appBar: AppBar(title: Text("MILKSHAKE"), backgroundColor: Colors.purple),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Text("Halo, $nama!", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          Text("Selamat datang di MILKSHAKE MP3 AUDIO"),
          SizedBox(height: 20),
          Card(
            child: ListTile(
              leading: CircleAvatar(child: Text("M")),
              title: Text("MILKSHAKE MP3 AUDIO"),
              subtitle: Text("8 Orang - Lagi Live"),
              trailing: Icon(Icons.arrow_forward),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => Room())),
            ),
          ),
          Card(
            child: ListTile(
              leading: CircleAvatar(child: Text("R")),
              title: Text("ROOM ROMPIS"),
              subtitle: Text("5 Orang - Lagi Live"),
              trailing: Icon(Icons.arrow_forward),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => Room())),
            ),
          ),
        ],
      ),
    );
  }
}

class Profil extends StatelessWidget {
  final String nama;
  Profil({required this.nama});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Profil"), backgroundColor: Colors.purple),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Center(
            child: Column(
              children: [
                CircleAvatar(radius: 40, child: Text(nama.isEmpty ? "R" : nama[0], style: TextStyle(fontSize: 30))),
                SizedBox(height: 10),
                Text(nama, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                Text("ID: 123456"),
              ],
            ),
          ),
          SizedBox(height: 20),
          Card(child: ListTile(leading: Icon(Icons.wallet, color: Colors.green), title: Text("Dompet"), subtitle: Text("Rp 0"), trailing: Icon(Icons.arrow_forward))),
          Card(child: ListTile(leading: Icon(Icons.note, color: Colors.orange), title: Text("Catatan Pesta"), subtitle: Text("Happy Christmas"), trailing: Icon(Icons.arrow_forward))),
          Card(
            child: ListTile(
              leading: Icon(Icons.star, color: Colors.amber),
              title: Text("Paket Hak Istimewa"),
              trailing: Icon(Icons.arrow_forward),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => Paket())),
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.mic, color: Colors.purple),
              title: Text("MASUK ROOM OBROLAN"),
              trailing: Icon(Icons.arrow_forward),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => Room())),
            ),
          ),
        ],
      ),
    );
  }
}

class Paket extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Paket Hak Istimewa")),
      body: ListView(
        children: [
          ListTile(leading: Icon(Icons.star, color: Colors.amber), title: Text("VIP 1 Bulan - Rp 50.000")),
          ListTile(leading: Icon(Icons.star, color: Colors.orange), title: Text("SVIP 1 Bulan - Rp 150.000")),
          ListTile(leading: Icon(Icons.diamond, color: Colors.cyan), title: Text("Bangsawan - Rp 500.000")),
        ],
      ),
    );
  }
}

class Pesta extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Live - Pesta"), backgroundColor: Colors.purple),
      body: ListView(
        children: [
          ListTile(
            leading: CircleAvatar(child: Text("M")),
            title: Text("MILKSHAKE MP3 AUDIO"),
            subtitle: Text("8 Orang - Lagi Live"),
            trailing: Icon(Icons.arrow_forward),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => Room())),
          ),
          ListTile(
            leading: CircleAvatar(child: Text("R")),
            title: Text("ROOM ROMPIS"),
            subtitle: Text("5 Orang - Lagi Live"),
            trailing: Icon(Icons.arrow_forward),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => Room())),
          ),
        ],
      ),
    );
  }
}

class Room extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("MILKSHAKE MP3 AUDIO"), backgroundColor: Colors.purple),
      body: Column(
        children: [
          Expanded(
            child: GridView.count(
              crossAxisCount: 4,
              children: List.generate(8, (i) => Card(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(child: Text(i == 0 ? "R" : "${i + 1}")),
                    Text(i == 0 ? "ROMPIS" : "No ${i + 1}"),
                  ],
                ),
              )),
            ),
          ),
          Container(
            padding: EdgeInsets.all(10),
            child: Row(
              children: [
                Expanded(child: TextField(decoration: InputDecoration(hintText: "Tulis pesan...", border: OutlineInputBorder()))),
                SizedBox(width: 8),
                ElevatedButton(onPressed: () {}, child: Text("GIF")),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
