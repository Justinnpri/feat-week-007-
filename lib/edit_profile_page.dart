import 'package:flutter/material.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final TextEditingController nameController =
      TextEditingController(text: 'Boris Justin Prima Dylan');
  final TextEditingController birthController =
      TextEditingController(text: '12 Januari 2002');
  final TextEditingController jobController =
      TextEditingController(text: 'Pelajar / Mahasiswa');
  final TextEditingController addressController =
      TextEditingController(text: 'Jl. Pangeran Diponegoro, Malang');

  String genderValue = 'Laki-Laki';

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      backgroundColor: isDarkMode ? Colors.grey.shade900 : Colors.grey.shade50,
      appBar: AppBar(
        title: const Text('Edit Profil'),
        centerTitle: false,
        backgroundColor: isDarkMode ? Colors.grey.shade800 : Colors.white,
        elevation: 0,
        foregroundColor: isDarkMode ? Colors.white : Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 10),
            const CircleAvatar(
              radius: 36,
              backgroundImage: AssetImage('assets/images/header.jpg'),
            ),
            const SizedBox(height: 10),
            Text(
              'Semangat Belajarnya, Boris Justin!',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: isDarkMode ? Colors.white : Colors.black, // ✅ FIXED
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00A86B),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              icon: const Icon(Icons.upload, color: Colors.white),
              label: const Text(
                'Upload Foto',
                style: TextStyle(color: Colors.white),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Unggah foto baru dengan ukuran < 1 MB, dan tipe JPG atau PNG.',
              style: TextStyle(
                fontSize: 12, 
                color: isDarkMode ? Colors.grey.shade400 : Colors.grey, // ✅ FIXED
              ),
            ),
            const SizedBox(height: 20),

            // 🔹 Data Diri Section
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Data Diri',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: isDarkMode ? Colors.white : Colors.grey.shade800, // ✅ FIXED
                  fontSize: 16,
                ),
              ),
            ),
            const SizedBox(height: 10),

            // Nama Lengkap
            TextField(
              controller: nameController,
              style: TextStyle(
                color: isDarkMode ? Colors.white : Colors.black, // ✅ FIXED
              ),
              decoration: InputDecoration(
                labelText: 'Nama Lengkap',
                labelStyle: TextStyle(
                  color: isDarkMode ? Colors.grey.shade400 : Colors.grey.shade700,
                ),
                border: const OutlineInputBorder(),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: isDarkMode ? Colors.grey.shade600 : Colors.grey.shade400,
                  ),
                ),
                focusedBorder: const OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFF00A86B)),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Tanggal Lahir
            TextField(
              controller: birthController,
              readOnly: true,
              style: TextStyle(
                color: isDarkMode ? Colors.white : Colors.black, // ✅ FIXED
              ),
              decoration: InputDecoration(
                labelText: 'Tanggal Lahir',
                labelStyle: TextStyle(
                  color: isDarkMode ? Colors.grey.shade400 : Colors.grey.shade700,
                ),
                border: const OutlineInputBorder(),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: isDarkMode ? Colors.grey.shade600 : Colors.grey.shade400,
                  ),
                ),
                focusedBorder: const OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFF00A86B)),
                ),
                suffixIcon: IconButton(
                  icon: Icon(
                    Icons.calendar_today,
                    color: isDarkMode ? Colors.grey.shade400 : Colors.grey.shade700,
                  ),
                  onPressed: () {
                    // Tambahkan logika date picker di sini
                    _selectDate(context);
                  },
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Jenis Kelamin
            DropdownButtonFormField<String>(
              value: genderValue,
              dropdownColor: isDarkMode ? Colors.grey.shade800 : Colors.white, // ✅ FIXED
              style: TextStyle(
                color: isDarkMode ? Colors.white : Colors.black, // ✅ FIXED
              ),
              decoration: InputDecoration(
                labelText: 'Jenis Kelamin',
                labelStyle: TextStyle(
                  color: isDarkMode ? Colors.grey.shade400 : Colors.grey.shade700,
                ),
                border: const OutlineInputBorder(),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: isDarkMode ? Colors.grey.shade600 : Colors.grey.shade400,
                  ),
                ),
                focusedBorder: const OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFF00A86B)),
                ),
              ),
              items: [
                DropdownMenuItem(
                  value: 'Laki-Laki',
                  child: Text(
                    'Laki-Laki',
                    style: TextStyle(
                      color: isDarkMode ? Colors.white : Colors.black,
                    ),
                  ),
                ),
                DropdownMenuItem(
                  value: 'Perempuan',
                  child: Text(
                    'Perempuan',
                    style: TextStyle(
                      color: isDarkMode ? Colors.white : Colors.black,
                    ),
                  ),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  genderValue = value!;
                });
              },
            ),
            const SizedBox(height: 12),

            // Status Pekerjaan
            TextField(
              controller: jobController,
              style: TextStyle(
                color: isDarkMode ? Colors.white : Colors.black, // ✅ FIXED
              ),
              decoration: InputDecoration(
                labelText: 'Status Pekerjaan',
                labelStyle: TextStyle(
                  color: isDarkMode ? Colors.grey.shade400 : Colors.grey.shade700,
                ),
                border: const OutlineInputBorder(),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: isDarkMode ? Colors.grey.shade600 : Colors.grey.shade400,
                  ),
                ),
                focusedBorder: const OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFF00A86B)),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Alamat Lengkap
            TextField(
              controller: addressController,
              style: TextStyle(
                color: isDarkMode ? Colors.white : Colors.black, // ✅ FIXED
              ),
              decoration: InputDecoration(
                labelText: 'Alamat Lengkap',
                labelStyle: TextStyle(
                  color: isDarkMode ? Colors.grey.shade400 : Colors.grey.shade700,
                ),
                border: const OutlineInputBorder(),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: isDarkMode ? Colors.grey.shade600 : Colors.grey.shade400,
                  ),
                ),
                focusedBorder: const OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFF00A86B)),
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Tombol Simpan
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text('Profil berhasil disimpan!'),
                      backgroundColor: const Color(0xFF00A86B),
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00A86B),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  'Simpan Perubahan',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 Method untuk Date Picker (Bonus)
  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2002, 1, 12),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF00A86B),
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: const Color(0xFF00A86B),
              ),
            ),
          ),
          child: child!,
        );
      },
    );
    
    if (picked != null) {
      setState(() {
        birthController.text = "${picked.day} ${_getMonthName(picked.month)} ${picked.year}";
      });
    }
  }

  String _getMonthName(int month) {
    const months = [
      'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
      'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'
    ];
    return months[month - 1];
  }
}