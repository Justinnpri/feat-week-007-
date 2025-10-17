import 'package:flutter/material.dart';

class EditKelasPage extends StatelessWidget {
  const EditKelasPage({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController namaCtrl = TextEditingController();
    final TextEditingController hargaCtrl = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Kelas'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Informasi Kelas', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            TextField(
              controller: namaCtrl,
              decoration: const InputDecoration(
                labelText: 'Nama Kelas',
                hintText: 'e.g Marketing Communication',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: hargaCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Harga Kelas',
                hintText: 'e.g 1.000.000',
                border: OutlineInputBorder(),
                helperText: 'Masukkan dalam bentuk angka',
              ),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(
                labelText: 'Kategori Kelas',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(value: 'Prakerja', child: Text('Prakerja')),
                DropdownMenuItem(value: 'SPL', child: Text('SPL')),
              ],
              onChanged: (_) {},
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              height: 120,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.upload_file, color: Colors.black),
                  label: const Text('Upload Foto', style: TextStyle(color: Colors.black)),
                ),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                minimumSize: const Size(double.infinity, 48),
              ),
              child: const Text('Simpan Perubahan'),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () => Navigator.pop(context),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 48),
                side: const BorderSide(color: Colors.green),
              ),
              child: const Text('Kembali', style: TextStyle(color: Colors.green)),
            ),
          ],
        ),
      ),
    );
  }
}
