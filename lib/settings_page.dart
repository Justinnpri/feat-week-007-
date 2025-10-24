import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onToggleTheme;
  final void Function(String) onLanguageChange;

  const SettingsPage({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
    required this.onLanguageChange,
  });

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _notificationsEnabled = true;
  bool _emailNotifications = true;
  bool _pushNotifications = true;
  String _selectedLanguage = 'Indonesia';
  String _selectedTheme = 'Sistem';

  // Data statis untuk user profile
  final Map<String, dynamic> _userData = {
    'name': 'Boris Justin Prima D',
    'email': 'borisjustin@email.com',
    'profile_image': 'assets/images/header.jpg',
    'membership': 'Premium Member',
    'progress': 0.65,
    'completed_courses': 8,
    'total_courses': 12,
  };

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Pengaturan',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Theme.of(context).colorScheme.onBackground,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Profile dengan data statis
            _buildProfileHeader(),
            const SizedBox(height: 32),

            // Preferensi Aplikasi
            _buildSectionHeader('Preferensi Aplikasi'),
            _buildSettingsCard(
              children: [
                _buildSettingItem(
                  icon: Icons.notifications_active_outlined,
                  title: 'Notifikasi',
                  subtitle: 'Kelola notifikasi aplikasi',
                  trailing: Switch(
                    value: _notificationsEnabled,
                    activeColor: const Color(0xFF00A86B),
                    onChanged: (value) {
                      setState(() => _notificationsEnabled = value);
                    },
                  ),
                  onTap: () => _showNotificationSettings(),
                ),
                _buildDivider(),
                _buildSettingItem(
                  icon: Icons.dark_mode_outlined,
                  title: 'Tampilan',
                  subtitle: _selectedTheme,
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: _showThemeSelector,
                ),
                _buildDivider(),
                _buildSettingItem(
                  icon: Icons.language_outlined,
                  title: 'Bahasa',
                  subtitle: _selectedLanguage,
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: _showLanguageSelector,
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Keamanan Akun
            _buildSectionHeader('Keamanan Akun'),
            _buildSettingsCard(
              children: [
                _buildSettingItem(
                  icon: Icons.lock_outline,
                  title: 'Ubah Kata Sandi',
                  subtitle: 'Perbarui kata sandi Anda',
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () => _navigateToChangePassword(context),
                ),
                _buildDivider(),
                _buildSettingItem(
                  icon: Icons.security_outlined,
                  title: 'Sesi Aktif',
                  subtitle: 'Kelola perangkat yang login',
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () => _showComingSoon(context),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Tentang & Bantuan
            _buildSectionHeader('Tentang & Bantuan'),
            _buildSettingsCard(
              children: [
                _buildSettingItem(
                  icon: Icons.info_outline,
                  title: 'Tentang Aplikasi',
                  subtitle: 'Versi 1.0.0',
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: _showAboutDialog,
                ),
                _buildDivider(),
                _buildSettingItem(
                  icon: Icons.help_outline,
                  title: 'Pusat Bantuan',
                  subtitle: 'Pertanyaan umum',
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () => _showComingSoon(context),
                ),
                _buildDivider(),
                _buildSettingItem(
                  icon: Icons.privacy_tip_outlined,
                  title: 'Kebijakan Privasi',
                  subtitle: 'Baca kebijakan kami',
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () => _showComingSoon(context),
                ),
                _buildDivider(),
                _buildSettingItem(
                  icon: Icons.description_outlined,
                  title: 'Syarat & Ketentuan',
                  subtitle: 'Ketentuan penggunaan',
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () => _showComingSoon(context),
                ),
              ],
            ),
            const SizedBox(height: 32),

            // Logout Button
            Center(
              child: SizedBox(
                width: 200,
                child: OutlinedButton(
                  onPressed: _showLogoutConfirmation,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.red,
                    side: const BorderSide(color: Colors.red),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.logout, size: 18),
                      SizedBox(width: 8),
                      Text('Keluar Akun'),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF00A86B), Color(0xFF4CAF50)],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.green.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
              image: DecorationImage(
                image: AssetImage(_userData['profile_image']),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _userData['name'],
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _userData['email'],
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    _userData['membership'],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                
                // Progress Bar Section
                _buildProgressSection(),
              ],
            ),
          ),
          IconButton(
            onPressed: () => _showEditProfile(context),
            icon: const Icon(Icons.edit, color: Colors.white),
            tooltip: 'Edit Profil',
          ),
        ],
      ),
    );
  }

  Widget _buildProgressSection() {
    final double progress = _userData['progress'];
    final int completedCourses = _userData['completed_courses'];
    final int totalCourses = _userData['total_courses'];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Progress Text
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Progress Belajar',
              style: TextStyle(
                color: Colors.white.withOpacity(0.9),
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              '${(progress * 100).toInt()}%',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        
        // Progress Bar
        Container(
          height: 6,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.3),
            borderRadius: BorderRadius.circular(3),
          ),
          child: Stack(
            children: [
              // Progress Fill
              FractionallySizedBox(
                widthFactor: progress,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFFFD700), Color(0xFFFFA000)],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        
        // Course Counter
        Text(
          '$completedCourses dari $totalCourses kelas selesai',
          style: TextStyle(
            color: Colors.white.withOpacity(0.8),
            fontSize: 10,
          ),
        ),
      ],
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 8, bottom: 12),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Color(0xFF00A86B),
        ),
      ),
    );
  }

  Widget _buildSettingsCard({required List<Widget> children}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Container(
      decoration: BoxDecoration(
        color: isDark ? Colors.grey.shade800 : Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget _buildSettingItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required Widget trailing,
    required VoidCallback onTap,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return ListTile(
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: const Color(0xFF00A86B).withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: const Color(0xFF00A86B), size: 20),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: isDark ? Colors.white : Colors.black87,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          color: isDark ? Colors.white60 : Colors.grey.shade600,
          fontSize: 12,
        ),
      ),
      trailing: trailing,
      onTap: onTap,
    );
  }

  Widget _buildDivider() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Divider(height: 1, color: Colors.grey.shade300),
    );
  }

  void _showNotificationSettings() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.6,
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: Color(0xFF00A86B),
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Pengaturan Notifikasi',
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
                child: Column(
                  children: [
                    _buildNotificationOption(
                      'Notifikasi Email',
                      'Terima pemberitahuan via email',
                      _emailNotifications,
                      (value) => setState(() => _emailNotifications = value),
                    ),
                    _buildDivider(),
                    _buildNotificationOption(
                      'Notifikasi Push',
                      'Terima pemberitahuan di perangkat',
                      _pushNotifications,
                      (value) => setState(() => _pushNotifications = value),
                    ),
                    _buildDivider(),
                    _buildNotificationOption(
                      'Pembaruan Kelas',
                      'Notifikasi kelas baru dan update',
                      true,
                      (value) {},
                    ),
                    const Spacer(),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF00A86B),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text('Simpan Pengaturan'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationOption(
      String title, String subtitle, bool value, ValueChanged<bool> onChanged) {
    return ListTile(
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      subtitle: Text(subtitle, style: const TextStyle(fontSize: 12)),
      trailing: Switch(
        value: value,
        activeColor: const Color(0xFF00A86B),
        onChanged: onChanged,
      ),
    );
  }

  void _showThemeSelector() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'Pilih Tema',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          _buildThemeOption('Sistem', Icons.phone_iphone, 'Ikuti pengaturan sistem'),
          _buildThemeOption('Terang', Icons.light_mode, 'Gunakan mode terang'),
          _buildThemeOption('Gelap', Icons.dark_mode, 'Gunakan mode gelap'),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildThemeOption(String title, IconData icon, String subtitle) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFF00A86B)),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: _selectedTheme == title
          ? const Icon(Icons.check, color: Color(0xFF00A86B))
          : null,
      onTap: () {
        setState(() => _selectedTheme = title);
        if (title == 'Gelap' && !widget.isDarkMode) {
          widget.onToggleTheme();
        } else if (title == 'Terang' && widget.isDarkMode) {
          widget.onToggleTheme();
        }
        Navigator.pop(context);
      },
    );
  }

  void _showLanguageSelector() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'Pilih Bahasa',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          _buildLanguageOption('Indonesia', 'ID', 'id'),
          _buildLanguageOption('English', 'EN', 'en'),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildLanguageOption(String title, String code, String langCode) {
    return ListTile(
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: const Color(0xFF00A86B).withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(
            code,
            style: const TextStyle(
              color: Color(0xFF00A86B),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
      title: Text(title),
      trailing: _selectedLanguage == title
          ? const Icon(Icons.check, color: Color(0xFF00A86B))
          : null,
      onTap: () {
        setState(() => _selectedLanguage = title);
        widget.onLanguageChange(langCode);
        Navigator.pop(context);
      },
    );
  }

  void _showAboutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.school, color: Color(0xFF00A86B)),
            SizedBox(width: 8),
            Text('Tentang Aplikasi'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Luarsekolah Clone',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('Versi 1.0.0'),
            const SizedBox(height: 16),
            const Text(
              'Aplikasi simulasi pembelajaran online dengan fitur lengkap untuk pengalaman belajar yang optimal.',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 16),
            _buildInfoRow('Developer', 'Boris Justin Prima D'),
            _buildInfoRow('Email', 'borisjustin@email.com'),
            _buildInfoRow('Website', 'www.luarsekolah.com'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  void _showEditProfile(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Fitur edit profil akan segera hadir')),
    );
  }

  void _showComingSoon(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Fitur ini akan segera hadir')),
    );
  }

  void _navigateToChangePassword(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ChangePasswordPage()),
    );
  }

  void _showLogoutConfirmation() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.logout, color: Colors.red),
            SizedBox(width: 8),
            Text('Keluar Akun'),
          ],
        ),
        content: const Text('Apakah Anda yakin ingin keluar dari akun?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              Navigator.pop(context);
              // Tambahkan logic logout di sini
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Berhasil keluar akun')),
              );
            },
            child: const Text('Keluar'),
          ),
        ],
      ),
    );
  }
}

