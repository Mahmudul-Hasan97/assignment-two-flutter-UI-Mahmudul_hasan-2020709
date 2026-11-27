import 'package:flutter/material.dart';

import '../theme.dart';
import '../widgets/common.dart';

class ProgressPage extends StatelessWidget {
  const ProgressPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.fromLTRB(18, 12, 18, 20),
      children: [
        PageTitle(
            title: 'Progress', icon: Icons.calendar_today_outlined),
        SizedBox(height: 16),
        _weekSelector(),
        SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: _StatCard(
                icon: Icons.access_time,
                color: AppColors.primary,
                background: AppColors.primaryLight,
                value: '9h 21m',
                label: 'Studied',
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: _StatCard(
                icon: Icons.check_box_outlined,
                color: AppColors.green,
                background: AppColors.greenLight,
                value: '14',
                label: 'Tasks done',
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: _StatCard(
                icon: Icons.local_fire_department_outlined,
                color: AppColors.orange,
                background: AppColors.orangeLight,
                value: '6 days',
                label: 'Streak',
              ),
            ),
          ],
        ),
        SizedBox(height: 14),
        _thisWeekCard(),
        SectionHeader(title: 'Courses', action: 'Manage'),
        _CourseCard(
          code: '464',
          title: 'CSE 464 · Mobile Dev',
          next: 'Next: Lab 6, today',
          progress: 0.72,
          color: AppColors.primary,
          background: AppColors.primaryLight,
        ),
        SizedBox(height: 10),
        _CourseCard(
          code: '303',
          title: 'CSE 303 · Databases',
          next: 'Next: ER diagram, Sat',
          progress: 0.58,
          color: AppColors.orange,
          background: AppColors.orangeLight,
        ),
        SizedBox(height: 10),
        _CourseCard(
          code: '212',
          title: 'MAT 212 · Linear Algebra',
          next: 'Next: Problem set 4, Mon',
          progress: 0.84,
          color: AppColors.green,
          background: AppColors.greenLight,
        ),
      ],
    );
  }

  Widget _weekSelector() {
    return AppCard(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      child: Row(
        children: [
          Icon(Icons.chevron_left, size: 20, color: AppColors.textGrey),
          Expanded(
            child: Text(
              'This week · 9 to 15 Nov',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.textDark,
              ),
            ),
          ),
          Icon(Icons.chevron_right, size: 20, color: AppColors.textGrey),
        ],
      ),
    );
  }

  Widget _thisWeekCard() {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'This week',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textDark,
                ),
              ),
              Spacer(),
              Text(
                '78%',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          SizedBox(height: 4),
          Text(
            '9h 21m of 12h goal',
            style: TextStyle(fontSize: 12, color: AppColors.textGrey),
          ),
          SizedBox(height: 12),
          SlimProgressBar(value: 0.78, color: AppColors.primary),
          SizedBox(height: 12),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.greenLight,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.trending_up, size: 14, color: AppColors.green),
                SizedBox(width: 4),
                Text(
                  '+18% vs last week',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: AppColors.green,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final Color background;
  final String value;
  final String label;

  _StatCard({
    required this.icon,
    required this.color,
    required this.background,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: background,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 16, color: color),
          ),
          SizedBox(height: 14),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: AppColors.textDark,
            ),
          ),
          SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(fontSize: 11, color: AppColors.textGrey),
          ),
        ],
      ),
    );
  }
}

class _CourseCard extends StatelessWidget {
  final String code;
  final String title;
  final String next;
  final double progress;
  final Color color;
  final Color background;

  _CourseCard({
    required this.code,
    required this.title,
    required this.next,
    required this.progress,
    required this.color,
    required this.background,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: background,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              code,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w800,
                color: color,
              ),
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textDark,
                        ),
                      ),
                    ),
                    Text(
                      '${(progress * 100).round()}%',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: color,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 3),
                Text(
                  next,
                  style:
                      TextStyle(fontSize: 12, color: AppColors.textGrey),
                ),
                SizedBox(height: 8),
                SlimProgressBar(value: progress, color: color),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
