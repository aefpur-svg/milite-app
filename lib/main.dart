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
          SizedBox(height: 15),
          Card(
            child: ListTile(
              leading: CircleAvatar(child: Text("M")),
              title: Text("MILKSHAKE MP3 AUDIO"),
              subtitle: Text("8 Orang - Live"),
              trailing: Icon(Icons.arrow_forward),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => Room())),
            ),
          ),
        ],
      ),
    );
  }
}
