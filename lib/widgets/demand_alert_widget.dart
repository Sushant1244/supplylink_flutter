import 'package:material_ui/material_ui.dart';

class DemandAlertWidget extends StatelessWidget {
  final VoidCallback onReorder;
  final VoidCallback onDismiss;

  const DemandAlertWidget({
    super.key,
    required this.onReorder,
    required this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFE9EDFF),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.auto_awesome, color: Colors.teal),
              SizedBox(width: 7),
              Text(
                'Demand Intel AI',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
              ),
              Spacer(),
              Text('Confidence: 88%', style: TextStyle(fontSize: 10)),
            ],
          ),

          const SizedBox(height: 12),

          const Text(
            '• Depletion risk in 4 days: Industrial Poly Bags (SKU-8921)',
            style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
          ),

          const SizedBox(height: 7),

          const Text(
            'Suggested reorder: 500 units from PrimePack Ltd '
            'to capture seasonal 5% tier pricing.',
            style: TextStyle(fontSize: 10, color: Colors.black54),
          ),

          const SizedBox(height: 12),

          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: onReorder,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2146B8),
                    foregroundColor: Colors.white,
                  ),
                  child: const Text(
                    'Reorder (\$1,250)',
                    style: TextStyle(fontSize: 10),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              TextButton(onPressed: onDismiss, child: const Text('Dismiss')),
            ],
          ),
        ],
      ),
    );
  }
}
