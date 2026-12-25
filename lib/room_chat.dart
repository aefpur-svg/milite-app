import 'package:flutter/material.dart';

class RoomChatPage extends StatefulWidget {
  const RoomChatPage({super.key});
  @override
  State<RoomChatPage> createState() => _RoomChatPageState();
}

class _RoomChatPageState extends State<RoomChatPage> {
  List<String> seats = ['ROMPIS', 'No 2', 'No 3', 'No 4', 'No 5', 'No 6', 'No 7', 'No 8'];
  List<String> chats = ['ROMPIS: Mantap', 'ROMPIS: Wkwkwk'];
  int diamond = 100;
  int notifSisa = 3;

  void bukaGift() {
    showModalBottomSheet(
      context: context,
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Gift MILITE - Diamond: $diamond', style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Wrap(
                spacing: 16,
                children: [
                  _giftItem('❤️', 'Kalung Cinta', 'GRATIS'),
                  _giftItem('🌹', 'Mawar', '1 💎'),
                  _giftItem('👍', 'Suka', '1 💎'),
                  _giftItem('👏', 'Tepuk', '1 💎'),
                ],
              ),
              const SizedBox(height: 12),
              ElevatedButton(onPressed: () { Navigator.pop(context); }, child: const Text('KIRIM')),
            ],
          ),
        );
      },
    );
  }

  Widget _giftItem(String icon, String nama, String harga) {
    return GestureDetector(
      onTap: () {
        setState(() { chats.add('Kamu: Kirim $icon $nama'); });
        Navigator.pop(context);
      },
      child: Column(children: [Text(icon, style: const TextStyle(fontSize: 32)), Text(nama), Text(harga)]),
    );
  }

  void bukaEdit() {
    TextEditingController c = TextEditingController();
    showModalBottomSheet(
      context: context,
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Edit - Tamu Datang', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              TextField(controller: c, maxLength: 500, maxLines: 3),
              Text('$notifSisa pemberitahuan tersisa hari ini'),
              ElevatedButton(
                onPressed: () {
                  setState(() { notifSisa--; chats.add('PENGUMUMAN: ${c.text}'); });
                  Navigator.pop(context);
                },
                child: const Text('SIMPAN'),
              ),
            ],
          ),
        );
      },
    );
  }

  void bukaUndang() {
    showModalBottomSheet(
      context: context,
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Undang Teman Ke Ruangan', style: TextStyle(fontWeight: FontWeight.bold)),
              ListTile(title: const Text('NIS'), subtitle: const Text('Online'), trailing: ElevatedButton(onPressed: () {}, child: const Text('Ajak'))),
              ListTile(title: const Text('Bintang'), subtitle: const Text('Offline'), trailing: ElevatedButton(onPressed: () {}, child: const Text('Panggil'))),
              ListTile(title: const Text('Ulfa'), subtitle: const Text('Offline'), trailing: ElevatedButton(onPressed: () {}, child: const Text('Panggil'))),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text('MILITE'),
        actions: [
          IconButton(icon: const Icon(Icons.check), onPressed: bukaUndang),
          IconButton(icon: const Icon(Icons.edit), onPressed: bukaEdit),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4),
              itemCount: 8,
              itemBuilder: (ctx, i) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(radius: 28, child: Text(i == 0 ? 'R' : '+')),
                    Text(seats[i], style: const TextStyle(color: Colors.white)),
                  ],
                );
              },
            ),
          ),
          Expanded(
            child: ListView(children: chats.map((c) => ListTile(title: Text(c, style: const TextStyle(color: Colors.white)))).toList()),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                const Icon(Icons.chat, color: Colors.white),
                const Icon(Icons.mic_off, color: Colors.white),
                const Icon(Icons.grid_view, color: Colors.white),
                ElevatedButton(onPressed: bukaGift, child: const Text('GIF')),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
