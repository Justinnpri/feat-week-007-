import 'package:flutter/material.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final _formKey = GlobalKey<FormState>();

  // Controller
  final TextEditingController nameCtrl =
      TextEditingController(text: 'Boris Justin Prima Dylan');
  final TextEditingController birthCtrl =
      TextEditingController(text: '12 Januari 2002');
  final TextEditingController addressCtrl =
      TextEditingController(text: 'Jl. Pangeran Diponegoro, Malang');

  String? gender = 'Laki-Laki';
  String? jobStatus = 'Pelajar / Mahasiswa';

  final List<String> genderOptions = ['Laki-Laki', 'Perempuan'];
  final List<String> jobOptions = [
    'Pelajar / Mahasiswa',
    'Karyawan',
    'Wirausaha',
    'Freelancer',
    'Lainnya'
  ];

  @override
  Widget build(BuildContext context) {
    final Color primaryColor = const Color(0xFF00A86B);

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text('Edit Profil'),
        backgroundColor: Colors.white,
        elevation: 1,
        foregroundColor: Colors.black,
      ),
      body: Theme(
        // 🔹 Gunakan tema terang secara paksa agar teks tetap terlihat
        data: Theme.of(context).copyWith(
          brightness: Brightness.light,
          inputDecorationTheme: InputDecorationTheme(
            labelStyle: const TextStyle(color: Colors.black87),
            hintStyle: const TextStyle(color: Colors.black54),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey.shade400),
              borderRadius: BorderRadius.circular(10),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: primaryColor, width: 2),
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header info
                Row(
                  children: const [
                    CircleAvatar(
                      radius: 24,
                      backgroundImage: AssetImage('assets/images/header.jpg'),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Semangat Belajarnya, Boris Justin!',
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.black),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Upload foto
                Center(
                  child: Column(
                    children: [
                      const CircleAvatar(
                        radius: 45,
                        backgroundImage: AssetImage('assets/images/header.jpg'),
                      ),
                      const SizedBox(height: 10),
                      ElevatedButton.icon(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Fitur upload foto belum aktif'),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey.shade200,
                          foregroundColor: Colors.black87,
                          elevation: 0,
                        ),
                        icon: const Icon(Icons.upload_rounded),
                        label: const Text('Upload Foto'),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Unggah foto baru dengan ukuran < 1 MB, dan tipe JPG atau PNG.',
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),
                const Text(
                  'Data Diri',
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Colors.black),
                ),
                const SizedBox(height: 12),

                // Nama lengkap
                TextFormField(
                  controller: nameCtrl,
                  style: const TextStyle(color: Colors.black),
                  decoration: const InputDecoration(
                    labelText: 'Nama Lengkap',
                  ),
                  validator: (v) =>
                      v == null || v.isEmpty ? 'Nama wajib diisi' : null,
                ),
                const SizedBox(height: 14),

                // Tanggal lahir
                TextFormField(
                  controller: birthCtrl,
                  style: const TextStyle(color: Colors.black),
                  decoration: const InputDecoration(
                    labelText: 'Tanggal Lahir',
                    suffixIcon: Icon(Icons.calendar_today_outlined,
                        color: Colors.black54),
                  ),
                  readOnly: true,
                  onTap: () async {
                    DateTime? date = await showDatePicker(
                      context: context,
                      initialDate: DateTime(2002, 1, 12),
                      firstDate: DateTime(1950),
                      lastDate: DateTime.now(),
                    );
                    if (date != null) {
                      setState(() {
                        birthCtrl.text =
                            "${date.day} ${_monthName(date.month)} ${date.year}";
                      });
                    }
                  },
                ),
                const SizedBox(height: 14),

                // Jenis kelamin
                DropdownButtonFormField<String>(
                  value: gender,
                  dropdownColor: Colors.white,
                  items: genderOptions
                      .map((g) =>
                          DropdownMenuItem(value: g, child: Text(g, style: const TextStyle(color: Colors.black))))
                      .toList(),
                  onChanged: (v) => setState(() => gender = v),
                  decoration: const InputDecoration(
                    labelText: 'Jenis Kelamin',
                  ),
                ),
                const SizedBox(height: 14),

                // Status pekerjaan
                DropdownButtonFormField<String>(
                  value: jobStatus,
                  dropdownColor: Colors.white,
                  items: jobOptions
                      .map((job) =>
                          DropdownMenuItem(value: job, child: Text(job, style: const TextStyle(color: Colors.black))))
                      .toList(),
                  onChanged: (v) => setState(() => jobStatus = v),
                  decoration: const InputDecoration(
                    labelText: 'Status Pekerjaan',
                  ),
                ),
                const SizedBox(height: 14),

                // Alamat lengkap
                TextFormField(
                  controller: addressCtrl,
                  maxLines: 2,
                  style: const TextStyle(color: Colors.black),
                  decoration: const InputDecoration(
                    labelText: 'Alamat Lengkap',
                  ),
                  validator: (v) =>
                      v == null || v.isEmpty ? 'Alamat wajib diisi' : null,
                ),

                const SizedBox(height: 24),

                // Tombol simpan
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Data berhasil diperbarui!'),
                            backgroundColor: Colors.green,
                          ),
                        );
                        Navigator.pop(context);
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'Simpan Perubahan',
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 3,
        selectedItemColor: primaryColor,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
          BottomNavigationBarItem(icon: Icon(Icons.class_), label: 'Kelas'),
          BottomNavigationBarItem(
              icon: Icon(Icons.monetization_on), label: 'KoinLS'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Akun'),
        ],
      ),
    );
  }

  String _monthName(int month) {
    const months = [
      '',
      'Januari',
      'Februari',
      'Maret',
      'April',
      'Mei',
      'Juni',
      'Juli',
      'Agustus',
      'September',
      'Oktober',
      'November',
      'Desember'
    ];
    return months[month];
  }
}
