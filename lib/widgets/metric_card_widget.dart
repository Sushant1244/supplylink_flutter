import 'package:material_ui/material_ui.dart';

import '../models/dashboard_model.dart';

class MetricCardWidget extends StatelessWidget {
  final MetricModel metric;
  final IconData icon;
  final VoidCallback? onTap;

  const MetricCardWidget({
    super.key,
    required this.metric,
    required this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: 116,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE6EAF1)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    metric.title,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF626B7B),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Icon(icon, size: 18, color: const Color(0xFF123B8C)),
              ],
            ),

            const SizedBox(height: 7),

            Text(
              metric.value,
              style: const TextStyle(
                fontSize: 22,
                color: Color(0xFF182033),
                fontWeight: FontWeight.bold,
              ),
            ),

            const Spacer(),

            Text(
              metric.note,
              style: const TextStyle(
                fontSize: 10,
                color: Color(0xFF00836F),
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
