import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'course_detail_screen.dart';

class CoursesScreen extends StatelessWidget {
  const CoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: Text(
          'Courses',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xFF0050B3),
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _courses.length,
        itemBuilder: (context, index) {
          final course = _courses[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CourseDetailScreen(
                      courseTitle: course['title'],
                      courseDescription: course['description'],
                      progress: course['progress'],
                    ),
                  ),
                );
              },
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.4),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            color: course['color'].withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            course['icon'],
                            color: course['color'],
                            size: 28,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                course['title'],
                                style: GoogleFonts.poppins(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: const Color(0xFF0050B3),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                course['description'],
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    
                    // Progress Bar
                    Row(
                      children: [
                        Expanded(
                          child: LinearProgressIndicator(
                            value: course['progress'] / 100,
                            backgroundColor: Colors.grey[200],
                            valueColor: AlwaysStoppedAnimation<Color>(course['color']),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          '${course['progress']}%',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF0050B3),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    
                    // Start Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CourseDetailScreen(
                                courseTitle: course['title'],
                                courseDescription: course['description'],
                                progress: course['progress'],
                              ),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: course['color'],
                          foregroundColor: Colors.white,
                        ),
                        child: Text(
                          course['progress'] == 0 ? 'Start Course' : 'Continue Course',
                          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// Mock data for courses
final List<Map<String, dynamic>> _courses = [
  {
    'title': 'Basics of Banking',
    'description': 'Learn the fundamental principles of banking operations',
    'icon': Icons.account_balance,
    'color': const Color(0xFF0050B3),
    'progress': 75,
  },
  {
    'title': 'Credit Analysis',
    'description': 'Master the art of credit risk assessment and analysis',
    'icon': Icons.credit_card,
    'color': const Color(0xFF4CAF50),
    'progress': 45,
  },
  {
    'title': 'Trade Finance',
    'description': 'Understand international trade and financing mechanisms',
    'icon': Icons.trending_up,
    'color': const Color(0xFFFF9800),
    'progress': 0,
  },
  {
    'title': 'Risk Management',
    'description': 'Learn to identify and manage various banking risks',
    'icon': Icons.security,
    'color': const Color(0xFF9C27B0),
    'progress': 90,
  },
  {
    'title': 'Regulatory Compliance',
    'description': 'Stay updated with banking regulations and compliance',
    'icon': Icons.gavel,
    'color': const Color(0xFFE91E63),
    'progress': 30,
  },
  {
    'title': 'Digital Banking',
    'description': 'Explore the future of banking technology and innovation',
    'icon': Icons.phone_android,
    'color': const Color(0xFF00BCD4),
    'progress': 60,
  },
];
