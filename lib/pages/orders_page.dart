import 'package:material_ui/material_ui.dart';

import '../app_routes.dart';
import '../widgets/bottom_navigation_widget.dart';

class OrdersPage extends StatefulWidget {
  const OrdersPage({super.key});

  @override
  State<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage> {
  static const _filters = ['All', 'Processing', 'In transit', 'Delivered'];
  String _selectedFilter = 'All';

  static const _orders = [
    _Order(
      number: '#SL-9482',
      supplier: 'PrimePack Ltd',
      items: 'Poly Bags (×500)',
      amount: '₨342,000',
      status: 'In transit',
      date: 'Dec 24, 2026',
      icon: Icons.inventory_2_outlined,
    ),
    _Order(
      number: '#SL-9477',
      supplier: 'Nordic Components',
      items: 'Linear Actuators (×24)',
      amount: '₨1,280,000',
      status: 'Delivered',
      date: 'Dec 22, 2026',
      icon: Icons.precision_manufacturing_outlined,
    ),
    _Order(
      number: '#SL-9460',
      supplier: 'Vanguard Logistics',
      items: 'Pallet Wrapping Film',
      amount: '₨89,000',
      status: 'Processing',
      date: 'Dec 21, 2026',
      icon: Icons.warehouse_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final orders = _selectedFilter == 'All'
        ? _orders
        : _orders.where((order) => order.status == _selectedFilter).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        title: const Text('Orders'),
        actions: [
          IconButton(
            onPressed: () {},
            tooltip: 'Search orders',
            icon: const Icon(Icons.search),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text(
            'Track your procurement',
            style: TextStyle(
              color: Color(0xFF182033),
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Review order status, delivery updates, and purchase details.',
            style: TextStyle(color: Color(0xFF6D7483)),
          ),
          const SizedBox(height: 18),
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _filters.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final filter = _filters[index];
                return ChoiceChip(
                  label: Text(filter),
                  selected: _selectedFilter == filter,
                  onSelected: (_) => setState(() => _selectedFilter = filter),
                );
              },
            ),
          ),
          const SizedBox(height: 14),
          ...orders.map((order) => _OrderCard(order: order)),
          if (orders.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 48),
              child: Center(child: Text('No orders in this category.')),
            ),
        ],
      ),
      bottomNavigationBar: BottomNavigationWidget(
        selectedIndex: 2,
        onTap: (index) => navigateToSection(context, index, 2),
      ),
    );
  }
}

class _Order {
  final String number;
  final String supplier;
  final String items;
  final String amount;
  final String status;
  final String date;
  final IconData icon;

  const _Order({
    required this.number,
    required this.supplier,
    required this.items,
    required this.amount,
    required this.status,
    required this.date,
    required this.icon,
  });
}

class _OrderCard extends StatelessWidget {
  final _Order order;

  const _OrderCard({required this.order});

  @override
  Widget build(BuildContext context) {
    final isDelivered = order.status == 'Delivered';
    final statusColor = isDelivered
        ? const Color(0xFF087A62)
        : const Color(0xFF2146B8);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      color: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: Color(0xFFE6EAF1)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: const Color(0xFFE9EEFF),
                  foregroundColor: const Color(0xFF2146B8),
                  child: Icon(order.icon),
                ),
                const SizedBox(width: 11),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        order.supplier,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        '${order.number} · ${order.date}',
                        style: const TextStyle(
                          color: Color(0xFF6D7483),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  order.status,
                  style: TextStyle(
                    color: statusColor,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const Divider(height: 24),
            Text(order.items, style: const TextStyle(color: Color(0xFF4A4E5E))),
            const SizedBox(height: 8),
            Row(
              children: [
                const Text(
                  'Order total',
                  style: TextStyle(color: Color(0xFF6D7483), fontSize: 12),
                ),
                const Spacer(),
                Text(
                  order.amount,
                  style: const TextStyle(
                    color: Color(0xFF182033),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
