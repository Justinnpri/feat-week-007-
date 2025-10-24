import 'api_service.dart';

class DashboardService {
  static Future<Map<String, dynamic>> getDashboardData() async {
    try {
      // Get data from API
      final dashboardData = await ApiService.getDashboardData();
      final featuredCourses = await ApiService.getFeaturedCourses();
      final popularCourses = await ApiService.getPopularCourses();
      
      // Combine all data
      return {
        ...dashboardData,
        'featured_courses': featuredCourses,
        'popular_courses': popularCourses,
      };
    } catch (e) {
      // Fallback to static data if API fails
      return {
        'user': {
          'name': 'John Doe',
          'email': 'john.doe@example.com',
          'profile_image': 'assets/images/header.jpg',
          'progress': '75',
        },
        'featured_courses': [
          {
            'id': 1,
            'title': 'Flutter untuk Pemula',
            'image': 'assets/images/flutter.png',
            'rating': '4.8',
            'price': '299.000',
            'instructor': 'John Doe',
            'duration': '12 jam',
          },
          {
            'id': 2,
            'title': 'UI/UX Design Fundamentals',
            'image': 'assets/images/uiux.png',
            'rating': '4.7',
            'price': '249.000',
            'instructor': 'Jane Smith',
            'duration': '10 jam',
          },
        ],
        'subscription_courses': [
          {
            'id': 4,
            'title': 'All-Access Subscription',
            'image': 'assets/images/subscription.png',
            'description': 'Akses semua kelas premium',
            'instructor': 'Luarsekolah Team',
          },
        ],
        'stats': {
          'completed_courses': 8,
          'total_courses': 12,
          'learning_hours': 45,
          'certificates': 3,
        }
      };
    }
  }
}