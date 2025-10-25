import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'contest_exam_screen.dart';

class ContestsScreen extends StatefulWidget {
  const ContestsScreen({super.key});

  @override
  State<ContestsScreen> createState() => _ContestsScreenState();
}

class _ContestsScreenState extends State<ContestsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Map<String, dynamic>> _dailyContests = [
    {
      'title': 'Banking Basics Quiz',
      'description': 'Test your knowledge of fundamental banking concepts',
      'duration': '15 min',
      'participants': 1247,
      'reward': '50 points',
      'timeRemaining': '2h 45m',
      'isActive': true,
      'icon': Icons.quiz,
      'color': const Color(0xFF0050B3),
    },
    {
      'title': 'Credit Risk Challenge',
      'description': 'Analyze credit risk scenarios and make decisions',
      'duration': '20 min',
      'participants': 892,
      'reward': '75 points',
      'timeRemaining': '1h 30m',
      'isActive': true,
      'icon': Icons.assessment,
      'color': const Color(0xFF4CAF50),
    },
    {
      'title': 'Regulatory Compliance Test',
      'description': 'Master banking regulations and compliance requirements',
      'duration': '25 min',
      'participants': 634,
      'reward': '100 points',
      'timeRemaining': '4h 15m',
      'isActive': true,
      'icon': Icons.gavel,
      'color': const Color(0xFFE91E63),
    },
  ];

  final List<Map<String, dynamic>> _weeklyContests = [
    {
      'title': 'Banking Master Championship',
      'description': 'Comprehensive banking knowledge competition',
      'duration': '45 min',
      'participants': 2847,
      'reward': '500 points',
      'timeRemaining': '3d 12h',
      'isActive': true,
      'icon': Icons.emoji_events,
      'color': const Color(0xFFFF9800),
    },
    {
      'title': 'Risk Management Expert',
      'description': 'Advanced risk assessment and management scenarios',
      'duration': '60 min',
      'participants': 1563,
      'reward': '750 points + Badge',
      'timeRemaining': '2d 8h',
      'isActive': true,
      'icon': Icons.security,
      'color': const Color(0xFF9C27B0),
    },
    {
      'title': 'Digital Banking Innovation',
      'description': 'Explore the future of banking technology',
      'duration': '30 min',
      'participants': 987,
      'reward': '300 points',
      'timeRemaining': '5d 6h',
      'isActive': true,
      'icon': Icons.phone_android,
      'color': const Color(0xFF00BCD4),
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F5F9),
      appBar: AppBar(
        title: Text(
          'Contests',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xFF0050B3),
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          tabs: const [
            Tab(text: 'Daily'),
            Tab(text: 'Weekly'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildContestList(_dailyContests, 'Daily'),
          _buildContestList(_weeklyContests, 'Weekly'),
        ],
      ),
    );
  }

  Widget _buildContestList(List<Map<String, dynamic>> contests, String type) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildBanner(type),
        const SizedBox(height: 24),
        Text(
          type == 'Daily' ? "Today's Contests" : "This Week's Contests",
          style: GoogleFonts.poppins(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF0050B3),
          ),
        ),
        const SizedBox(height: 16),
        ...contests.map((contest) => _buildContestCard(contest, type)).toList(),
      ],
    );
  }

  Widget _buildBanner(String type) {
    final isDaily = type == 'Daily';
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isDaily
              ? [const Color(0xFF007BFF), const Color(0xFF00C6FF)]
              : [const Color(0xFF9C27B0), const Color(0xFFE040FB)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                isDaily ? Icons.local_fire_department : Icons.emoji_events,
                color: Colors.white,
                size: 28,
              ),
              const SizedBox(width: 8),
              Expanded( // <-- THIS FIXES THE OVERFLOW
                child: Text(
                  isDaily
                      ? 'Daily Banking Challenge'
                      : 'Weekly Banking Championship',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  softWrap: true,
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 6),
          Text(
            isDaily
                ? 'Compete with peers, test your skills daily'
                : 'Showcase your expertise and win rewards',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            softWrap: true,
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContestCard(Map<String, dynamic> contest, String type) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title & Icon
          Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: contest['color'].withOpacity(0.15),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  contest['icon'],
                  color: contest['color'],
                  size: 28,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      contest['title'],
                      style: GoogleFonts.poppins(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF0050B3),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      contest['description'],
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        color: Colors.grey[700],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Contest Info Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildContestDetail(Icons.access_time, contest['duration']),
              _buildContestDetail(
                  Icons.people, '${contest['participants']} joined'),
              _buildContestDetail(Icons.emoji_events, contest['reward']),
            ],
          ),
          const SizedBox(height: 14),

          // Timer Box
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: contest['color'].withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                Icon(Icons.timer, size: 16, color: contest['color']),
                const SizedBox(width: 6),
                Text(
                  'Time remaining: ${contest['timeRemaining']}',
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: contest['color'],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              icon: const Icon(Icons.play_arrow),
              label: Text(
                contest['isActive'] ? 'Join Contest' : 'View Results',
                style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ContestExamScreen(
                      contestTitle: contest['title'],
                      contestType: type,
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: contest['color'],
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                padding:
                const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContestDetail(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 14, color: Colors.grey[700]),
        const SizedBox(width: 4),
        Text(
          text,
          style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[700]),
        ),
      ],
    );
  }
}
