import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'edit_profile_page.dart';
import 'kelas_dashboard.dart';
import 'settings_page.dart';
import 'utils/page_transitions.dart';
import 'services/dashboard_service.dart';

class HomePage extends StatefulWidget {
  final VoidCallback onToggleTheme;
  final bool isDarkMode;
  final void Function(String)? onLanguageChange;

  const HomePage({
    super.key,
    required this.onToggleTheme,
    required this.isDarkMode,
    this.onLanguageChange,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  final PageController _pageController = PageController();

  List<Widget> get _pages {
    return [
      _BerandaPage(
        isDarkMode: widget.isDarkMode,
        onNavigateToEditProfile: _navigateToEditProfile,
      ),
      KelasDashboardPage(isDarkMode: widget.isDarkMode),  
      _KoinPage(isDarkMode: widget.isDarkMode),
      SettingsPage(
        isDarkMode: widget.isDarkMode,
        onToggleTheme: widget.onToggleTheme,
        onLanguageChange: widget.onLanguageChange ?? (String lang) {},
      ),
    ];
  }

  void _onNavTap(int index) {
    if (_selectedIndex != index) {
      setState(() => _selectedIndex = index);
      _pageController.animateToPage(
        index,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  void _navigateToEditProfile(BuildContext context) {
    Navigator.push(
      context,
      PageTransitions.slideFade(const EditProfilePage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.isDarkMode ? Colors.grey.shade900 : Colors.grey.shade50,
      body: PageView(
        controller: _pageController,
        onPageChanged: (int index) {
          setState(() => _selectedIndex = index);
        },
        physics: const BouncingScrollPhysics(),
        children: _pages,
      ),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildBottomNavBar() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: _onNavTap,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: const Color(0xFF00A86B),
          unselectedItemColor: Colors.grey.shade600,
          showUnselectedLabels: true,
          backgroundColor: widget.isDarkMode ? Colors.grey.shade800 : Colors.white,
          elevation: 0,
          selectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 12,
          ),
          unselectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.normal,
            fontSize: 12,
          ),
          items: [
            _buildNavItem(Icons.home_rounded, 'Beranda', 0),
            _buildNavItem(Icons.school_rounded, 'Kelas', 1),
            _buildNavItem(Icons.monetization_on_rounded, 'Koin LS', 2),
            _buildNavItem(Icons.person_rounded, 'Akun', 3),
          ],
        ),
      ),
    );
  }

  BottomNavigationBarItem _buildNavItem(IconData icon, String label, int index) {
    final bool isSelected = _selectedIndex == index;
    
    return BottomNavigationBarItem(
      icon: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isSelected 
              ? const Color(0xFF00A86B).withOpacity(0.15)
              : Colors.transparent,
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          size: 24,
          color: isSelected ? const Color(0xFF00A86B) : Colors.grey.shade600,
        ),
      ),
      activeIcon: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: const Color(0xFF00A86B).withOpacity(0.15),
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          size: 24,
          color: const Color(0xFF00A86B),
        ),
      ),
      label: label,
    );
  }
}

// HALAMAN SEMENTARA UNTUK NAVIGASI
class _AllSubscriptionPage extends StatelessWidget {
  const _AllSubscriptionPage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Semua Langganan'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: const Center(
        child: Text('Halaman Semua Langganan'),
      ),
    );
  }
}

class _AllPopularCoursesPage extends StatelessWidget {
  const _AllPopularCoursesPage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kelas Terpopuler'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: const Center(
        child: Text('Halaman Semua Kelas Terpopuler'),
      ),
    );
  }
}

class _CourseDetailPage extends StatelessWidget {
  final String courseTitle;
  final bool isDarkMode;

  const _CourseDetailPage({
    required this.courseTitle,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(courseTitle),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Center(
        child: Text('Detail Kursus: $courseTitle'),
      ),
    );
  }
}

class _BannerDetailPage extends StatelessWidget {
  final String imagePath;
  final bool isDarkMode;

  const _BannerDetailPage({
    required this.imagePath,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Center(
        child: Image.asset(imagePath),
      ),
    );
  }
}

class _PrakerjaPage extends StatelessWidget {
  const _PrakerjaPage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Prakerja'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: const Center(
        child: Text('Halaman Prakerja'),
      ),
    );
  }
}

class _MagangPage extends StatelessWidget {
  const _MagangPage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Magang+'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: const Center(
        child: Text('Halaman Magang+'),
      ),
    );
  }
}

class _SubscribePage extends StatelessWidget {
  const _SubscribePage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Subscribe'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: const Center(
        child: Text('Halaman Subscribe'),
      ),
    );
  }
}

class _LainnyaPage extends StatelessWidget {
  const _LainnyaPage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lainnya'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: const Center(
        child: Text('Halaman Lainnya'),
      ),
    );
  }
}

