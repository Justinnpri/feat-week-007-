import 'package:flutter/material.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  bool obscure = true;
  bool robotChecked = false;
  String password = '';

  final TextEditingController nameCtrl = TextEditingController();
  final TextEditingController emailCtrl = TextEditingController();
  final TextEditingController waCtrl = TextEditingController();
  final TextEditingController passCtrl = TextEditingController();

  // Animasi
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;

  bool get hasUpper => RegExp(r'[A-Z]').hasMatch(password);
  bool get hasDigit => RegExp(r'[0-9]').hasMatch(password);
  bool get hasSymbol => RegExp(r'[!@#\$&*~]').hasMatch(password);
  bool get hasMin => password.length >= 8;
  bool get isPasswordValid => hasUpper && hasDigit && hasSymbol && hasMin;

  @override
  void initState() {
    super.initState();

    // Animasi Fade + Slide
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    nameCtrl.dispose();
    emailCtrl.dispose();
    waCtrl.dispose();
    passCtrl.dispose();
    super.dispose();
  }

  void _tryRegister() {
    if (_formKey.currentState!.validate() && robotChecked && isPasswordValid) {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Email Verifikasi Dikirim'),
          content: Text(
            'Email verifikasi sudah dikirim ke ${emailCtrl.text}.\nSilakan cek inbox.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('OK'),
            ),
          ],
        ),
      );
    } else {
      if (!robotChecked) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Tolong centang "I\'m not a robot"')),
        );
      } else {
        _formKey.currentState!.validate();
      }
    }
  }

  Widget ruleRow(bool passed, String text) {
    return Row(
      children: [
        Icon(
          passed ? Icons.check_circle : Icons.cancel,
          color: passed ? Colors.green : Colors.red,
          size: 16,
        ),
        const SizedBox(width: 8),
        Text(text, style: TextStyle(color: passed ? Colors.green : Colors.red)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f6fa),
      body: SafeArea(
        child: Center(
          child: SlideTransition(
            position: _slideAnimation,
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 520),
                  child: Card(
                    elevation: 6,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            // Logo
                            SizedBox(
                              height: 56,
                              child: Image.asset(
                                'assets/images/logo.png',
                                fit: BoxFit.contain,
                                errorBuilder: (_, __, ___) => const SizedBox(),
                              ),
                            ),
                            const SizedBox(height: 12),
                            const Text(
                              'Daftarkan Akun Untuk Lanjut Akses ke Luarsekolah',
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(height: 10),
                            const Text(
                              'Satu akun untuk akses Luarsekolah dan BelajarBekerja',
                              style: TextStyle(color: Colors.black54),
                            ),
                            const SizedBox(height: 14),

                            // Tombol Google
                            ElevatedButton.icon(
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Google Sign-In (dummy)'),
                                  ),
                                );
                              },
                              icon: Image.asset(
                                'assets/images/google.png',
                                height: 18,
                                errorBuilder: (_, __, ___) => const Icon(
                                  Icons.account_circle,
                                  color: Colors.red,
                                ),
                              ),
                              label: const Text('Daftar dengan Google'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: Colors.black87,
                                side: const BorderSide(color: Colors.grey),
                              ),
                            ),
                            const SizedBox(height: 14),

                            // Nama Lengkap
                            TextFormField(
                              controller: nameCtrl,
                              decoration: const InputDecoration(
                                labelText: 'Nama Lengkap',
                                border: OutlineInputBorder(),
                              ),
                              validator: (v) =>
                                  (v == null || v.isEmpty) ? 'Nama wajib diisi' : null,
                            ),
                            const SizedBox(height: 12),

                            // Email
                            TextFormField(
                              controller: emailCtrl,
                              decoration: const InputDecoration(
                                labelText: 'Email Aktif',
                                border: OutlineInputBorder(),
                              ),
                              keyboardType: TextInputType.emailAddress,
                              validator: (v) {
                                if (v == null || v.isEmpty) return 'Email wajib diisi';
                                if (!v.contains('@')) return 'Email tidak valid';
                                return null;
                              },
                            ),
                            const SizedBox(height: 12),

                            // Nomor WA
                            TextFormField(
                              controller: waCtrl,
                              decoration: const InputDecoration(
                                labelText: 'Nomor WhatsApp Aktif',
                                border: OutlineInputBorder(),
                                helperText: 'Format nomor diawali 62',
                              ),
                              keyboardType: TextInputType.phone,
                              validator: (v) {
                                if (v == null || v.isEmpty) return 'Nomor WA wajib diisi';
                                if (!RegExp(r'^\d{6,}$').hasMatch(v)) {
                                  return 'Format nomor kurang valid';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 12),

                            // Password
                            TextFormField(
                              controller: passCtrl,
                              obscureText: obscure,
                              onChanged: (v) => setState(() => password = v),
                              decoration: InputDecoration(
                                labelText: 'Password',
                                border: const OutlineInputBorder(),
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    obscure
                                        ? Icons.visibility_off
                                        : Icons.visibility,
                                  ),
                                  onPressed: () =>
                                      setState(() => obscure = !obscure),
                                ),
                              ),
                              validator: (v) => isPasswordValid
                                  ? null
                                  : 'Password belum memenuhi kriteria',
                            ),
                            const SizedBox(height: 8),

                            // Aturan Password
                            ruleRow(hasMin, 'Minimal 8 karakter'),
                            const SizedBox(height: 4),
                            ruleRow(hasUpper, 'Terdapat huruf kapital'),
                            const SizedBox(height: 4),
                            ruleRow(hasDigit, 'Terdapat angka'),
                            const SizedBox(height: 4),
                            ruleRow(hasSymbol, 'Terdapat karakter simbol (!,@,#,...)'),
                            const SizedBox(height: 12),

                            // Checkbox reCAPTCHA
                            Row(
                              children: [
                                Checkbox(
                                  value: robotChecked,
                                  onChanged: (v) =>
                                      setState(() => robotChecked = v ?? false),
                                ),
                                const Text("I'm not a robot"),
                                const Spacer(),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 6),
                                  decoration: BoxDecoration(
                                    border:
                                        Border.all(color: Colors.grey.shade300),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: const Text(
                                    'reCAPTCHA',
                                    style: TextStyle(fontSize: 12),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),

                            // Tombol Register
                            ElevatedButton(
                              onPressed: _tryRegister,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF00A86B),
                                padding:
                                    const EdgeInsets.symmetric(vertical: 14),
                              ),
                              child: const Text('Daftarkan Akunmu'),
                            ),
                            const SizedBox(height: 12),

                            // Link ke Login
                            Center(
                              child: GestureDetector(
                                onTap: () => Navigator.pushReplacementNamed(
                                    context, '/login'),
                                child: const Text.rich(
                                  TextSpan(
                                    text: 'Sudah punya akun? ',
                                    children: [
                                      TextSpan(
                                        text: 'Masuk ke akunmu',
                                        style: TextStyle(
                                          color: Colors.blue,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
