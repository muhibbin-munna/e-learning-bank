import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'lesson_screen.dart';

class CourseDetailScreen extends StatelessWidget {
  final String courseTitle;
  final String courseDescription;
  final int progress;

  const CourseDetailScreen({
    super.key,
    required this.courseTitle,
    required this.courseDescription,
    this.progress = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: Text(
          courseTitle,
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xFF0050B3),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Course Banner
            Container(
              width: double.infinity,
              height: 200,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF0050B3), Color(0xFF1976D2)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Stack(
                children: [
                  Positioned(
                    right: -20,
                    top: -20,
                    child: Icon(
                      Icons.account_balance,
                      size: 120,
                      color: Colors.white.withOpacity(0.1),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          courseTitle,
                          style: GoogleFonts.poppins(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          courseDescription,
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            
            // Progress Card
            Container(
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
                  Text(
                    'Course Progress',
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF0050B3),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: LinearProgressIndicator(
                          value: progress / 100,
                          backgroundColor: Colors.grey[200],
                          valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF0050B3)),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        '$progress%',
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF0050B3),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            
            // Lessons List
            Text(
              'Course Lessons',
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF0050B3),
              ),
            ),
            const SizedBox(height: 16),
            
            ...List.generate(_lessons.length, (index) {
              final lesson = _lessons[index];
              final isCompleted = index < (progress / 10);
              final isLocked = index > (progress / 10);
              
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: GestureDetector(
                  onTap: isLocked ? null : () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => LessonScreen(
                          lessonTitle: lesson['title']!,
                          lessonContent: lesson['content']!,
                          lessonNumber: index + 1,
                        ),
                      ),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: isCompleted 
                          ? Border.all(color: const Color(0xFF4CAF50), width: 2)
                          : null,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.4),
                          blurRadius: 5,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: isCompleted
                                ? const Color(0xFF4CAF50)
                                : isLocked
                                    ? Colors.grey[300]
                                    : const Color(0xFF0050B3),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Icon(
                            isCompleted
                                ? Icons.check
                                : isLocked
                                    ? Icons.lock
                                    : Icons.play_arrow,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                lesson['title']!,
                                style: GoogleFonts.poppins(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: isLocked ? Colors.grey[400] : const Color(0xFF0050B3),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                lesson['duration']!,
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (isCompleted)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: const Color(0xFF4CAF50),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              'Completed',
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              );
            }),
            
            const SizedBox(height: 24),
            
            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      // Navigate to first available lesson
                      final firstAvailableLesson = (progress / 10).floor();
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => LessonScreen(
                            lessonTitle: _lessons[firstAvailableLesson]['title']!,
                            lessonContent: _lessons[firstAvailableLesson]['content']!,
                            lessonNumber: firstAvailableLesson + 1,
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.play_circle_fill),
                    label: Text(
                      'Start Lesson',
                      style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      // Navigate to exam screen
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Exam feature coming soon!')),
                      );
                    },
                    icon: const Icon(Icons.quiz),
                    label: Text(
                      'Take Exam',
                      style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                    ),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFF0050B3)),
                      foregroundColor: const Color(0xFF0050B3),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// Mock lessons data
final List<Map<String, String>> _lessons = [
  {
    'title': 'Introduction to Banking Fundamentals',
    'content': 'This lesson covers the basic principles of banking, including the role of banks in the economy, types of banks, and core banking functions.',
    'duration': '15 min',
  },
  {
    'title': 'Banking Operations and Services',
    'content': 'Learn about various banking operations including deposits, loans, payment systems, and customer service protocols.',
    'duration': '20 min',
  },
  {
    'title': 'Risk Management in Banking',
    'content': 'Understand different types of risks in banking including credit risk, market risk, operational risk, and how to manage them.',
    'duration': '18 min',
  },
  {
    'title': 'Regulatory Framework',
    'content': 'Explore the regulatory environment that governs banking operations and compliance requirements.',
    'duration': '22 min',
  },
  {
    'title': 'Digital Banking and Technology',
    'content': 'Discover how technology is transforming banking and the future of digital financial services.',
    'duration': '16 min',
  },
  {
    'title': 'Customer Relationship Management',
    'content': 'Learn effective strategies for managing customer relationships and building long-term banking partnerships.',
    'duration': '14 min',
  },
  {
    'title': 'Financial Analysis and Reporting',
    'content': 'Master the skills of financial analysis, reporting, and interpretation of banking metrics.',
    'duration': '25 min',
  },
  {
    'title': 'Ethics and Professional Standards',
    'content': 'Understand the ethical considerations and professional standards expected in the banking industry.',
    'duration': '12 min',
  },
  {
    'title': 'Case Studies and Real-world Applications',
    'content': 'Apply your knowledge through real-world case studies and practical banking scenarios.',
    'duration': '30 min',
  },
  {
    'title': 'Final Assessment and Certification',
    'content': 'Complete your learning journey with a comprehensive assessment and earn your certification.',
    'duration': '45 min',
  },
];
