import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: Text(
          'Analytics',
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
            // Overview Cards
            Row(
              children: [
                Expanded(
                  child: _buildOverviewCard(
                    'Total Points',
                    '2,450',
                    Icons.stars,
                    const Color(0xFFFFC107),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildOverviewCard(
                    'Courses Completed',
                    '8',
                    Icons.menu_book,
                    const Color(0xFF4CAF50),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            Row(
              children: [
                Expanded(
                  child: _buildOverviewCard(
                    'Contests Won',
                    '12',
                    Icons.emoji_events,
                    const Color(0xFF9C27B0),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildOverviewCard(
                    'Study Streak',
                    '15 days',
                    Icons.local_fire_department,
                    const Color(0xFFE91E63),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            
            // Learning Progress Chart
            _buildSectionCard(
              'Learning Progress',
              _buildProgressChart(),
            ),
            const SizedBox(height: 24),
            
            // Skill Performance
            _buildSectionCard(
              'Skill Performance',
              _buildSkillPerformance(),
            ),
            const SizedBox(height: 24),
            
            // Contest Performance
            _buildSectionCard(
              'Contest Performance',
              _buildContestPerformance(),
            ),
            const SizedBox(height: 24),
            
            // Achievements
            _buildSectionCard(
              'Recent Achievements',
              _buildAchievements(),
            ),
            const SizedBox(height: 24),
            
            // Study Time
            _buildSectionCard(
              'Study Time This Week',
              _buildStudyTimeChart(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOverviewCard(String title, String value, IconData icon, Color color) {
    return Container(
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
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF0050B3),
            ),
          ),
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionCard(String title, Widget content) {
    return Container(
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
            title,
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF0050B3),
            ),
          ),
          const SizedBox(height: 16),
          content,
        ],
      ),
    );
  }

  Widget _buildProgressChart() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Banking Basics',
              style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[700]),
            ),
            Text(
              '75%',
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF0050B3),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: 0.75,
          backgroundColor: Colors.grey[200],
          valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF0050B3)),
        ),
        const SizedBox(height: 16),
        
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Credit Analysis',
              style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[700]),
            ),
            Text(
              '45%',
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF4CAF50),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: 0.45,
          backgroundColor: Colors.grey[200],
          valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF4CAF50)),
        ),
        const SizedBox(height: 16),
        
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Risk Management',
              style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[700]),
            ),
            Text(
              '90%',
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF9C27B0),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: 0.90,
          backgroundColor: Colors.grey[200],
          valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF9C27B0)),
        ),
      ],
    );
  }

  Widget _buildSkillPerformance() {
    return Column(
      children: [
        _buildSkillBar('Banking Fundamentals', 85, const Color(0xFF0050B3)),
        const SizedBox(height: 12),
        _buildSkillBar('Credit Risk Assessment', 72, const Color(0xFF4CAF50)),
        const SizedBox(height: 12),
        _buildSkillBar('Regulatory Compliance', 68, const Color(0xFFFF9800)),
        const SizedBox(height: 12),
        _buildSkillBar('Trade Finance', 45, const Color(0xFF9C27B0)),
        const SizedBox(height: 12),
        _buildSkillBar('Digital Banking', 60, const Color(0xFF00BCD4)),
      ],
    );
  }

  Widget _buildSkillBar(String skill, int percentage, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              skill,
              style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[700]),
            ),
            Text(
              '$percentage%',
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        LinearProgressIndicator(
          value: percentage / 100,
          backgroundColor: Colors.grey[200],
          valueColor: AlwaysStoppedAnimation<Color>(color),
        ),
      ],
    );
  }

  Widget _buildContestPerformance() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _buildContestStat('Total Contests', '24', Icons.emoji_events),
            ),
            Expanded(
              child: _buildContestStat('Wins', '12', Icons.emoji_events),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _buildContestStat('Average Score', '78%', Icons.trending_up),
            ),
            Expanded(
              child: _buildContestStat('Best Rank', '#3', Icons.stars),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildContestStat(String label, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FA),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(icon, color: const Color(0xFF0050B3), size: 24),
          const SizedBox(height: 8),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF0050B3),
            ),
          ),
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAchievements() {
    return Column(
      children: [
        Row(
          children: [
            _buildAchievementBadge('First Course', Icons.menu_book, const Color(0xFF4CAF50)),
            const SizedBox(width: 16),
            _buildAchievementBadge('Quiz Master', Icons.quiz, const Color(0xFF0050B3)),
            const SizedBox(width: 16),
            _buildAchievementBadge('Streak Keeper', Icons.local_fire_department, const Color(0xFFE91E63)),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            _buildAchievementBadge('Contest Winner', Icons.emoji_events, const Color(0xFFFF9800)),
            const SizedBox(width: 16),
            _buildAchievementBadge('Risk Expert', Icons.security, const Color(0xFF9C27B0)),
            const SizedBox(width: 16),
            _buildAchievementBadge('Analytics Pro', Icons.bar_chart, const Color(0xFF00BCD4)),
          ],
        ),
      ],
    );
  }

  Widget _buildAchievementBadge(String title, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 8),
            Text(
              title,
              style: GoogleFonts.poppins(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: color,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStudyTimeChart() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Mon',
              style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[600]),
            ),
            Text(
              'Tue',
              style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[600]),
            ),
            Text(
              'Wed',
              style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[600]),
            ),
            Text(
              'Thu',
              style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[600]),
            ),
            Text(
              'Fri',
              style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[600]),
            ),
            Text(
              'Sat',
              style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[600]),
            ),
            Text(
              'Sun',
              style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[600]),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            _buildStudyBar(0.6),
            _buildStudyBar(0.8),
            _buildStudyBar(0.4),
            _buildStudyBar(0.9),
            _buildStudyBar(0.7),
            _buildStudyBar(0.3),
            _buildStudyBar(0.5),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          'Total: 4.2 hours this week',
          style: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF0050B3),
          ),
        ),
      ],
    );
  }

  Widget _buildStudyBar(double height) {
    return Container(
      width: 20,
      height: height * 60,
      decoration: BoxDecoration(
        color: const Color(0xFF0050B3),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}
