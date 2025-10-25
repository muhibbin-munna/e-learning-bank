import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class CircularDetailScreen extends StatelessWidget {
  final String title;
  final String description;
  final String pdfPath;

  const CircularDetailScreen({
    super.key,
    required this.title,
    required this.description,
    required this.pdfPath,
  });

  @override
  Widget build(BuildContext context) {
    print('-----------------------------------------------------------------');
    print(pdfPath);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          title,
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF0050B3),
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            width: double.infinity,
            color: const Color(0xFFE3F2FD),
            child: Text(
              description,
              style: GoogleFonts.poppins(fontSize: 14),
            ),
          ),
          Expanded(
            child: SfPdfViewer.asset(pdfPath),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: ElevatedButton.icon(
              onPressed: () {
                _showSummaryDialog(context);
              },
              icon: const Icon(Icons.summarize_outlined),
              label: Text(
                'Generate Summary',
                style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0050B3),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showSummaryDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: const Text('Summary'),
        content: Text(
          'This is the AI-generated summary of the circular.',
          style: GoogleFonts.poppins(fontSize: 14),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}
