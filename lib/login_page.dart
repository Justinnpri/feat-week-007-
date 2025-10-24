import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  bool obscure = true;
  bool robotChecked = false;
  bool isValid = false;
  String? errorMessage;

  final TextEditingController emailCtrl = TextEditingController();
  final TextEditingController passwordCtrl = TextEditingController();

  // Simulasi database sederhana
  final Map<String, String> dummyDatabase = {
    'user@example.com': 'passwprd123',
    'boris@gmail.com': 'boris321',
  };

  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    // Setup animasi
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.2), // dari bawah sedikit
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);

    // Jalankan animasi ketika halaman muncul
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    emailCtrl.dispose();
    passwordCtrl.dispose();
    super.dispose();
  }

  void _checkFormValidity() {
    setState(() {
      isValid = _formKey.currentState?.validate() ?? false;
    });
  }

  void _tryLogin() {
    if (_formKey.currentState!.validate() && robotChecked) {
      final email = emailCtrl.text.trim();
      final password = passwordCtrl.text.trim();

      if (dummyDatabase[email] == password) {
        setState(() => errorMessage = null);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Login berhasil!'),
            backgroundColor: Colors.green,
          ),
        );

        // Navigasi dengan animasi custom
        Navigator.pushReplacementNamed(context, '/home');
      } else {
        setState(() => errorMessage = 'Email atau password salah.');
      }
    } else if (!robotChecked) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Tolong centang "I\'m not a robot"')),
      );
    }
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
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    elevation: 6,
                    child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Form(
                        key: _formKey,
                        onChanged: _checkFormValidity,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            // Logo
                            SizedBox(
                              height: 60,
                              child: Image.asset(
                                'assets/images/logo.png',
                                fit: BoxFit.contain,
                                errorBuilder: (_, __, ___) => const SizedBox(),
                              ),
                            ),
                            const SizedBox(height: 12),
                            const Text(
                              'Masuk ke Akunmu untuk Lanjut Akses ke Luarsekolah',
                              style: TextStyle(fontWeight: FontWeight.w600),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 12),

                            // Tombol Google
                            ElevatedButton.icon(
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Google Sign-In (dummy)')),
                                );
                              },
                              icon: Image.asset(
                                'assets/images/google.png',
                                height: 18,
                                errorBuilder: (_, __, ___) =>
                                    const Icon(Icons.account_circle, color: Colors.red),
                              ),
                              label: const Text('Masuk dengan Google'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: Colors.black87,
                                side: const BorderSide(color: Colors.grey),
                              ),
                            ),
                            const SizedBox(height: 14),

                            // Email Field
                            TextFormField(
                              controller: emailCtrl,
                              decoration: const InputDecoration(
                                labelText: 'Masukkan Email',
                                border: OutlineInputBorder(),
                              ),
                              keyboardType: TextInputType.emailAddress,
                              validator: (v) {
                                if (v == null || v.isEmpty) return 'Email wajib diisi';
                                final emailRegex =
                                    RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
                                if (!emailRegex.hasMatch(v)) return 'Format email tidak valid';
                                return null;
                              },
                            ),
                            const SizedBox(height: 12),

                            // Password Field
                            TextFormField(
                              controller: passwordCtrl,
                              obscureText: obscure,
                              decoration: InputDecoration(
                                labelText: 'Masukkan Password',
                                border: const OutlineInputBorder(),
                                suffixIcon: IconButton(
                                  icon: Icon(
                                      obscure ? Icons.visibility_off : Icons.visibility),
                                  onPressed: () => setState(() => obscure = !obscure),
                                ),
                              ),
                              validator: (v) {
                                if (v == null || v.isEmpty) return 'Password wajib diisi';
                                if (v.length < 6) return 'Minimal 6 karakter';
                                return null;
                              },
                            ),
                            const SizedBox(height: 8),

                            // Pesan error login
                            if (errorMessage != null)
                              Text(
                                errorMessage!,
                                style: const TextStyle(color: Colors.red),
                              ),

                            // Checkbox reCAPTCHA
                            Row(
                              children: [
                                Checkbox(
                                  value: robotChecked,
                                  onChanged: (v) => setState(() => robotChecked = v ?? false),
                                ),
                                const Text("I'm not a robot"),
                                const Spacer(),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 6),
                                  decoration: BoxDecoration(
                                    border: Border.all(color: Colors.grey.shade300),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: const Text(
                                    'reCAPTCHA',
                                    style: TextStyle(fontSize: 12),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),

                            // Tombol Login
                            ElevatedButton(
                              onPressed: isValid && robotChecked ? _tryLogin : null,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: isValid && robotChecked
                                    ? const Color(0xFF00A86B)
                                    : Colors.grey.shade400,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 14),
                              ),
                              child: const Text(
                                'Masuk',
                                style: TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                            ),
                            const SizedBox(height: 12),

                            // Link ke Register
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text('Belum punya akun? '),
                                GestureDetector(
                                  onTap: () => Navigator.pushReplacementNamed(
                                      context, '/register'),
                                  child: const Text(
                                    'Daftar sekarang',
                                    style: TextStyle(
                                        color: Colors.blue,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ],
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
