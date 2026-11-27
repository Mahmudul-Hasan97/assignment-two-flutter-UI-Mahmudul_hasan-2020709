import 'package:flutter/material.dart';
import '../theme.dart';

/// White rounded card used everywhere in the design.
class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;

  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(14),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: child,
    );
  }
}

/// Page title row: "Tasks" .......... [icon]
class PageTitle extends StatelessWidget {
  final String title;
  final IconData icon;

  const PageTitle({super.key, required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: AppColors.textDark,
          ),
        ),
        Spacer(),
        SquareIconButton(icon: icon),
      ],
    );
  }
}

/// Small rounded-square icon button (bell, calendar, settings).
class SquareIconButton extends StatelessWidget {
  final IconData icon;

  const SquareIconButton({super.key, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: Icon(icon, size: 18, color: AppColors.textDark),
    );
  }
}

/// Section header: "Due soon" ........ "See all"
class SectionHeader extends StatelessWidget {
  final String title;
  final String? action;

  const SectionHeader({super.key, required this.title, this.action});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 20, bottom: 10),
      child: Row(
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: AppColors.textDark,
            ),
          ),
          Spacer(),
          if (action != null)
            Text(
              action!,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
              ),
            ),
        ],
      ),
    );
  }
}

enum Priority { high, medium, low }

extension PriorityStyle on Priority {
  String get label => switch (this) {
        Priority.high => 'High',
        Priority.medium => 'Medium',
        Priority.low => 'Low',
      };

  Color get color => switch (this) {
        Priority.high => AppColors.red,
        Priority.medium => AppColors.orange,
        Priority.low => AppColors.green,
      };

  Color get lightColor => switch (this) {
        Priority.high => AppColors.redLight,
        Priority.medium => AppColors.orangeLight,
        Priority.low => AppColors.greenLight,
      };
}

/// "High" / "Medium" / "Low" pill.
class PriorityChip extends StatelessWidget {
  final Priority priority;

  const PriorityChip({super.key, required this.priority});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: priority.lightColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        priority.label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: priority.color,
        ),
      ),
    );
  }
}

/// Thin rounded progress bar.
class SlimProgressBar extends StatelessWidget {
  final double value;
  final Color color;
  final Color? background;

  const SlimProgressBar({
    super.key,
    required this.value,
    required this.color,
    this.background,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: LinearProgressIndicator(
        value: value,
        minHeight: 6,
        color: color,
        backgroundColor: background ?? AppColors.border,
      ),
    );
  }
}
