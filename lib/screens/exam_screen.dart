import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'exam_feedback_screen.dart';

class ExamScreen extends StatefulWidget {
  const ExamScreen({super.key});

  @override
  State<ExamScreen> createState() => _ExamScreenState();
}

class _ExamScreenState extends State<ExamScreen> {
  int _currentQuestionIndex = 0;
  int? _selectedAnswer;
  List<int?> _answers = List.filled(10, null);

  final List<Map<String, dynamic>> _questions = [
    {
      'question': 'What is the primary function of a commercial bank?',
      'options': [
        'To provide loans and accept deposits',
        'To regulate the economy',
        'To print money',
        'To manage government finances'
      ],
      'correct': 0,
    },
    {
      'question': 'Which type of risk is associated with borrowers defaulting on loans?',
      'options': [
        'Market risk',
        'Credit risk',
        'Operational risk',
        'Liquidity risk'
      ],
      'correct': 1,
    },
    {
      'question': 'What does KYC stand for in banking?',
      'options': [
        'Know Your Customer',
        'Keep Your Cash',
        'Know Your Credit',
        'Keep Your Capital'
      ],
      'correct': 0,
    },
    {
      'question': 'Which ratio measures a bank\'s ability to meet short-term obligations?',
      'options': [
        'Capital adequacy ratio',
        'Liquidity ratio',
        'Debt-to-equity ratio',
        'Return on equity'
      ],
      'correct': 1,
    },
    {
      'question': 'What is the main purpose of Basel III regulations?',
      'options': [
        'To increase bank profits',
        'To strengthen bank capital requirements',
        'To reduce bank competition',
        'To simplify banking operations'
      ],
      'correct': 1,
    },
    {
      'question': 'Which of the following is NOT a core banking function?',
      'options': [
        'Accepting deposits',
        'Providing loans',
        'Printing currency',
        'Processing payments'
      ],
      'correct': 2,
    },
    {
      'question': 'What does AML stand for?',
      'options': [
        'Asset Management and Liquidity',
        'Anti-Money Laundering',
        'Automated Market Liquidity',
        'Advanced Market Analysis'
      ],
      'correct': 1,
    },
    {
      'question': 'Which type of account typically offers the highest interest rate?',
      'options': [
        'Checking account',
        'Savings account',
        'Time deposit',
        'Current account'
      ],
      'correct': 2,
    },
    {
      'question': 'What is the purpose of a credit score?',
      'options': [
        'To determine interest rates',
        'To assess creditworthiness',
        'To track spending habits',
        'To prevent fraud'
      ],
      'correct': 1,
    },
    {
      'question': 'Which regulatory body oversees banking operations in most countries?',
      'options': [
        'Central Bank',
        'Stock Exchange',
        'Treasury Department',
        'Insurance Commission'
      ],
      'correct': 0,
    },
  ];

  void _selectAnswer(int answerIndex) {
    setState(() {
      _selectedAnswer = answerIndex;
      _answers[_currentQuestionIndex] = answerIndex;
    });
  }

  void _nextQuestion() {
    if (_currentQuestionIndex < _questions.length - 1) {
      setState(() {
        _currentQuestionIndex++;
        _selectedAnswer = _answers[_currentQuestionIndex];
      });
    } else {
      _submitExam();
    }
  }

  void _previousQuestion() {
    if (_currentQuestionIndex > 0) {
      setState(() {
        _currentQuestionIndex--;
        _selectedAnswer = _answers[_currentQuestionIndex];
      });
    }
  }

  void _submitExam() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ExamFeedbackScreen(
          answers: _answers,
          questions: _questions,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = _questions[_currentQuestionIndex];
    final progress = (_currentQuestionIndex + 1) / _questions.length;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: Text(
          'Exam - Question ${_currentQuestionIndex + 1} of ${_questions.length}',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xFF0050B3),
        elevation: 0,
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '${(progress * 100).toInt()}%',
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Progress Bar
          Container(
            width: double.infinity,
            height: 4,
            color: Colors.grey[200],
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.transparent,
              valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF0050B3)),
            ),
          ),
          
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Question Card
                  Container(
                    width: double.infinity,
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
                          'Question ${_currentQuestionIndex + 1}',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF0050B3),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          currentQuestion['question'],
                          style: GoogleFonts.poppins(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey[800],
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  // Options
                  Expanded(
                    child: ListView.builder(
                      itemCount: currentQuestion['options'].length,
                      itemBuilder: (context, index) {
                        final option = currentQuestion['options'][index];
                        final isSelected = _selectedAnswer == index;
                        
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: GestureDetector(
                            onTap: () => _selectAnswer(index),
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: isSelected ? const Color(0xFF0050B3).withOpacity(0.1) : Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: isSelected ? const Color(0xFF0050B3) : Colors.grey[300]!,
                                  width: isSelected ? 2 : 1,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 24,
                                    height: 24,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: isSelected ? const Color(0xFF0050B3) : Colors.grey[400]!,
                                        width: 2,
                                      ),
                                      color: isSelected ? const Color(0xFF0050B3) : Colors.transparent,
                                    ),
                                    child: isSelected
                                        ? const Icon(Icons.check, size: 16, color: Colors.white)
                                        : null,
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: Text(
                                      option,
                                      style: GoogleFonts.poppins(
                                        fontSize: 16,
                                        color: isSelected ? const Color(0xFF0050B3) : Colors.grey[800],
                                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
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
                  ),
                  
                  // Navigation Buttons
                  Row(
                    children: [
                      if (_currentQuestionIndex > 0)
                        Expanded(
                          child: OutlinedButton(
                            onPressed: _previousQuestion,
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              side: const BorderSide(color: Color(0xFF0050B3)),
                              foregroundColor: const Color(0xFF0050B3),
                            ),
                            child: Text(
                              'Previous',
                              style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                            ),
                          ),
                        ),
                      if (_currentQuestionIndex > 0) const SizedBox(width: 16),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: _selectedAnswer != null ? _nextQuestion : null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF0050B3),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                          child: Text(
                            _currentQuestionIndex == _questions.length - 1 ? 'Submit' : 'Next',
                            style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
