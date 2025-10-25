import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ReflectionChatScreen extends StatefulWidget {
  const ReflectionChatScreen({super.key});

  @override
  State<ReflectionChatScreen> createState() => _ReflectionChatScreenState();
}

class _ReflectionChatScreenState extends State<ReflectionChatScreen> {
  final TextEditingController _textController = TextEditingController();
  final List<Map<String, dynamic>> _reflections = [
    {
      'date': '2024-01-15',
      'content': 'I found the credit risk analysis section challenging. I need to focus more on understanding the different types of credit risks and how to assess them properly.',
      'type': 'challenge',
    },
    {
      'date': '2024-01-14',
      'content': 'The banking regulations module was very informative. I now understand the importance of compliance in banking operations.',
      'type': 'learning',
    },
    {
      'date': '2024-01-13',
      'content': 'I struggled with the liquidity ratio calculations. I should practice more mathematical problems related to banking ratios.',
      'type': 'challenge',
    },
    {
      'date': '2024-01-12',
      'content': 'Great session on customer relationship management. I learned valuable techniques for building long-term banking relationships.',
      'type': 'learning',
    },
  ];

  void _submitReflection() {
    if (_textController.text.trim().isNotEmpty) {
      setState(() {
        _reflections.insert(0, {
          'date': DateTime.now().toString().split(' ')[0],
          'content': _textController.text.trim(),
          'type': 'new',
        });
      });
      _textController.clear();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Reflection saved successfully!')),
      );
    }
  }

  Color _getReflectionColor(String type) {
    switch (type) {
      case 'learning':
        return const Color(0xFF4CAF50);
      case 'challenge':
        return const Color(0xFFE91E63);
      case 'new':
        return const Color(0xFF0050B3);
      default:
        return Colors.grey;
    }
  }

  IconData _getReflectionIcon(String type) {
    switch (type) {
      case 'learning':
        return Icons.lightbulb_outline;
      case 'challenge':
        return Icons.psychology_outlined;
      case 'new':
        return Icons.edit_outlined;
      default:
        return Icons.note_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: Text(
          'Reflection Journal',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xFF0050B3),
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () {
              // Export reflections functionality
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Export feature coming soon!')),
              );
            },
            icon: const Icon(Icons.download),
          ),
        ],
      ),
      body: Column(
        children: [
          // Header Section
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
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
                  'Reflect on Your Learning',
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF0050B3),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Describe your thought process, challenges, and key insights from your learning journey.',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          
          // Text Input Section
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(
                top: BorderSide(color: Colors.grey[200]!),
                bottom: BorderSide(color: Colors.grey[200]!),
              ),
            ),
            child: Column(
              children: [
                TextField(
                  controller: _textController,
                  maxLines: 4,
                  decoration: InputDecoration(
                    hintText: 'Describe your thought process...',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey[300]!),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFF0050B3)),
                    ),
                    filled: true,
                    fillColor: Colors.grey[50],
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _submitReflection,
                    icon: const Icon(Icons.send),
                    label: Text(
                      'Submit Reflection',
                      style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0050B3),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          // Reflections List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _reflections.length,
              itemBuilder: (context, index) {
                final reflection = _reflections[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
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
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: _getReflectionColor(reflection['type']).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(
                              _getReflectionIcon(reflection['type']),
                              size: 18,
                              color: _getReflectionColor(reflection['type']),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _getReflectionTypeTitle(reflection['type']),
                                  style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: _getReflectionColor(reflection['type']),
                                  ),
                                ),
                                Text(
                                  reflection['date'],
                                  style: GoogleFonts.poppins(
                                    fontSize: 12,
                                    color: Colors.grey[500],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        reflection['content'],
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: Colors.grey[800],
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  String _getReflectionTypeTitle(String type) {
    switch (type) {
      case 'learning':
        return 'Key Learning';
      case 'challenge':
        return 'Challenge Faced';
      case 'new':
        return 'New Reflection';
      default:
        return 'Reflection';
    }
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }
}
