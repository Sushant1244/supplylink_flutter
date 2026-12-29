import 'package:material_ui/material_ui.dart';

class DashboardHeaderWidget extends StatelessWidget {
  final VoidCallback onSearch;
  final VoidCallback onNotifications;
  final VoidCallback onProfile;

  const DashboardHeaderWidget({
    super.key,
    required this.onSearch,
    required this.onNotifications,
    required this.onProfile,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: const Color(0xFF123B8C),
            borderRadius: BorderRadius.circular(13),
          ),
          child: const Icon(
            Icons.local_shipping_outlined,
            color: Colors.white,
            size: 23,
          ),
        ),
        const SizedBox(width: 10),

        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'SUPPLYLINK',
                style: TextStyle(
                  color: Color(0xFF123B8C),
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.7,
                ),
              ),
              Text(
                'Buyer Dashboard',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF182033),
                ),
              ),
            ],
          ),
        ),

        IconButton(
          onPressed: onSearch,
          tooltip: 'Search products',
          icon: const Icon(Icons.search, size: 21),
          color: const Color(0xFF596274),
          visualDensity: VisualDensity.compact,
        ),
        IconButton(
          onPressed: onNotifications,
          tooltip: 'Messages and notifications',
          icon: const Icon(Icons.notifications_none, size: 21),
          color: const Color(0xFF596274),
          visualDensity: VisualDensity.compact,
        ),
        const SizedBox(width: 4),
        IconButton(
          onPressed: onProfile,
          tooltip: 'Open profile',
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
          icon: const CircleAvatar(
            radius: 18,
            backgroundColor: Color(0xFFDCE7FF),
            child: Text(
              'S',
              style: TextStyle(
                color: Color(0xFF123B8C),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
