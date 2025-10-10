import 'package:flutter/material.dart';

class KelaskuPage extends StatelessWidget {
  const KelaskuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kelasku'),
        backgroundColor: const Color(0xFF00A86B),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Kelas yang kamu ikuti',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          // contoh kartu kelas
          _KelasCard(
            title: 'Teknik Pemilahan Sampah untuk Lingkungan Bersih',
            progress: 0.65,
            image: 'assets/images/teknikpemilahan.png',
          ),
          _KelasCard(
            title: 'Meningkatkan Pertumbuhan Tanaman untuk Petani Terampil',
            progress: 0.4,
            image: 'assets/images/meningkatkan.png',
          ),
        ],
      ),
    );
  }
}

class _KelasCard extends StatelessWidget {
  final String title;
  final double progress;
  final String image;

  const _KelasCard({
    required this.title,
    required this.progress,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(image, width: 90, height: 90, fit: BoxFit.cover),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: progress,
                    color: const Color(0xFF00A86B),
                    backgroundColor: Colors.grey[300],
                  ),
                  const SizedBox(height: 4),
                  Text('${(progress * 100).toInt()}% selesai',
                      style: const TextStyle(fontSize: 12, color: Colors.grey)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
