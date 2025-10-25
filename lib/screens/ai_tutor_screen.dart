import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AiTutorScreen extends StatefulWidget {
  const AiTutorScreen({super.key});

  @override
  State<AiTutorScreen> createState() => _AiTutorScreenState();
}

class _AiTutorScreenState extends State<AiTutorScreen> {
  final TextEditingController _messageController = TextEditingController();
  final List<Map<String, dynamic>> _messages = [
    {
      'text': 'Hello! I\'m your AI Banking Tutor. How can I help you today?',
      'isUser': false,
      'timestamp': DateTime.now().subtract(const Duration(minutes: 5)),
    },
    {
      'text': 'Hi! Can you explain credit risk analysis?',
      'isUser': true,
      'timestamp': DateTime.now().subtract(const Duration(minutes: 4)),
    },
    {
      'text': 'Credit risk analysis is the process of evaluating the likelihood that a borrower will default on their loan obligations. It involves assessing factors like credit history, income stability, debt-to-income ratio, and collateral value. Would you like me to explain any specific aspect in detail?',
      'isUser': false,
      'timestamp': DateTime.now().subtract(const Duration(minutes: 3)),
    },
  ];

  final List<String> _quickPrompts = [
    'Explain Credit Risk',
    'Summarize Trade Finance',
    'Quiz me on Banking Basics',
    'What is Basel III?',
    'Explain Liquidity Ratios',
    'Help with KYC Process',
  ];

  void _sendMessage(String text) {
    if (text.trim().isNotEmpty) {
      setState(() {
        _messages.add({
          'text': text.trim(),
          'isUser': true,
          'timestamp': DateTime.now(),
        });
      });
      _messageController.clear();
      
      // Simulate AI response
      _simulateAiResponse(text.trim());
    }
  }

  void _simulateAiResponse(String userMessage) {
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _messages.add({
            'text': _getAiResponse(userMessage),
            'isUser': false,
            'timestamp': DateTime.now(),
          });
        });
      }
    });
  }

  String _getAiResponse(String userMessage) {
    final message = userMessage.toLowerCase();
    
    if (message.contains('credit risk')) {
      return 'Credit risk is the possibility of loss resulting from a borrower\'s failure to repay a loan or meet contractual obligations. It\'s assessed through credit scoring, financial analysis, and risk rating systems. Key factors include payment history, credit utilization, and financial stability.';
    } else if (message.contains('trade finance')) {
      return 'Trade finance refers to financial instruments and products that facilitate international trade. It includes letters of credit, bank guarantees, export financing, and trade credit insurance. These tools help manage the risks associated with cross-border transactions.';
    } else if (message.contains('banking basics')) {
      return 'Banking basics cover core functions like accepting deposits, providing loans, facilitating payments, and managing risk. Banks also offer services like wealth management, investment banking, and trade finance. Understanding these fundamentals is crucial for banking professionals.';
    } else if (message.contains('basel iii')) {
      return 'Basel III is a set of international banking regulations developed by the Basel Committee on Banking Supervision. It strengthens bank capital requirements, introduces new regulatory requirements for bank liquidity and leverage, and aims to improve the banking sector\'s ability to absorb shocks.';
    } else if (message.contains('liquidity')) {
      return 'Liquidity ratios measure a bank\'s ability to meet short-term obligations. Key ratios include the current ratio, quick ratio, and cash ratio. These help assess whether a bank can cover immediate liabilities with liquid assets.';
    } else if (message.contains('kyc')) {
      return 'KYC (Know Your Customer) is a process banks use to verify customer identity and assess risk. It involves collecting customer information, verifying identity documents, and monitoring transactions for suspicious activities to comply with anti-money laundering regulations.';
    } else {
      return 'That\'s an interesting question! I\'m here to help you understand banking concepts. Could you be more specific about what you\'d like to learn? I can explain topics like credit analysis, risk management, regulatory compliance, or any other banking-related subject.';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(
                Icons.smart_toy_rounded,
                size: 20,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 12),
            Text(
              'AI Tutor',
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
        backgroundColor: const Color(0xFF0050B3),
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () {
              // Clear chat functionality
              setState(() {
                _messages.clear();
                _messages.add({
                  'text': 'Hello! I\'m your AI Banking Tutor. How can I help you today?',
                  'isUser': false,
                  'timestamp': DateTime.now(),
                });
              });
            },
            icon: const Icon(Icons.clear_all),
          ),
        ],
      ),
      body: Column(
        children: [
          // Quick Prompts
          Container(
            height: 120,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Quick Prompts',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF0050B3),
                  ),
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: _quickPrompts.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ActionChip(
                          label: Text(
                            _quickPrompts[index],
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              color: const Color(0xFF0050B3),
                            ),
                          ),
                          onPressed: () => _sendMessage(_quickPrompts[index]),
                          backgroundColor: Colors.white,
                          side: BorderSide(color: const Color(0xFF0050B3).withOpacity(0.3)),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          
          // Messages List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];
                return _buildMessageBubble(message);
              },
            ),
          ),
          
          // Message Input
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(
                top: BorderSide(color: Colors.grey[200]!),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    decoration: InputDecoration(
                      hintText: 'Ask me anything about banking...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide: BorderSide(color: Colors.grey[300]!),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide: const BorderSide(color: Color(0xFF0050B3)),
                      ),
                      filled: true,
                      fillColor: Colors.grey[50],
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                    ),
                    onSubmitted: _sendMessage,
                  ),
                ),
                const SizedBox(width: 12),
                FloatingActionButton(
                  onPressed: () => _sendMessage(_messageController.text),
                  backgroundColor: const Color(0xFF0050B3),
                  mini: true,
                  child: const Icon(Icons.send, color: Colors.white),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(Map<String, dynamic> message) {
    final isUser = message['isUser'];
    final timestamp = message['timestamp'] as DateTime;
    
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        mainAxisAlignment: isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        children: [
          if (!isUser) ...[
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: const Color(0xFF0050B3),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(
                Icons.smart_toy_rounded,
                size: 18,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Container(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.of(context).size.width * 0.7,
              ),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isUser ? const Color(0xFF0050B3) : Colors.white,
                borderRadius: BorderRadius.circular(20),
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
                    message['text'],
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: isUser ? Colors.white : Colors.grey[800],
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${timestamp.hour.toString().padLeft(2, '0')}:${timestamp.minute.toString().padLeft(2, '0')}',
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: isUser ? Colors.white70 : Colors.grey[500],
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (isUser) ...[
            const SizedBox(width: 8),
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(
                Icons.person,
                size: 18,
                color: Colors.white,
              ),
            ),
          ],
        ],
      ),
    );
  }

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }
}