class _VoucherPage extends StatelessWidget {
  const _VoucherPage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Redeem Voucher'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: const Center(
        child: Text('Halaman Redeem Voucher'),
      ),
    );
  }
}

// HALAMAN KOIN
class _KoinPage extends StatelessWidget {
  final bool isDarkMode;

  const _KoinPage({required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: isDarkMode ? Colors.grey.shade900 : Colors.grey.shade50,
      body: Center(
        child: Text(
          'Halaman Koin LS',
          style: TextStyle(
            color: isDarkMode ? Colors.white : Colors.black,
          ),
        ),
      ),
    );
  }
}

// BERANDA PAGE DENGAN INTEGRASI API + FITUR LENGKAP
class _BerandaPage extends StatefulWidget {
  final bool isDarkMode;
  final Function(BuildContext) onNavigateToEditProfile;

  const _BerandaPage({
    required this.isDarkMode,
    required this.onNavigateToEditProfile,
  });

  @override
  State<_BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<_BerandaPage> {
  int _currentBannerIndex = 0;
  
  // State untuk data API
  Map<String, dynamic>? _dashboardData;
  bool _isLoading = true;
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _loadDashboardData();
  }

  Future<void> _loadDashboardData() async {
    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    try {
      final data = await DashboardService.getDashboardData();
      setState(() {
        _dashboardData = data;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = 'Gagal memuat data. Periksa koneksi internet Anda.';
        _isLoading = false;
      });
    }
  }

  Future<void> _refreshData() async {
    await _loadDashboardData();
  }

