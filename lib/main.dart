import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/courses_screen.dart';
import 'screens/course_detail_screen.dart';
import 'screens/lesson_screen.dart';
import 'screens/exam_screen.dart';
import 'screens/exam_feedback_screen.dart';
import 'screens/reflection_chat_screen.dart';
import 'screens/ai_tutor_screen.dart';
import 'screens/contests_screen.dart';
import 'screens/contest_exam_screen.dart';
import 'screens/contest_result_screen.dart';
import 'screens/analytics_screen.dart';
import 'screens/profile_screen.dart';

void main() {
  runApp(const BankEdgeApp());
}

class BankEdgeApp extends StatelessWidget {
  const BankEdgeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BankEdge',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0050B3),
          brightness: Brightness.light,
        ),
        // textTheme: GoogleFonts.poppinsTextTheme(),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0050B3),
          foregroundColor: Colors.white,
          elevation: 0,
          // titleTextStyle: GoogleFonts.poppins(
          //   fontSize: 20,
          //   fontWeight: FontWeight.w600,
          //   color: Colors.white,
          // ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF0050B3),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          ),
        ),
        cardTheme: CardThemeData(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      home: const SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
