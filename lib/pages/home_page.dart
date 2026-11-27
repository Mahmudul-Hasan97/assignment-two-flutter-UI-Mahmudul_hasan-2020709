import 'package:flutter/material.dart';

import '../student_info.dart';
import '../theme.dart';
import '../widgets/common.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedDay = 4; // Fri 13 is selected in the design

  static const _days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  static const _dates = [9, 10, 11, 12, 13, 14, 15];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.fromLTRB(18, 12, 18, 20),
      children: [
        _header(),
        SizedBox(height: 18),
        _weekStrip(),
        SizedBox(height: 18),
        _studyGoalCard(),
        SectionHeader(title: 'Due soon', action: 'See all'),
        _DueItem(
          title: 'Lab 6: Navigation and routing',
          subtitle: 'CSE 464 · Today, 11:59 PM',
          priority: Priority.high,
        ),
        SizedBox(height: 10),
        _DueItem(
          title: 'ER diagram for library system',
          subtitle: 'CSE 303 · Tomorrow, 5:00 PM',
          priority: Priority.medium,
        ),
        SectionHeader(title: "Today's classes", action: 'Timetable'),
        Row(
          children: [
            Expanded(
              child: _ClassCard(
                time: '10:00 AM',
                course: 'CSE 464',
                room: 'Room 7012',
                color: AppColors.primary,
                background: AppColors.primaryLight,
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: _ClassCard(
                time: '1:30 PM',
                course: 'MAT 212',
                room: 'Room 3021',
                color: AppColors.green,
                background: AppColors.greenLight,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _header() {
    return Row(
      children: [
        CircleAvatar(
          radius: 20,
          backgroundColor: AppColors.primary,
          child: Text(
            StudentInfo.initials,
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
              fontSize: 14,
            ),
          ),
        ),
        SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Good morning,',
                style: TextStyle(fontSize: 12, color: AppColors.textGrey),
              ),
              Text(
                StudentInfo.name,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textDark,
                ),
              ),
            ],
          ),
        ),
        SquareIconButton(icon: Icons.notifications_none_rounded),
      ],
    );
  }

  Widget _weekStrip() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(7, (i) {
        final selected = i == _selectedDay;
        return GestureDetector(
          onTap: () => setState(() => _selectedDay = i),
          child: Container(
            width: 40,
            padding: EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              color: selected ? AppColors.primary : Colors.transparent,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                Text(
                  _days[i],
                  style: TextStyle(
                    fontSize: 11,
                    color: selected ? Colors.white70 : AppColors.textGrey,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  '${_dates[i]}',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: selected ? Colors.white : AppColors.textDark,
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _studyGoalCard() {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: LinearGradient(
          colors: [AppColors.primary, AppColors.primaryDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          // Decorative circle in the top-right corner
          Positioned(
            right: -40,
            top: -40,
            child: Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.10),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "TODAY'S STUDY GOAL",
                  style: TextStyle(
                    fontSize: 11,
                    letterSpacing: 0.8,
                    color: Colors.white70,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 8),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: '2h 15m ',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                      TextSpan(
                        text: 'of 3h',
                        style: TextStyle(fontSize: 13, color: Colors.white70),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 12),
                SlimProgressBar(
                  value: 0.75,
                  color: Colors.white,
                  background: Colors.white.withValues(alpha: 0.25),
                ),
                SizedBox(height: 12),
                Text(
                  '3 tasks due today · 6 day streak',
                  style: TextStyle(fontSize: 12, color: Colors.white),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DueItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final Priority priority;

  _DueItem({
    required this.title,
    required this.subtitle,
    required this.priority,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Row(
        children: [
          Container(
            width: 4,
            height: 36,
            decoration: BoxDecoration(
              color: priority.color,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textDark,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  subtitle,
                  style:
                      TextStyle(fontSize: 12, color: AppColors.textGrey),
                ),
              ],
            ),
          ),
          PriorityChip(priority: priority),
        ],
      ),
    );
  }
}

class _ClassCard extends StatelessWidget {
  final String time;
  final String course;
  final String room;
  final Color color;
  final Color background;

  _ClassCard({
    required this.time,
    required this.course,
    required this.room,
    required this.color,
    required this.background,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            time,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
          SizedBox(height: 6),
          Text(
            course,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: AppColors.textDark,
            ),
          ),
          SizedBox(height: 2),
          Text(
            room,
            style: TextStyle(fontSize: 12, color: AppColors.textGrey),
          ),
        ],
      ),
    );
  }
}
