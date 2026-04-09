import 'package:flutter/material.dart';
import 'profil.dart';
import 'add_activity.dart';
class  Home extends StatelessWidget {
   Home({super.key});
 final List<String>daftarkegiatan = [
  "Beli makan siang",
  "Bayar Listrik",
  "Bayar Uang kas sekolah",
  "Beli pulsa",
  "Bensin motor",
  "Beli Kuota Internet",
  "Menabung"
  "Bayar Wifi",
  "Beli Skincare",
  "Beli Bahan masak",
  "Beli Sabun",
  "Bayar Langganan"
 ];
 @override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(
title: const Text("Dashboard Keuangan"),
backgroundColor: const Color.fromARGB(255, 236, 146, 215),
actions: [
  IconButton(
    icon: const Icon(Icons.person, color: Colors.pinkAccent,),
    onPressed: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => MyProfile(),
        ),
      );
    },
  ),
],
),
body: ListView.builder(

itemCount: daftarkegiatan.length, // Jumlah item yang muncul
itemBuilder: (context, index) {
Color warna;

  if (index % 2 == 0) {
    warna = const Color.fromARGB(255, 184, 116, 216);
  } else {
    warna = const Color.fromARGB(255, 227, 136, 155);
  }

return Card(
margin: const EdgeInsets.symmetric(horizontal: 15,
vertical: 5),

child: ListTile(
leading:  CircleAvatar(
backgroundColor: warna,
child: const Icon(Icons.monetization_on, color:
Colors.white),
),
title: Text(daftarkegiatan[index]), // Ambil data sesuai urutan (index)
subtitle: const Text("Hari ini"),
trailing: const Icon(Icons.arrow_forward_ios, size: 16),
onTap: () {
print("Anda mengklik ${daftarkegiatan[index]}");
},
),
);
},
),
floatingActionButton: FloatingActionButton(
onPressed: () {
Navigator.push(
context,
MaterialPageRoute(builder: (context) => const AddActivity()),
);
},
child: const Icon(Icons.add),
),
);
}
}