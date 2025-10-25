import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'contest_result_screen.dart';

class ContestExamScreen extends StatefulWidget {
  final String contestTitle;
  final String contestType;

  const ContestExamScreen({
    super.key,
    required this.contestTitle,
    required this.contestType,
  });

  @override
  State<ContestExamScreen> createState() => _ContestExamScreenState();
}

class _ContestExamScreenState extends State<ContestExamScreen> {
  int _currentQuestionIndex = 0;
  int? _selectedAnswer;
  List<int?> _answers = List.filled(15, null);
  int _timeRemaining = 900; // 15 minutes in seconds
  bool _isTimerRunning = true;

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
    // Add more questions...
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
    {
      'question': 'What is the primary purpose of a bank\'s capital?',
      'options': [
        'To pay dividends to shareholders',
        'To absorb losses and maintain solvency',
        'To fund new branches',
        'To invest in technology'
      ],
      'correct': 1,
    },
    {
      'question': 'Which type of loan has the highest risk for banks?',
      'options': [
        'Secured loans',
        'Unsecured loans',
        'Government bonds',
        'Corporate bonds'
      ],
      'correct': 1,
    },
    {
      'question': 'What is the purpose of a bank\'s reserve requirement?',
      'options': [
        'To earn interest',
        'To maintain liquidity and stability',
        'To reduce competition',
        'To increase profits'
      ],
      'correct': 1,
    },
    {
      'question': 'Which of the following is a type of market risk?',
      'options': [
        'Credit risk',
        'Operational risk',
        'Interest rate risk',
        'Liquidity risk'
      ],
      'correct': 2,
    },
    {
      'question': 'What is the main function of a central bank?',
      'options': [
        'To provide loans to individuals',
        'To regulate money supply and oversee banking system',
        'To manage corporate finances',
        'To provide insurance services'
      ],
      'correct': 1,
    },
  ];

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    Future.delayed(const Duration(seconds: 1), () {
      if (_isTimerRunning && _timeRemaining > 0) {
        setState(() {
          _timeRemaining--;
        });
        _startTimer();
      } else if (_timeRemaining == 0) {
        _submitContest();
      }
    });
  }

  String _formatTime(int seconds) {
    final minutes = seconds ~/ 60;
    final remainingSeconds = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }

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
      _submitContest();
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

  void _submitContest() {
    setState(() {
      _isTimerRunning = false;
    });
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ContestResultScreen(
          contestTitle: widget.contestTitle,
          contestType: widget.contestType,
          answers: _answers,
          questions: _questions,
          timeTaken: 900 - _timeRemaining,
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
          widget.contestTitle,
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
              color: _timeRemaining < 300 ? Colors.red : Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.timer,
                  size: 16,
                  color: _timeRemaining < 300 ? Colors.white : Colors.white,
                ),
                const SizedBox(width: 4),
                Text(
                  _formatTime(_timeRemaining),
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: _timeRemaining < 300 ? Colors.white : Colors.white,
                  ),
                ),
              ],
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
                  // Question Counter
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0050B3).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'Question ${_currentQuestionIndex + 1} of ${_questions.length}',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF0050B3),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  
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
                    child: Text(
                      currentQuestion['question'],
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[800],
                        height: 1.4,
                      ),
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
                            _currentQuestionIndex == _questions.length - 1 ? 'Submit Contest' : 'Next',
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
