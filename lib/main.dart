import 'package:flutter/material.dart';
void main(){runApp(MyApp());}
class MyApp extends StatelessWidget{@override Widget build(BuildContext context){return MaterialApp(debugShowCheckedModeBanner:false,home:LoginPage());}}
class LoginPage extends StatefulWidget{@override State<LoginPage> createState()=>_L();}
class _L extends State<LoginPage>{final n=TextEditingController();@override Widget build(BuildContext context){return Scaffold(body:Center(child:Padding(padding:EdgeInsets.all(20),child:Column(mainAxisAlignment:MainAxisAlignment.center,children:[Icon(Icons.mic,size:80,color:Colors.purple),Text("MILKSHAKE",style:TextStyle(fontSize:32,fontWeight:FontWeight.bold,color:Colors.purple)),SizedBox(height:20),TextField(controller:n,decoration:InputDecoration(labelText:"Nama",border:OutlineInputBorder())),SizedBox(height:15),SizedBox(width:double.infinity,child:ElevatedButton(style:ElevatedButton.styleFrom(backgroundColor:Colors.purple,padding:EdgeInsets.all(15)),onPressed:(){Navigator.pushReplacement(context,MaterialPageRoute(builder:(_)=>MainPage(nama:n.text.isEmpty?"ROMPIS":n.text)));},child:Text("MASUK",style:TextStyle(color:Colors.white))))]))));}}
class MainPage extends StatefulWidget{final String nama;MainPage({required this.nama});@override State<MainPage> createState()=>_M();}
class _M extends State<MainPage>{int i=0;@override Widget build(BuildContext context){List<Widget> p=[Home(nama:widget.nama),Pesta(),Paket(),Profil(nama:widget.nama)];return Scaffold(body:p[i],bottomNavigationBar:BottomNavigationBar(currentIndex:i,onTap:(x){setState(()=>i=x);},selectedItemColor:Colors.purple,items:[BottomNavigationBarItem(icon:Icon(Icons.home),label:"Beranda"),BottomNavigationBarItem(icon:Icon(Icons.mic),label:"Pesta"),BottomNavigationBarItem(icon:Icon(Icons.star),label:"Paket"),BottomNavigationBarItem(icon:Icon(Icons.person),label:"Profil")]));}}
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
                CircleAvatar(radius: 40, child: Text(nama[0])),
                Text(nama, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          Card(child: ListTile(leading: Icon(Icons.wallet), title: Text("Dompet"), subtitle: Text("Rp 0"))),
          Card(child: ListTile(leading: Icon(Icons.note), title: Text("Catatan Pesta"), subtitle: Text("Happy Christmas"))),
          Card(
            child: ListTile(
              leading: Icon(Icons.mic),
              title: Text("MASUK ROOM OBROLAN"),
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
          ListTile(leading: Icon(Icons.star, color: Colors.amber), title: Text("VIP - Rp 50.000")),
          ListTile(leading: Icon(Icons.star, color: Colors.orange), title: Text("SVIP - Rp 150.000")),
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
            subtitle: Text("8 Orang - Live"),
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
