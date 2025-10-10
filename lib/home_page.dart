import 'package:flutter/material.dart';
import 'kelasku.dart';
import 'akun_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const DashboardPage(), // isi dari beranda kamu sebelumnya
    const KelaskuPage(),
    const Placeholder(), // nanti untuk koinLS
    const AkunPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: const Color(0xFF00A86B),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
          BottomNavigationBarItem(icon: Icon(Icons.class_), label: 'Kelas'),
          BottomNavigationBarItem(icon: Icon(Icons.monetization_on), label: 'KoinLS'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Akun'),
        ],
      ),
    );
  }
}

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    // 🟢 Tempelkan isi HomePage kamu sebelumnya di sini
    return Scaffold(
      appBar: AppBar(
        title: const Text('Beranda'),
        backgroundColor: const Color.fromARGB(255, 12, 224, 23),
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // header
              Row(
                children: const [
                  CircleAvatar(
                    radius: 24,
                    backgroundImage: AssetImage('assets/images/header.jpg'),
                  ),
                  SizedBox(width: 12),
                  Text(
                    'Hai, Justin prima 👋',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // promo banner
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  'assets/images/banner.png',
                  height: 140,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 18),

              // program menu
              const Text(
                'Program dari Luarsekolah',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: const [
                  _MenuItem(imagePath: 'assets/images/prakerja.png', label: 'Prakerja'),
                  _MenuItem(imagePath: 'assets/images/magang.png', label: 'Magang+'),
                  _MenuItem(imagePath: 'assets/images/subs.png', label: 'Subscribe'),
                  _MenuItem(imagePath: 'assets/images/learning.png', label: 'Learning'),
                ],
              ),
              const SizedBox(height: 18),

              // popular classes (horizontal)
              const Text(
                'Kelas Terpopuler di Prakerja',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 160,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: const [
                    _ClassCard(
                        image: 'assets/images/teknikpemilahan.png',
                        title: 'Teknik Pemilahan',
                        price: 'Rp 1.500.000'),
                    _ClassCard(
                        image: 'assets/images/meningkatkan.png',
                        title: 'Meningkatkan Pertumbuhan Tanaman untuk Petani Terampil',
                        price: 'Rp 1.250.000'),
                  ],
                ),
              ),

              const SizedBox(height: 18),
              const Text('Artikel', style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 10),

              const _ArticleCard(
                  image: 'assets/images/article1.png',
                  title: 'Perancangan Tata Letak Efektif'),
              const _ArticleCard(
                  image: 'assets/images/article2.png',
                  title: 'Cara Menjadi Freelancer Sukses'),
              const _ArticleCard(
                  image: 'assets/images/article3.png',
                  title: 'Skill Penting di Era Digital'),
            ],
          ),
        ),
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final String imagePath;
  final String label;
  const _MenuItem({required this.imagePath, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 25,
          backgroundColor: Colors.green.shade50,
          child: Image.asset(imagePath, width: 28, height: 28),
        ),
        const SizedBox(height: 6),
        Text(label, style: const TextStyle(fontSize: 13)),
      ],
    );
  }
}

class _ClassCard extends StatelessWidget {
  final String image;
  final String title;
  final String price;
  const _ClassCard({required this.image, required this.title, required this.price});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.asset(image, height: 90, width: double.infinity, fit: BoxFit.cover),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(price,
                  style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
            ]),
          ),
        ],
      ),
    );
  }
}

class _ArticleCard extends StatelessWidget {
  final String image;
  final String title;
  const _ArticleCard({required this.image, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset(image, width: 90, fit: BoxFit.cover),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: const Text('Ringkasan singkat artikel...'),
      ),
    );
  }
}
