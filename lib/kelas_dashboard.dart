import 'package:flutter/material.dart';
import 'package:projectluarsekolah/edit_kelas_page.dart';

class KelasDashboardPage extends StatefulWidget {
  final bool isDarkMode;
  
  const KelasDashboardPage({
    super.key, 
    required this.isDarkMode
  });

  @override
  State<KelasDashboardPage> createState() => _KelasDashboardPageState();
}

class _KelasDashboardPageState extends State<KelasDashboardPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // 🔹 List data kelas dengan lebih banyak detail
  final List<Map<String, dynamic>> _kelasList = [
    {
      'title': 'Membangun Usaha Bengkel',
      'cat1': 'Prakerja',
      'cat2': 'SPL',
      'price': 'Rp 1.500.000',
      'rating': 4.8,
      'students': 1247,
      'duration': '8 Jam',
      'image': 'assets/images/membangunusaha.png',
      'isFeatured': true,
    },
    {
      'title': 'Pembuatan Pestisida Ramah Lingkungan untuk Petani Terampil',
      'cat1': 'Prakerja',
      'cat2': 'SPL',
      'price': 'Rp 1.500.000',
      'rating': 4.6,
      'students': 892,
      'duration': '6 Jam',
      'image': 'assets/images/pembuatanpestisida.png',
      'isFeatured': false,
    },
    {
      'title': 'Digital Marketing untuk Pemula',
      'cat1': 'Prakerja',
      'cat2': 'Bisnis',
      'price': 'Rp 1.300.000',
      'rating': 4.9,
      'students': 2156,
      'duration': '10 Jam',
      'image': 'assets/images/kelas3.png',
      'isFeatured': true,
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

  // 🔹 Widget kartu kelas yang lebih menarik
  Widget _kelasCard(Map<String, dynamic> kelas, int index) {
    final textColor = widget.isDarkMode ? Colors.white : Colors.black;
    final cardColor = widget.isDarkMode ? Colors.grey.shade800 : Colors.white;
    final subtitleColor = widget.isDarkMode ? Colors.grey.shade400 : Colors.grey.shade600;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: cardColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Gambar kelas dengan badge featured
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(16),
                      topRight: Radius.circular(16),
                    ),
                    child: Image.asset(
                      kelas['image'],
                      width: double.infinity,
                      height: 140,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          height: 140,
                          color: const Color(0xFF00A86B),
                          child: const Center(
                            child: Icon(
                              Icons.photo_library,
                              color: Colors.white,
                              size: 40,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  if (kelas['isFeatured'] == true)
                    Positioned(
                      top: 12,
                      left: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.orange,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.star, size: 12, color: Colors.white),
                            SizedBox(width: 4),
                            Text(
                              'Featured',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  Positioned(
                    bottom: 12,
                    right: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.7),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        kelas['duration'],
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              // Konten teks
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Judul dan rating
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            kelas['title'],
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                              height: 1.3,
                              color: textColor,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF00A86B),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.star,
                                size: 14,
                                color: Colors.white,
                              ),
                              const SizedBox(width: 2),
                              Text(
                                kelas['rating'].toString(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 8),

                    // Kategori
                    Wrap(
                      spacing: 8,
                      children: [
                        _chip(kelas['cat1'], const Color(0xFF00A86B), widget.isDarkMode),
                        _chip(kelas['cat2'], Colors.blue, widget.isDarkMode),
                      ],
                    ),

                    const SizedBox(height: 12),

                    // Info tambahan dan harga
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.people_outline,
                              size: 16,
                              color: subtitleColor,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '${kelas['students']}',
                              style: TextStyle(
                                color: subtitleColor,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          kelas['price'],
                          style: const TextStyle(
                            color: Color(0xFF00A86B),
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          // Menu popup di pojok kanan atas
          Positioned(
            top: 8,
            right: 8,
            child: PopupMenuButton<String>(
              icon: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: widget.isDarkMode ? Colors.grey.shade700 : Colors.white.withOpacity(0.9),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.more_vert,
                  size: 18,
                  color: widget.isDarkMode ? Colors.white : Colors.black54,
                ),
              ),
              onSelected: (value) {
                if (value == 'edit') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const EditKelasPage()),
                  );
                } else if (value == 'delete') {
                  _showDeleteConfirmation(index);
                } else if (value == 'view') {
                  // Aksi view detail
                }
              },
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: 'view',
                  child: Row(
                    children: [
                      Icon(Icons.visibility, size: 18, color: textColor),
                      const SizedBox(width: 8),
                      Text('View Details', style: TextStyle(color: textColor)),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: 'edit',
                  child: Row(
                    children: [
                      Icon(Icons.edit, size: 18, color: textColor),
                      const SizedBox(width: 8),
                      Text('Edit', style: TextStyle(color: textColor)),
                    ],
                  ),
                ),
                const PopupMenuItem(
                  value: 'delete',
                  child: Row(
                    children: [
                      Icon(Icons.delete, size: 18, color: Colors.red),
                      SizedBox(width: 8),
                      Text('Delete', style: TextStyle(color: Colors.red)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showDeleteConfirmation(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: widget.isDarkMode ? Colors.grey.shade800 : Colors.white,
        title: Text(
          'Hapus Kelas',
          style: TextStyle(color: widget.isDarkMode ? Colors.white : Colors.black),
        ),
        content: Text(
          'Apakah Anda yakin ingin menghapus kelas ini?',
          style: TextStyle(color: widget.isDarkMode ? Colors.white : Colors.black),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Batal',
              style: TextStyle(color: widget.isDarkMode ? Colors.white : Colors.black),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            onPressed: () {
              setState(() {
                _kelasList.removeAt(index);
              });
              Navigator.pop(context);
              _showSnackBar('Kelas berhasil dihapus');
            },
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: const Color(0xFF00A86B),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  Widget _chip(String label, Color color, bool isDarkMode) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: isDarkMode ? color.withOpacity(0.2) : color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  // 🔹 Widget daftar kelas dengan grid yang lebih menarik
  Widget _kelasListView() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: ListView.builder(
        itemCount: _kelasList.length,
        itemBuilder: (context, index) {
          return _kelasCard(_kelasList[index], index);
        },
      ),
    );
  }

  // 🔹 Widget untuk tab kosong
  Widget _emptyState() {
    final textColor = widget.isDarkMode ? Colors.white : Colors.black;
    final subtitleColor = widget.isDarkMode ? Colors.grey.shade400 : Colors.grey.shade600;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.class_outlined,
            size: 80,
            color: subtitleColor,
          ),
          const SizedBox(height: 16),
          Text(
            'Belum ada kelas',
            style: TextStyle(
              fontSize: 18,
              color: textColor,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Tambahkan kelas pertama Anda',
            style: TextStyle(
              color: subtitleColor,
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: _tambahKelas,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF00A86B),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            ),
            icon: const Icon(Icons.add, color: Colors.white),
            label: const Text('Tambah Kelas', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  // 🔹 Fungsi tambah kelas dengan form yang lebih baik
  void _tambahKelas() {
    final titleCtrl = TextEditingController();
    final cat1Ctrl = TextEditingController();
    final cat2Ctrl = TextEditingController();
    final priceCtrl = TextEditingController();
    final durationCtrl = TextEditingController();

    final backgroundColor = widget.isDarkMode ? Colors.grey.shade900 : Colors.white;
    final textColor = widget.isDarkMode ? Colors.white : Colors.black;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.85,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: Color(0xFF00A86B),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Tambah Kelas Baru',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close, color: Colors.white),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      TextField(
                        controller: titleCtrl,
                        style: TextStyle(color: textColor),
                        decoration: InputDecoration(
                          labelText: 'Judul Kelas',
                          labelStyle: TextStyle(color: textColor),
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.title, color: textColor),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.grey.shade400),
                          ),
                          focusedBorder: const OutlineInputBorder(
                            borderSide: BorderSide(color: Color(0xFF00A86B)),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      TextField(
                        controller: cat1Ctrl,
                        style: TextStyle(color: textColor),
                        decoration: InputDecoration(
                          labelText: 'Kategori 1',
                          labelStyle: TextStyle(color: textColor),
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.category, color: textColor),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.grey.shade400),
                          ),
                          focusedBorder: const OutlineInputBorder(
                            borderSide: BorderSide(color: Color(0xFF00A86B)),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      TextField(
                        controller: cat2Ctrl,
                        style: TextStyle(color: textColor),
                        decoration: InputDecoration(
                          labelText: 'Kategori 2',
                          labelStyle: TextStyle(color: textColor),
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.category, color: textColor),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.grey.shade400),
                          ),
                          focusedBorder: const OutlineInputBorder(
                            borderSide: BorderSide(color: Color(0xFF00A86B)),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: priceCtrl,
                              style: TextStyle(color: textColor),
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                labelText: 'Harga',
                                labelStyle: TextStyle(color: textColor),
                                border: OutlineInputBorder(),
                                prefixIcon: Icon(Icons.attach_money, color: textColor),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(color: Colors.grey.shade400),
                                ),
                                focusedBorder: const OutlineInputBorder(
                                  borderSide: BorderSide(color: Color(0xFF00A86B)),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: TextField(
                              controller: durationCtrl,
                              style: TextStyle(color: textColor),
                              decoration: InputDecoration(
                                labelText: 'Durasi',
                                labelStyle: TextStyle(color: textColor),
                                border: OutlineInputBorder(),
                                prefixIcon: Icon(Icons.timer, color: textColor),
                                hintText: '8 Jam',
                                hintStyle: TextStyle(color: Colors.grey.shade500),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(color: Colors.grey.shade400),
                                ),
                                focusedBorder: const OutlineInputBorder(
                                  borderSide: BorderSide(color: Color(0xFF00A86B)),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () => Navigator.pop(context),
                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(vertical: 12),
                                side: BorderSide(color: Colors.grey.shade400),
                              ),
                              child: Text(
                                'Batal',
                                style: TextStyle(color: textColor),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: ElevatedButton(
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
                                      'rating': 4.5,
                                      'students': 0,
                                      'duration': durationCtrl.text.isNotEmpty
                                          ? durationCtrl.text
                                          : '6 Jam',
                                      'image': 'assets/images/kelas3.png',
                                      'isFeatured': false,
                                    });
                                  });
                                  Navigator.pop(context);
                                  _showSnackBar('Kelas berhasil ditambahkan');
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF00A86B),
                                padding: const EdgeInsets.symmetric(vertical: 12),
                              ),
                              child: const Text('Simpan', style: TextStyle(color: Colors.white)),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.isDarkMode ? Colors.grey.shade900 : Colors.grey.shade50,
      appBar: AppBar(
        title: const Text('Dashboard Kelas'),
        centerTitle: true,
        backgroundColor: const Color(0xFF00A86B),
        foregroundColor: Colors.white,
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          indicatorWeight: 3,
          labelStyle: const TextStyle(fontWeight: FontWeight.w600),
          tabs: const [
            Tab(text: 'Semua Kelas'),
            Tab(text: 'Kelas SPL'),
            Tab(text: 'Kelas Prakerja'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _kelasList.isEmpty ? _emptyState() : _kelasListView(),
          _kelasList.isEmpty ? _emptyState() : _kelasListView(),
          _kelasList.isEmpty ? _emptyState() : _kelasListView(),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _tambahKelas,
        backgroundColor: const Color(0xFF00A86B),
        foregroundColor: Colors.white,
        elevation: 4,
        icon: const Icon(Icons.add),
        label: const Text('Tambah Kelas'),
      ),
    );
  }
}