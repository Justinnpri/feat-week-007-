import 'package:flutter/material.dart';
import 'package:projectluarsekolah/edit_kelas_page.dart';

class KelasDashboardPage extends StatefulWidget {
  const KelasDashboardPage({super.key});

  @override
  State<KelasDashboardPage> createState() => _KelasDashboardPageState();
}

class _KelasDashboardPageState extends State<KelasDashboardPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // 🔹 List data kelas
  final List<Map<String, String>> _kelasList = [
    {
      'title': 'Teknik Pemilahan dan Pengolahan Sampah',
      'cat1': 'Prakerja',
      'cat2': 'SPL',
      'price': 'Rp 1.500.000'
    },
    {
      'title': 'Pembuatan Produk untuk Pasar Hijau',
      'cat1': 'Prakerja',
      'cat2': 'SPL',
      'price': 'Rp 1.500.000'
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Widget _kelasCard(String title, String category1, String category2, String price) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: Colors.grey.shade300,
            image: const DecorationImage(
              image: AssetImage('assets/images/sample.png'),
              fit: BoxFit.cover,
            ),
          ),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Row(
              children: [
                _chip(category1, Colors.blue),
                const SizedBox(width: 4),
                _chip(category2, Colors.green),
              ],
            ),
            const SizedBox(height: 4),
            Text(price, style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        trailing: PopupMenuButton<String>(
          onSelected: (value) {
            if (value == 'edit') {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const EditKelasPage()),
              );
            } else if (value == 'delete') {
              setState(() {
                _kelasList.removeWhere((kelas) => kelas['title'] == title);
              });
            }
          },
          itemBuilder: (context) => [
            const PopupMenuItem(value: 'delete', child: Text('Delete')),
            const PopupMenuItem(value: 'edit', child: Text('Edit')),
          ],
        ),
      ),
    );
  }

  Widget _chip(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color),
      ),
      child: Text(
        label,
        style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w600),
      ),
    );
  }

  // 🔹 Widget daftar kelas
  Widget _kelasListView() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: ListView.builder(
        itemCount: _kelasList.length,
        itemBuilder: (context, index) {
          final kelas = _kelasList[index];
          return _kelasCard(
            kelas['title']!,
            kelas['cat1']!,
            kelas['cat2']!,
            kelas['price']!,
          );
        },
      ),
    );
  }

  // 🔹 Fungsi tambah kelas
  void _tambahKelas() {
    final titleCtrl = TextEditingController();
    final cat1Ctrl = TextEditingController();
    final cat2Ctrl = TextEditingController();
    final priceCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Tambah Kelas'),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: titleCtrl,
                decoration: const InputDecoration(labelText: 'Judul Kelas'),
              ),
              TextField(
                controller: cat1Ctrl,
                decoration: const InputDecoration(labelText: 'Kategori 1'),
              ),
              TextField(
                controller: cat2Ctrl,
                decoration: const InputDecoration(labelText: 'Kategori 2'),
              ),
              TextField(
                controller: priceCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Harga (contoh: Rp 1.000.000)'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
            onPressed: () {
              if (titleCtrl.text.isNotEmpty &&
                  cat1Ctrl.text.isNotEmpty &&
                  cat2Ctrl.text.isNotEmpty &&
                  priceCtrl.text.isNotEmpty) {
                setState(() {
                  _kelasList.add({
                    'title': titleCtrl.text,
                    'cat1': cat1Ctrl.text,
                    'cat2': cat2Ctrl.text,
                    'price': priceCtrl.text,
                  });
                });
                Navigator.pop(context);
              }
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard Kelas'),
        centerTitle: true,
        backgroundColor: Colors.green,
        foregroundColor: Colors.black,
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.green,
          labelColor: Colors.green,
          unselectedLabelColor: Colors.black,
          tabs: const [
            Tab(text: 'Kelas Terpopuler'),
            Tab(text: 'Kelas SPL'),
            Tab(text: 'Kelas Prakerja'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _kelasListView(),
          _kelasListView(),
          _kelasListView(),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _tambahKelas,
        backgroundColor: Colors.green,
        label: const Text('Tambah Kelas'),
        icon: const Icon(Icons.add),
      ),
    );
  }
}
