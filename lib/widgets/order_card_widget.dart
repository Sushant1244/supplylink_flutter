import 'package:material_ui/material_ui.dart';

import '../models/dashboard_model.dart';

class OrderCardWidget extends StatelessWidget {
  final OrderModel order;
  final IconData icon;
  final VoidCallback? onTap;
  final VoidCallback? onMore;

  const OrderCardWidget({
    super.key,
    required this.order,
    required this.icon,
    this.onTap,
    this.onMore,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE6EAF1)),
        ),
        child: Column(
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: const Color(0xFFEEF2FF),
                  child: Icon(icon, color: const Color(0xFF123B8C), size: 18),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${order.supplier} ${order.order}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF182033),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        order.product,
                        style: const TextStyle(
                          fontSize: 10,
                          color: Color(0xFF6D7483),
                        ),
                      ),
                    ],
                  ),
                ),

                Text(
                  order.price,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF182033),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEEF2FF),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    order.status,
                    style: const TextStyle(
                      fontSize: 10,
                      color: Color(0xFF123B8C),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                const Spacer(),

                IconButton(
                  onPressed: onMore,
                  tooltip: 'Order actions',
                  icon: const Icon(Icons.more_horiz, size: 18),
                  visualDensity: VisualDensity.compact,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
