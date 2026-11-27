import 'package:flutter/material.dart';

import '../student_info.dart';
import '../theme.dart';
import '../widgets/common.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool _notifications = true;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.fromLTRB(18, 12, 18, 20),
      children: [
        PageTitle(title: 'Profile', icon: Icons.settings_outlined),
        SizedBox(height: 20),
        _avatarBlock(),
        SectionHeader(title: 'Personal details'),
        AppCard(
          padding: EdgeInsets.symmetric(horizontal: 14, vertical: 4),
          child: Column(
            children: [
              _detailRow(Icons.badge_outlined, 'Student ID',
                  StudentInfo.studentId),
              _divider(),
              _detailRow(Icons.mail_outline, 'Email', StudentInfo.email),
              _divider(),
              _detailRow(Icons.phone_outlined, 'Phone', StudentInfo.phone),
              _divider(),
              _detailRow(Icons.apartment_outlined, 'Department',
                  StudentInfo.department),
              _divider(),
              _detailRow(Icons.calendar_month_outlined, 'Semester',
                  StudentInfo.semester),
            ],
          ),
        ),
        SectionHeader(title: 'Preferences'),
        AppCard(
          padding: EdgeInsets.symmetric(horizontal: 14, vertical: 4),
          child: Column(
            children: [
              _switchRow(Icons.notifications_none_rounded, 'Notifications',
                  _notifications, (v) => setState(() => _notifications = v)),
              _divider(),
              _rowShell(
                Icons.access_time,
                'Study reminder',
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('8:00 PM',
                        style: TextStyle(
                            fontSize: 13, color: AppColors.textGrey)),
                    Icon(Icons.chevron_right,
                        size: 18, color: AppColors.textGrey),
                  ],
                ),
              ),
              _divider(),
              _switchRow(Icons.dark_mode_outlined, 'Dark mode',
                  darkModeNotifier.value, (v) => darkModeNotifier.value = v),
            ],
          ),
        ),
        SizedBox(height: 16),
        AppCard(
          padding: EdgeInsets.zero,
          child: TextButton(
            onPressed: () {},
            style: TextButton.styleFrom(
              foregroundColor: AppColors.red,
              padding: EdgeInsets.symmetric(vertical: 14),
            ),
            child: Text(
              'Log out',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ),
      ],
    );
  }

  Widget _avatarBlock() {
    return Column(
      children: [
        CircleAvatar(
          radius: 40,
          backgroundColor: AppColors.primary,
          child: Text(
            StudentInfo.initials,
            style: TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        SizedBox(height: 12),
        Text(
          StudentInfo.name,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.textDark,
          ),
        ),
        SizedBox(height: 2),
        Text(
          StudentInfo.studentId,
          style: TextStyle(fontSize: 13, color: AppColors.textGrey),
        ),
      ],
    );
  }

  Widget _divider() =>
      Divider(height: 1, thickness: 1, color: AppColors.border);

  Widget _rowShell(IconData icon, String label, Widget trailing) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: AppColors.primaryLight,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 16, color: AppColors.primary),
          ),
          SizedBox(width: 12),
          Text(
            label,
            style: TextStyle(fontSize: 14, color: AppColors.textDark),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Align(alignment: Alignment.centerRight, child: trailing),
          ),
        ],
      ),
    );
  }

  Widget _detailRow(IconData icon, String label, String value) {
    return _rowShell(
      icon,
      label,
      Text(
        value,
        overflow: TextOverflow.ellipsis,
        textAlign: TextAlign.right,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w500,
          color: AppColors.primary,
        ),
      ),
    );
  }

  Widget _switchRow(
      IconData icon, String label, bool value, ValueChanged<bool> onChanged) {
    return _rowShell(
      icon,
      label,
      SizedBox(
        height: 28,
        child: Switch(
          value: value,
          onChanged: onChanged,
          activeTrackColor: AppColors.primary,
        ),
      ),
    );
  }
}
