import 'package:material_ui/material_ui.dart';

class SectionTitleWidget extends StatelessWidget {
  final String title;
  final String action;
  final VoidCallback? onAction;

  const SectionTitleWidget({
    super.key,
    required this.title,
    required this.action,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
        ),
        if (onAction == null)
          Text(
            action,
            style: const TextStyle(fontSize: 10, color: Color(0xFF6D7483)),
          )
        else
          InkWell(
            onTap: onAction,
            borderRadius: BorderRadius.circular(4),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Text(
                action,
                style: const TextStyle(fontSize: 10, color: Color(0xFF2146B8)),
              ),
            ),
          ),
      ],
    );
  }
}