class ChangePasswordPage extends StatefulWidget {
  const ChangePasswordPage({super.key});

  @override
  State<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _oldPasswordCtrl = TextEditingController();
  final TextEditingController _newPasswordCtrl = TextEditingController();
  final TextEditingController _confirmPasswordCtrl = TextEditingController();
  
  bool _obscureOldPassword = true;
  bool _obscureNewPassword = true;
  bool _obscureConfirmPassword = true;
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ubah Kata Sandi'),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Theme.of(context).colorScheme.onBackground,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Buat kata sandi baru yang kuat untuk melindungi akun Anda',
                style: TextStyle(color: Colors.grey, fontSize: 14),
              ),
              const SizedBox(height: 32),
              
              _buildPasswordField(
                controller: _oldPasswordCtrl,
                label: 'Kata Sandi Lama',
                obscureText: _obscureOldPassword,
                onToggleVisibility: () => setState(() => _obscureOldPassword = !_obscureOldPassword),
              ),
              const SizedBox(height: 20),
              
              _buildPasswordField(
                controller: _newPasswordCtrl,
                label: 'Kata Sandi Baru',
                obscureText: _obscureNewPassword,
                onToggleVisibility: () => setState(() => _obscureNewPassword = !_obscureNewPassword),
              ),
              const SizedBox(height: 8),
              _buildPasswordStrength(),
              const SizedBox(height: 20),
              
              _buildPasswordField(
                controller: _confirmPasswordCtrl,
                label: 'Konfirmasi Kata Sandi Baru',
                obscureText: _obscureConfirmPassword,
                onToggleVisibility: () => setState(() => _obscureConfirmPassword = !_obscureConfirmPassword),
              ),
              const SizedBox(height: 32),
              
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _changePassword,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF00A86B),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: _isLoading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation(Colors.white),
                          ),
                        )
                      : const Text(
                          'Simpan Perubahan',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPasswordField({
    required TextEditingController controller,
    required String label,
    required bool obscureText,
    required VoidCallback onToggleVisibility,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        prefixIcon: const Icon(Icons.lock_outline),
        suffixIcon: IconButton(
          icon: Icon(obscureText ? Icons.visibility_off : Icons.visibility),
          onPressed: onToggleVisibility,
        ),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return '$label wajib diisi';
        }
        if (label.contains('Baru') && value.length < 6) {
          return 'Minimal 6 karakter';
        }
        return null;
      },
    );
  }

  Widget _buildPasswordStrength() {
    final password = _newPasswordCtrl.text;
    int strength = 0;
    
    if (password.length >= 6) strength++;
    if (password.contains(RegExp(r'[A-Z]'))) strength++;
    if (password.contains(RegExp(r'[0-9]'))) strength++;
    if (password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) strength++;
    
    String text = 'Kekuatan kata sandi: ';
    Color color = Colors.red;
    
    switch (strength) {
      case 0:
      case 1:
        text += 'Lemah';
        color = Colors.red;
        break;
      case 2:
        text += 'Cukup';
        color = Colors.orange;
        break;
      case 3:
        text += 'Baik';
        color = Colors.blue;
        break;
      case 4:
        text += 'Sangat Kuat';
        color = Colors.green;
        break;
    }
    
    return Text(
      text,
      style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w500),
    );
  }

  void _changePassword() {
    if (_formKey.currentState!.validate()) {
      if (_newPasswordCtrl.text != _confirmPasswordCtrl.text) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Kata sandi baru dan konfirmasi tidak cocok')),
        );
        return;
      }
      
      setState(() => _isLoading = true);
      
      // Simulasi proses perubahan password
      Future.delayed(const Duration(seconds: 2), () {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Kata sandi berhasil diubah!'),
            backgroundColor: const Color(0xFF00A86B),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
        );
        Navigator.pop(context);
      });
    }
  }
}