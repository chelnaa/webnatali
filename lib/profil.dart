import 'package:flutter/material.dart';
void main(){
  runApp(const MyProfile());
}
class MyProfile extends StatelessWidget{
  const MyProfile({super.key});

 @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Halaman Profil'),
          backgroundColor: const Color.fromARGB(255, 232, 157, 230),
          automaticallyImplyLeading: false
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.account_circle, size: 100, color: Colors.pink),
              //menambahkan widget Icon
              const Text(
                'Natali Cantik',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              //menambahkan widget text
              const Text(
                'Saya Seorang pengembang yang antusias dan bersembangat untuk belajar',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () {
              // Fungsi untuk menutup halaman aktif dan kembali ke sebelumnya
              Navigator.pop(context);
              },
              child: const Text("Keluar / Kembali", style: TextStyle(color:
              Colors.white)),
              ),
              //widget row untuk menampilkan email dan nomor telepon
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                Icon(Icons.location_on, color: Colors.red),
                Text('Sampit, Indonesia'),
                ],
              )
            ],
            
          ),
        ),
      ),
    );
  }
}