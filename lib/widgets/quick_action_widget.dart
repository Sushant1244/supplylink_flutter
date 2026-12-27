
import 'package:flutter/material.dart';
import '../models/dashboard_model.dart';

class QuickActionWidget extends StatelessWidget {
  final QuickActionModel action;
  final IconData icon;
  final VoidCallback? onTap;

  const QuickActionWidget({
    super.key,
    required this.action,
    required this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          margin: const EdgeInsets.only(right: 8),
          padding: const EdgeInsets.symmetric(vertical: 15),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: const Color(0xFFE6EAF1)),
          ),
          child: Column(
            children: [
              CircleAvatar(
                radius: 19,
                backgroundColor: const Color(0xFFEEF2FF),
                child: Icon(
                  icon,
                  color: const Color(0xFF123B8C),
                  size: 20,
                ),
              ),
              const SizedBox(height: 7),
              Text(
                action.title,
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
