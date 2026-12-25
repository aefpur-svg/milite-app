import 'package:flutter/material.dart';

class RoomChatPage extends StatefulWidget {
  const RoomChatPage({super.key});
  @override
  State<RoomChatPage> createState() => _RoomChatPageState();
}

class _RoomChatPageState extends State<RoomChatPage> {
  List<String> seats = ['ROMPIS', 'No 2', 'No 3', 'No 4', 'No 5', 'No 6', 'No 7', 'No 8'];
  List<String> chats = ['ROMPIS: Mantap', 'ROMPIS: Wkwkwk', 'ROMPIS: Lucu banget'];
  bool isHostOrAdmin = true;
  int notifSisa = 3;
  int diamond = 100;

  List<Map<String, dynamic>> gifts = [
    {'nama': 'Kalung Cinta', 'harga': 0, 'icon': '❤️', 'gratis': true},
    {'nama': 'Mawar', 'harga': 1, 'icon': '🌹', 'gratis': false},
    {'nama': 'Suka', 'harga': 1, 'icon': '👍', 'gratis': false},
    {'nama': 'Tepuk Tangan', 'harga': 1, 'icon': '👏', 'gratis': false},
    {'nama': 'Red Envelope', 'harga': 1, 'icon': '🧧', 'gratis': false},
    {'nama': 'Firecracker', 'harga': 1, 'icon': '🧨', 'gratis': false},
    {'nama': 'Es Krim', 'harga': 1, 'icon': '🍦', 'gratis': false},
    {'nama': 'Bola Dunia', 'harga': 1, 'icon': '🌍', 'gratis': false},
  ];

  void kirimGift(int index) {
    var g = gifts[index];
    if (g['harga'] == 0 || diamond >= 1) {
      if (g['harga'] > 0) diamond -= 1;
      setState(() => chats.add('Kamu: Kirim ${g['icon']} ${g['nama']}'));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${g['nama']} terkirim!')),
      );
    }
  }

  void bukaEditPengumuman() {
    if (!isHostOrAdmin) return;
    TextEditingController c = TextEditingController();
    showModalBottomSheet(context: context, builder: (_) => Padding(
      padding: const EdgeInsets.all(16),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        const Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text('Edit', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          Text('0/500'),
        ]),
        TextField(controller: c, maxLength: 500, maxLines: 3, decoration: const InputDecoration(hintText: 'Tulis Tamu Datang...')),
        Text('$notifSisa pemberitahuan tersisa hari ini'),
        const Text('Setelah mengaktifkan, anggota yang saat ini tidak berada di channel akan menerima pemberitahuan.'),
        ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.yellow), onPressed: () {
          if (notifSisa > 0) { setState(() { notifSisa--; chats.add('PENGUMUMAN: ${c.text}'); }); }
          Navigator.pop(context);
        }, child: const Text('SIMPAN', style: TextStyle(color: Colors.black))),
      ]),
    ));
  }

  void bukaUndangTeman() {
    List<Map<String, dynamic>> teman = [
      {'nama': 'NIS', 'online': true},
      {'nama': 'Bintang', 'online': false},
      {'nama': 'Ulfa', 'online': false},
    ];
    showModalBottomSheet(context: context, builder: (_) => Padding(
      padding: const EdgeInsets.all(16),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        const Text('Undang Teman Ke Ruangan', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        ...teman.map((t) => ListTile(
          leading: CircleAvatar(child: Text(t['nama'][0])),
          title: Text(t['nama']),
          subtitle: Text(t['online'] ? 'Online' : 'Offline'),
          trailing: ElevatedButton(
            onPressed: () {},
            child: Text(t['online'] ? 'Ajak' : 'Panggil'),
          ),
        )),
      ]),
    ));
  }

  void bukaGift() {
    showModalBottomSheet(context: context, builder: (_) => Padding(
      padding: const EdgeInsets.all(16
