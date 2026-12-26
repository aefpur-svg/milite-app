// ===== ROOM - GIFT + MIC + CHAT =====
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
    setState(() {
      chats.add("🎁 ${widget.nama} mengirim ${g['icon']} ${g['nama']} (${g['harga']})");
    });
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Gift ${g['nama']} terkirim!"), backgroundColor: Colors.purple));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("MILKSHAKE MP3 AUDIO"), backgroundColor: Colors.purple),
      body: Column(children: [
        Container(
          color: Colors.purple[50],
          padding: EdgeInsets.all(10),
          child: GridView.count(
            shrinkWrap: true,
            crossAxisCount: 4,
            childAspectRatio: 0.85,
            children: List.generate(8, (i) {
              if (i == 0) {
                return Card(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                  CircleAvatar(radius: 24, backgroundColor: Colors.amber, child: Text(widget.nama.isEmpty ? "+" : widget.nama[0], style: TextStyle(fontWeight: FontWeight.bold))),
                  SizedBox(height: 4),
                  Text(widget.nama, style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                  Text(micOn ? "🎤 On Mic" : "🔇 Mic Mati", style: TextStyle(fontSize: 10, color: micOn ? Colors.green : Colors.red)),
                ]));
              } else {
                return GestureDetector(
                  onTap: () { setState(() { chats.add("Sistem: Kamu naik ke kursi ${i + 1}"); }); },
                  child: Card(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                    CircleAvatar(radius: 24, backgroundColor: Colors.grey[300], child: Text("+", style: TextStyle(fontSize: 24, color: Colors.grey))),
                    SizedBox(height: 4),
                    Text("Kosong", style: TextStyle(fontSize: 11)),
                    Text("Tap untuk naik", style: TextStyle(fontSize: 10, color: Colors.grey)),
                  ])),
                );
              }
            }),
          ),
        ),
        Expanded(child: ListView.builder(padding: EdgeInsets.all(10), itemCount: chats.length, itemBuilder: (_, i) => Padding(padding: EdgeInsets.symmetric(vertical: 3), child: Text(chats[i])))),
        // BAR GIFT
        Container(
          height: 60,
          color: Colors.white,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: gifts.length,
            itemBuilder: (_, i) {
              var g = gifts[i];
              bool pilih = selectedGift == i;
              return GestureDetector(
                onTap: () => setState(() => selectedGift = i),
                child: Container(
                  margin: EdgeInsets.all(5),
                  padding: EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(color: pilih ? Colors.purple[100] : Colors.grey[200], borderRadius: BorderRadius.circular(20), border: Border.all(color: pilih ? Colors.purple : Colors.transparent, width: 2)),
                  child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Text(g["icon"]!, style: TextStyle(fontSize: 20)), Text("${g['nama']} - ${g['harga']}", style: TextStyle(fontSize: 10))]),
                ),
              );
            },
          ),
        ),
        Container(
          padding: EdgeInsets.all(8),
          color: Colors.white,
          child: Row(children: [
            IconButton(icon: Icon(micOn ? Icons.mic : Icons.mic_off, color: micOn ? Colors.purple : Colors.red), onPressed: () => setState(() => micOn = !micOn)),
            IconButton(icon: Icon(speakerOn ? Icons.volume_up : Icons.volume_off), onPressed: () => setState(() => speakerOn = !speakerOn)),
            IconButton(icon: Icon(Icons.card_giftcard, color: Colors.pink), onPressed: kirimGift),
            Expanded(child: TextField(controller: chatC, decoration: InputDecoration(hintText: "Tulis pesan...", border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)), contentPadding: EdgeInsets.symmetric(horizontal: 12)))),
            SizedBox(width: 6),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.purple),
              onPressed: () {
                if (chatC.text.isNotEmpty) { setState(() { chats.add("${widget.nama}: ${chatC.text}"); chatC.clear(); }); }
              },
              child: Text("Kirim", style: TextStyle(color: Colors.white)),
            ),
          ]),
        ),
      ]),
    );
  }
}
