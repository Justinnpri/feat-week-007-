import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';
  
  static Future<Map<String, dynamic>> getDashboardData() async {
    try {
      // Simulasi data dashboard dari API
      final response = await http.get(Uri.parse('$baseUrl/users/1'));
      
      if (response.statusCode == 200) {
        final userData = json.decode(response.body);
        
        // Data statis untuk simulasi (dalam real project ini akan dari API)
        return {
          'user': {
            'name': userData['name'],
            'email': userData['email'],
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
            {
              'id': 3,
              'title': 'Data Science Dasar',
              'image': 'assets/images/datascience.png',
              'rating': '4.9',
              'price': '399.000',
              'instructor': 'Mike Johnson',
              'duration': '15 jam',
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
            {
              'id': 5,
              'title': 'Tech Master Bundle',
              'image': 'assets/images/techbundle.png',
              'description': 'Paket lengkap programming',
              'instructor': 'Expert Developers',
            },
            {
              'id': 6,
              'title': 'Design Pro Package',
              'image': 'assets/images/designpackage.png',
              'description': 'Kelas design terbaik',
              'instructor': 'Professional Designers',
            },
          ],
          'banners': [
            {
              'id': 1,
              'image': 'assets/images/banner.png',
              'title': 'Promo Spesial',
              'description': 'Diskon hingga 50%',
            },
            {
              'id': 2,
              'image': 'assets/images/bdart.png',
              'title': 'Kelas Baru',
              'description': 'Materi terupdate 2024',
            },
            {
              'id': 3,
              'image': 'assets/images/belajarswift.png',
              'title': 'Bootcamp Intensif',
              'description': 'Siap kerja dalam 3 bulan',
            },
          ],
          'stats': {
            'completed_courses': 8,
            'total_courses': 12,
            'learning_hours': 45,
            'certificates': 3,
          }
        };
      } else {
        throw Exception('Failed to load dashboard data');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
  
  static Future<List<dynamic>> getFeaturedCourses() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/posts?_limit=3'));
      
      if (response.statusCode == 200) {
        final posts = json.decode(response.body);
        // Transform API data to match our app structure
        return posts.asMap().entries.map((entry) {
          final index = entry.key;
          final post = entry.value;
          return {
            'id': post['id'],
            'title': post['title'] ?? 'Course Title',
            'image': 'assets/images/course${index + 1}.png',
            'rating': (4.5 + (index * 0.1)).toStringAsFixed(1),
            'price': '${(299 - (index * 50)).toString()}.000',
            'instructor': 'Instructor ${index + 1}',
            'duration': '${10 + index} jam',
          };
        }).toList();
      } else {
        throw Exception('Failed to load featured courses');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
  
  static Future<List<dynamic>> getPopularCourses() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/posts?_limit=5'));
      
      if (response.statusCode == 200) {
        final posts = json.decode(response.body);
        return posts.asMap().entries.map((entry) {
          final index = entry.key;
          final post = entry.value;
          return {
            'id': post['id'],
            'title': post['title'] ?? 'Popular Course',
            'image': 'assets/images/popular${index + 1}.png',
            'rating': (4.7 + (index * 0.05)).toStringAsFixed(1),
            'price': '${(199 - (index * 20)).toString()}.000',
            'students': (1000 + (index * 200)).toString(),
          };
        }).toList();
      } else {
        throw Exception('Failed to load popular courses');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}