  void _navigateToCourseDetail(BuildContext context, String courseTitle) {
    Navigator.push(
      context,
      PageTransitions.scale(
        _CourseDetailPage(courseTitle: courseTitle, isDarkMode: widget.isDarkMode),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return _buildLoadingScreen();
    }

    if (_errorMessage.isNotEmpty) {
      return _buildErrorScreen();
    }

    return _buildBerandaContent();
  }

  Widget _buildLoadingScreen() {
    return Scaffold(
      backgroundColor: widget.isDarkMode ? Colors.grey.shade900 : Colors.grey.shade50,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // Loading Header
              Container(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF00A86B), Color(0xFF4FC58B)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 22,
                      backgroundColor: Colors.white,
                      child: CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF00A86B)),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 120,
                          height: 16,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.7),
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          width: 80,
                          height: 12,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.5),
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const Center(
                child: Column(
                  children: [
                    CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF00A86B)),
                    ),
                    SizedBox(height: 16),
                    Text('Memuat data...'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildErrorScreen() {
    return Scaffold(
      backgroundColor: widget.isDarkMode ? Colors.grey.shade900 : Colors.grey.shade50,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.error_outline,
                size: 64,
                color: Colors.red.shade400,
              ),
              const SizedBox(height: 16),
              Text(
                _errorMessage,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: widget.isDarkMode ? Colors.white : Colors.black,
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _loadDashboardData,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00A86B),
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
                child: const Text(
                  'Coba Lagi',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBerandaContent() {
    final Map<String, dynamic> userData = _dashboardData?['user'] ?? {};
    final List<dynamic> featuredCourses = _dashboardData?['featured_courses'] ?? [];
    final List<dynamic> subscriptionCourses = _dashboardData?['subscription_courses'] ?? [];
    final List<dynamic> banners = _dashboardData?['banners'] ?? [];
    final Map<String, dynamic> stats = _dashboardData?['stats'] ?? {};

    return Scaffold(
      backgroundColor: widget.isDarkMode ? Colors.grey.shade900 : Colors.grey.shade50,
      body: RefreshIndicator(
        onRefresh: _refreshData,
        color: const Color(0xFF00A86B),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header dengan data dari API
                GestureDetector(
                  onTap: () {
                    widget.onNavigateToEditProfile(context);
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF00A86B), Color(0xFF4FC58B)],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Hero(
                              tag: 'profile_avatar',
                              child: CircleAvatar(
                                radius: 22,
                                backgroundImage: AssetImage(
                                  userData['profile_image']?.toString() ?? 'assets/images/header.jpg'
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Halo, ${(userData['name']?.toString() ?? 'User').split(' ').first} 👋',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                                Text(
                                  userData['email']?.toString() ?? '',
                                  style: TextStyle(
                                    color: Colors.white.withOpacity(0.8),
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        // Progress dari API
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            children: [
                              Text(
                                '${userData['progress']?.toString() ?? '0'}%',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                              Text(
                                'Progress',
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.8),
                                  fontSize: 10,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Stats Overview
                _buildStatsOverview(stats),

                const SizedBox(height: 20),

                // Banner Carousel dari API
                if (banners.isNotEmpty) ...[
                  CarouselSlider(
                    options: CarouselOptions(
                      height: 140,
                      autoPlay: true,
                      enlargeCenterPage: true,
                      viewportFraction: 0.9,
                      autoPlayInterval: const Duration(seconds: 3),
                      onPageChanged: (int index, _) {
                        setState(() => _currentBannerIndex = index);
                      },
                    ),
                    items: banners.map((banner) {
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            PageTransitions.scale(
                              _BannerDetailPage(
                                imagePath: banner['image'] ?? 'assets/images/banner.png',
                                isDarkMode: widget.isDarkMode,
                              ),
                            ),
                          );
                        },
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              image: DecorationImage(
                                image: AssetImage(banner['image'] ?? 'assets/images/banner.png'),
                                fit: BoxFit.cover,
                              ),
                            ),
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                gradient: LinearGradient(
                                  begin: Alignment.bottomCenter,
                                  end: Alignment.topCenter,
                                  colors: [
                                    Colors.black.withOpacity(0.7),
                                    Colors.transparent,
                                  ],
                                ),
                              ),
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.end,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    banner['title'] ?? 'Promo',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    banner['description'] ?? '',
                                    style: const TextStyle(
                                      color: Colors.white70,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 10),

                  // Banner Indicator
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: banners.asMap().entries.map((entry) {
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        width: _currentBannerIndex == entry.key ? 10 : 8,
                        height: 8,
                        margin: const EdgeInsets.symmetric(horizontal: 3),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                          color: _currentBannerIndex == entry.key
                              ? const Color(0xFF00A86B)
                              : Colors.grey.shade400,
                        ),
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 24),
                ],

                // 📚 Program dari Luarsekolah (YANG INI HILANG)
                Text(
                  'Program dari Luarsekolah',
                  style: TextStyle(
                    fontSize: 16, 
                    fontWeight: FontWeight.bold, 
                    color: widget.isDarkMode ? Colors.white : Colors.black
                  ),
                ),
                const SizedBox(height: 12),

                GridView.count(
                  crossAxisCount: 4,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  children: [
                    _MenuItem(
                      image: 'assets/images/prakerja.png', 
                      label: 'Prakerja', 
                      isDarkMode: widget.isDarkMode,
                      onTap: () {
                        Navigator.push(
                          context,
                          PageTransitions.slide(const _PrakerjaPage()),
                        );
                      },
                    ),
                    _MenuItem(
                      image: 'assets/images/magang.png', 
                      label: 'Magang+', 
                      isDarkMode: widget.isDarkMode,
                      onTap: () {
                        Navigator.push(
                          context,
                          PageTransitions.slide(const _MagangPage()),
                        );
                      },
                    ),
                    _MenuItem(
                      image: 'assets/images/subs.png', 
                      label: 'Subscribe', 
                      isDarkMode: widget.isDarkMode,
                      onTap: () {
                        Navigator.push(
                          context,
                          PageTransitions.slide(const _SubscribePage()),
                        );
                      },
                    ),
                    _MenuItem(
                      image: 'assets/images/lainnya.png', 
                      label: 'Lainnya', 
                      isDarkMode: widget.isDarkMode,
                      onTap: () {
                        Navigator.push(
                          context,
                          PageTransitions.scale(const _LainnyaPage()),
                        );
                      },
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // 🎟 Redeem Voucher (YANG INI HILANG)
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      PageTransitions.bottomToTop(const _VoucherPage()),
                    );
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: widget.isDarkMode ? Colors.grey.shade800 : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.06),
                          blurRadius: 6,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Redeem Voucher Prakerja',
                          style: TextStyle(
                            fontWeight: FontWeight.bold, 
                            fontSize: 14, 
                            color: widget.isDarkMode ? Colors.white : Colors.black
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Kamu punya voucher Prakerja? Tukarkan dengan kelas pilihanmu!',
                          style: TextStyle(
                            color: widget.isDarkMode ? Colors.grey.shade400 : Colors.grey, 
                            fontSize: 12
                          ),
                        ),
                        const SizedBox(height: 10),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                PageTransitions.bottomToTop(const _VoucherPage()),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF00A86B),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 12),
                            ),
                            child: const Text('Masukkan Voucher Prakerja'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // Kelas Terpopuler dari API
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Kelas Terpopuler',
                      style: TextStyle(
                        fontSize: 16, 
                        fontWeight: FontWeight.bold, 
                        color: widget.isDarkMode ? Colors.white : Colors.black
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          PageTransitions.slide(const _AllPopularCoursesPage()),
                        );
                      },
                      child: const Text(
                        'Lihat Semua',
                        style: TextStyle(color: Color(0xFF00A86B)),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _HorizontalKelasList(
                  isDarkMode: widget.isDarkMode,
                  onCourseTap: _navigateToCourseDetail,
                  courses: featuredCourses,
                ),

                const SizedBox(height: 24),

                // Kelas Langganan dari API
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Kelas Langganan',
                      style: TextStyle(
                        fontSize: 16, 
                        fontWeight: FontWeight.bold, 
                        color: widget.isDarkMode ? Colors.white : Colors.black
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          PageTransitions.slide(const _AllSubscriptionPage()),
                        );
                      },
                      child: const Text(
                        'Lihat Semua',
                        style: TextStyle(color: Color(0xFF00A86B)),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _HorizontalKelasLangganan(
                  isDarkMode: widget.isDarkMode,
                  onCourseTap: _navigateToCourseDetail,
                  courses: subscriptionCourses,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatsOverview(Map<String, dynamic> stats) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: widget.isDarkMode ? Colors.grey.shade800 : Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem(
            'Kelas Selesai',
            '${stats['completed_courses'] ?? 0}/${stats['total_courses'] ?? 0}',
            Icons.check_circle,
            Colors.green,
          ),
          _buildStatItem(
            'Jam Belajar',
            '${stats['learning_hours'] ?? 0} jam',
            Icons.access_time,
            Colors.blue,
          ),
          _buildStatItem(
            'Sertifikat',
            '${stats['certificates'] ?? 0}',
            Icons.card_membership,
            Colors.orange,
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String title, String value, IconData icon, Color color) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: widget.isDarkMode ? Colors.white : Colors.black,
          ),
        ),
        Text(
          title,
          style: TextStyle(
            fontSize: 10,
            color: widget.isDarkMode ? Colors.grey.shade400 : Colors.grey.shade600,
          ),
        ),
      ],
    );
  }
}


class _MenuItem extends StatelessWidget {
  final String image;
  final String label;
  final bool isDarkMode;
  final VoidCallback onTap;

  const _MenuItem({
    required this.image, 
    required this.label, 
    required this.isDarkMode,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            height: 52,
            width: 52,
            decoration: BoxDecoration(
              color: isDarkMode ? Colors.grey.shade700 : const Color(0xFFF3F7F5),
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            padding: const EdgeInsets.all(8),
            child: Image.asset(image, fit: BoxFit.contain),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12, 
              fontWeight: FontWeight.w500,
              color: isDarkMode ? Colors.white : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}

// KELAS TERPOPULER DENGAN DATA API
class _HorizontalKelasList extends StatelessWidget {
  final bool isDarkMode;
  final Function(BuildContext, String) onCourseTap;
  final List<dynamic> courses;

  const _HorizontalKelasList({
    required this.isDarkMode,
    required this.onCourseTap,
    required this.courses,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 230,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: courses.length,
        itemBuilder: (BuildContext context, int index) {
          final course = courses[index];
          return GestureDetector(
            onTap: () => onCourseTap(context, course['title']?.toString() ?? 'No Title'),
            child: Container(
              width: 220,
              margin: const EdgeInsets.only(right: 12),
              decoration: BoxDecoration(
                color: isDarkMode ? Colors.grey.shade800 : Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 6),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                    child: Image.asset(
                      course['image']?.toString() ?? 'assets/images/placeholder.png',
                      height: 110, 
                      width: double.infinity, 
                      fit: BoxFit.cover
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          course['title']?.toString() ?? 'No Title',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: isDarkMode ? Colors.white : Colors.black,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            const Icon(Icons.star, color: Colors.amber, size: 14),
                            const SizedBox(width: 4),
                            Text('${course['rating']?.toString() ?? '0.0'}'),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Rp ${course['price']?.toString() ?? '0'}',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF00A86B),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// KELAS LANGGANAN DENGAN DATA API
class _HorizontalKelasLangganan extends StatelessWidget {
  final bool isDarkMode;
  final Function(BuildContext, String) onCourseTap;
  final List<dynamic> courses;

  const _HorizontalKelasLangganan({
    required this.isDarkMode,
    required this.onCourseTap,
    required this.courses,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 170,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: courses.length,
        itemBuilder: (BuildContext context, int index) {
          final course = courses[index];
          return GestureDetector(
            onTap: () => onCourseTap(context, course['title']?.toString() ?? 'No Title'),
            child: Container(
              width: 220,
              margin: const EdgeInsets.only(right: 12),
              decoration: BoxDecoration(
                color: isDarkMode ? Colors.grey.shade800 : Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 6),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                    child: Image.asset(
                      course['image']?.toString() ?? 'assets/images/placeholder.png',
                      height: 90, 
                      width: double.infinity, 
                      fit: BoxFit.cover
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          course['description']?.toString() ?? '',
                          style: TextStyle(
                            fontSize: 12, 
                            color: isDarkMode ? Colors.grey.shade400 : Colors.grey,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          course['title']?.toString() ?? 'No Title',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: isDarkMode ? Colors.white : Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}