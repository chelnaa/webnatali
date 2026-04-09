import 'package:flutter/material.dart';

class AddActivity extends StatefulWidget {
  const AddActivity({super.key});

  @override
  State<AddActivity> createState() => _AddActivityState();
}

class _AddActivityState extends State<AddActivity> {

  final TextEditingController _controllerKegiatan = TextEditingController();
  final TextEditingController _controllerNominal = TextEditingController();

  @override
  void dispose() {
    _controllerKegiatan.dispose();
    _controllerNominal.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Kegiatan')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [

            // INPUT KEGIATAN
            TextField(
              controller: _controllerKegiatan,
              decoration: InputDecoration(
                labelText: 'Nama Kegiatan',
                hintText: "Contoh: Beli Buku",
                prefixIcon: const Icon(Icons.edit),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: const BorderSide(
                    color: Color.fromARGB(255, 199, 146, 199),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),

            // INPUT NOMINAL
            TextField(
              controller: _controllerNominal,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Nominal uang',
                hintText: "Contoh: 5000",
                prefixIcon: const Icon(Icons.attach_money),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: const BorderSide(
                    color: Color.fromARGB(255, 199, 146, 199),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
              ),
              onPressed: () {
                if (_controllerKegiatan.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Nama kegiatan tidak boleh kosong'),
                    ),
                  );
                } 
                else if (_controllerNominal.text.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                content: Text('Nominal tidak boleh kosong'),
                     ),
                 );
                } 
                else {
                  String namaKegiatan = _controllerKegiatan.text;
                  String nominal = _controllerNominal.text;

                  print("Data: $namaKegiatan - $nominal");

                  Navigator.pop(context, {
                    'kegiatan': namaKegiatan,
                    'nominal': nominal,
                  });
                }
              },
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
  }
}