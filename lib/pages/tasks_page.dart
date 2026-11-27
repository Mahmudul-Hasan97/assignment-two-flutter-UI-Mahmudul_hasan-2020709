import 'package:flutter/material.dart';

import '../theme.dart';
import '../widgets/common.dart';

class _Task {
  final String title;
  final String course;
  final String time;
  final Priority priority;
  final bool urgentTime; // red time text (e.g. due tonight)
  bool done;

  _Task(
    this.title,
    this.course,
    this.time,
    this.priority, {
    this.done = false,
    this.urgentTime = false,
  });
}

class TasksPage extends StatefulWidget {
  const TasksPage({super.key});

  @override
  State<TasksPage> createState() => _TasksPageState();
}

class _TasksPageState extends State<TasksPage> {
  final List<_Task> _today = [
    _Task('Lab 6: Navigation and routing', 'CSE 464', '11:59 PM',
        Priority.high,
        urgentTime: true),
    _Task('Read chapter 7: Normalization', 'CSE 303', '6:00 PM',
        Priority.medium),
    _Task('Submit quiz 3 reflection', 'MAT 212', '2:00 PM', Priority.low,
        done: true),
  ];

  final List<_Task> _tomorrow = [
    _Task('ER diagram for library system', 'CSE 303', '5:00 PM',
        Priority.medium),
    _Task('Watch lecture 9', 'CSE 464', '6:00 PM', Priority.low),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        child: Icon(Icons.add),
      ),
      body: ListView(
        padding: EdgeInsets.fromLTRB(18, 12, 18, 90),
        children: [
          PageTitle(title: 'Tasks', icon: Icons.calendar_today_outlined),
          SizedBox(height: 16),
          _searchField(),
          _groupHeader('TODAY · FRI, 13 NOV', '${_today.length} TASKS'),
          ..._today.map(_taskTile),
          _groupHeader('TOMORROW · SAT, 14 NOV', '${_tomorrow.length} TASKS'),
          ..._tomorrow.map(_taskTile),
        ],
      ),
    );
  }

  Widget _searchField() {
    return TextField(
      decoration: InputDecoration(
        hintText: 'Search tasks, courses...',
        hintStyle: TextStyle(fontSize: 13, color: AppColors.textGrey),
        prefixIcon:
            Icon(Icons.search, size: 20, color: AppColors.textGrey),
        filled: true,
        fillColor: AppColors.card,
        contentPadding: EdgeInsets.symmetric(vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.border),
        ),
      ),
    );
  }

  Widget _groupHeader(String left, String right) {
    return Padding(
      padding: EdgeInsets.only(top: 22, bottom: 10),
      child: Row(
        children: [
          Text(
            left,
            style: TextStyle(
              fontSize: 11,
              letterSpacing: 0.6,
              fontWeight: FontWeight.w600,
              color: AppColors.textGrey,
            ),
          ),
          Spacer(),
          Text(
            right,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _taskTile(_Task task) {
    return Padding(
      padding: EdgeInsets.only(bottom: 10),
      child: AppCard(
        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        child: Row(
          children: [
            Checkbox(
              value: task.done,
              activeColor: AppColors.primary,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5)),
              side: BorderSide(color: AppColors.textGrey),
              onChanged: (v) => setState(() => task.done = v ?? false),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color:
                          task.done ? AppColors.textGrey : AppColors.textDark,
                      decoration:
                          task.done ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  SizedBox(height: 3),
                  Text.rich(
                    TextSpan(
                      style: TextStyle(
                          fontSize: 12, color: AppColors.textGrey),
                      children: [
                        TextSpan(text: '${task.course} · '),
                        TextSpan(
                          text: task.time,
                          style: TextStyle(
                            color: task.urgentTime && !task.done
                                ? AppColors.red
                                : AppColors.textGrey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            PriorityChip(priority: task.priority),
            SizedBox(width: 6),
          ],
        ),
      ),
    );
  }
}
