import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'discussion_screen.dart';
import 'home_screen.dart';
import 'reflection_chat_screen.dart';

class ExamFeedbackScreen extends StatelessWidget {
  final List<int?> answers;
  final List<Map<String, dynamic>> questions;

  const ExamFeedbackScreen({
    super.key,
    required this.answers,
    required this.questions,
  });

  int _calculateScore() {
    int correct = 0;
    for (int i = 0; i < answers.length; i++) {
      if (answers[i] == questions[i]['correct']) {
        correct++;
      }
    }
    return correct;
  }

  String _getScoreMessage(int score, int total) {
    final percentage = (score / total * 100).round();
    if (percentage >= 90) return 'Excellent! You have mastered this topic!';
    if (percentage >= 80) return 'Great job! You have a solid understanding.';
    if (percentage >= 70) return 'Good work! Keep practicing to improve.';
    if (percentage >= 60) return 'Not bad! Review the material and try again.';
    return 'Keep studying! You can do better next time.';
  }

  Color _getScoreColor(int score, int total) {
    final percentage = (score / total * 100).round();
    if (percentage >= 80) return const Color(0xFF4CAF50);
    if (percentage >= 60) return const Color(0xFFFFC107);
    return const Color(0xFFE91E63);
  }

  @override
  Widget build(BuildContext context) {
    final score = _calculateScore();
    final total = questions.length;
    final percentage = (score / total * 100).round();

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: Text(
          'Exam Results',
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
            // Score Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Score Circle
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 120,
                        height: 120,
                        child: CircularProgressIndicator(
                          value: score / total,
                          strokeWidth: 8,
                          backgroundColor: Colors.grey[200],
                          valueColor: AlwaysStoppedAnimation<Color>(_getScoreColor(score, total)),
                        ),
                      ),
                      Column(
                        children: [
                          Text(
                            '$score',
                            style: GoogleFonts.poppins(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              color: _getScoreColor(score, total),
                            ),
                          ),
                          Text(
                            '/ $total',
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Your Score: $percentage%',
                    style: GoogleFonts.poppins(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF0050B3),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _getScoreMessage(score, total),
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      color: Colors.grey[600],
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            
            // AI Feedback Cards
            Text(
              'AI Feedback & Recommendations',
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF0050B3),
              ),
            ),
            const SizedBox(height: 16),
            
            _buildFeedbackCard(
              'Focus Areas',
              'Based on your performance, focus on:',
              [
                'Credit Risk Analysis',
                'Banking Regulations',
                'Risk Management Principles',
              ],
              const Color(0xFF0050B3),
            ),
            const SizedBox(height: 12),
            
            _buildFeedbackCard(
              'Strengths',
              'You performed well in:',
              [
                'Basic Banking Concepts',
                'Customer Service Principles',
                'Financial Analysis',
              ],
              const Color(0xFF4CAF50),
            ),
            const SizedBox(height: 12),
            
            _buildFeedbackCard(
              'Study Recommendations',
              'Recommended next steps:',
              [
                'Review Credit Risk Management module',
                'Practice with case studies',
                'Take the advanced banking course',
              ],
              const Color(0xFFFF9800),
            ),
            const SizedBox(height: 24),
            
            // Question Review
            Text(
              'Question Review',
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF0050B3),
              ),
            ),
            const SizedBox(height: 16),
            
            ...List.generate(questions.length, (index) {
              final question = questions[index];
              final userAnswer = answers[index];
              final correctAnswer = question['correct'];
              final isCorrect = userAnswer == correctAnswer;
              
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isCorrect ? const Color(0xFF4CAF50) : const Color(0xFFE91E63),
                    width: 1,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          isCorrect ? Icons.check_circle : Icons.cancel,
                          color: isCorrect ? const Color(0xFF4CAF50) : const Color(0xFFE91E63),
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Question ${index + 1}',
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF0050B3),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      question['question'],
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.grey[800],
                      ),
                    ),
                    const SizedBox(height: 8),
                    if (!isCorrect) ...[
                      Text(
                        'Your answer: ${question['options'][userAnswer ?? 0]}',
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: const Color(0xFFE91E63),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Correct answer: ${question['options'][correctAnswer]}',
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: const Color(0xFF4CAF50),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ],
                ),
              );
            }),
            
            const SizedBox(height: 24),
            
            // Action Buttons
            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => const HomeScreen()),
                      );
                    },
                    icon: const Icon(Icons.home),
                    label: Text(
                      'Home',
                      style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                    ),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      side: const BorderSide(color: Color(0xFF0050B3)),
                      foregroundColor: const Color(0xFF0050B3),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const ReflectionChatScreen()),
                      );
                    },
                    icon: const Icon(Icons.refresh),
                    label: Text(
                      'Reflect',
                      style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0050B3),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const DiscussionScreen(
                            examTitle: 'Exam Feedback', // pass your exam title or id here
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.chat_bubble_outline),
                    label: Text(
                      'Discussion',
                      style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1976D2),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),
            
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  // Retry exam functionality
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.refresh),
                label: Text(
                  'Retry Exam',
                  style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                ),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  side: const BorderSide(color: Color(0xFFFF9800)),
                  foregroundColor: const Color(0xFFFF9800),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeedbackCard(String title, String subtitle, List<String> items, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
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
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF0050B3),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),
          ...items.map((item) => Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Row(
              children: [
                const SizedBox(width: 16),
                Text(
                  '• ',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: color,
                  ),
                ),
                Expanded(
                  child: Text(
                    item,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.grey[700],
                    ),
                  ),
                ),
              ],
            ),
          )),
        ],
      ),
    );
  }
}
