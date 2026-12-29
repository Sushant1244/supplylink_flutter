import 'package:material_ui/material_ui.dart';

import '../app_routes.dart';
import '../models/dashboard_model.dart';
import '../widgets/bottom_navigation_widget.dart';
import '../widgets/dashboard_header_widget.dart';
import '../widgets/section_title_widget.dart';
import '../widgets/quick_action_widget.dart';
import '../widgets/metric_card_widget.dart';
import '../widgets/demand_alert_widget.dart';
import '../widgets/order_card_widget.dart';
import '../widgets/vendor_card_widget.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final List<QuickActionModel> _quickActions = const [
    QuickActionModel(title: 'New PO', iconName: 'shopping'),
    QuickActionModel(title: 'Reorder', iconName: 'history'),
    QuickActionModel(title: 'RFQ Quote', iconName: 'quote'),
    QuickActionModel(title: 'Inventory', iconName: 'inventory'),
  ];

  final List<MetricModel> _metrics = const [
    MetricModel(
      title: 'Total Orders',
      value: '148',
      note: '↑12% vs last mo',
      iconName: 'shopping',
    ),
    MetricModel(
      title: 'In Transit',
      value: '6',
      note: 'Active Shipments',
      iconName: 'shipping',
    ),
    MetricModel(
      title: 'Monthly Spend',
      value: '₨42,850',
      note: '92% of target cap',
      iconName: 'payments',
    ),
    MetricModel(
      title: 'Suppliers',
      value: '24',
      note: '3 pending review',
      iconName: 'suppliers',
    ),
  ];

  final List<OrderModel> _orders = const [
    OrderModel(
      supplier: 'PrimePack Ltd',
      order: '#SL-9482',
      product: 'Poly Bags (×500) • Dec 24',
      price: '₨342,000',
      status: 'Shipped • ETA Today 3PM',
      iconName: 'inventory',
    ),
    OrderModel(
      supplier: 'Nordic Components',
      order: '#SL-9477',
      product: 'Linear Actuators (×24) • Dec 22',
      price: '₨1,280,000',
      status: 'Delivered & Signed',
      iconName: 'factory',
    ),
    OrderModel(
      supplier: 'Vanguard Logistics',
      order: '#SL-9460',
      product: 'Pallet Wrapping Film • Dec 21',
      price: '₨89,000',
      status: 'Warehouse Processing',
      iconName: 'warehouse',
    ),
  ];

  final VendorModel _vendor = const VendorModel(
    name: 'AeroPlast Industries ✓',
    description: 'Contract packaging & biodegradable',
    rating: '★ 4.9 (112 reviews) • 99.4% On-Time',
    image: 'https://images.unsplash.com/photo-1586528116311-ad8dd3c8310d?w=200',
  );

  Set<String> _visibleQuickActions = {
    'New PO',
    'Reorder',
    'RFQ Quote',
    'Inventory',
  };
  bool _demandAlertVisible = true;

  void _openSection(String route) {
    Navigator.pushReplacementNamed(context, route);
  }

  void _openOrderActions(OrderModel order) {
    showModalBottomSheet<void>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.receipt_long_outlined),
              title: Text('View ${order.order}'),
              onTap: () {
                Navigator.pop(sheetContext);
                _openSection(AppRoutes.orders);
              },
            ),
            ListTile(
              leading: const Icon(Icons.chat_outlined),
              title: Text('Message ${order.supplier}'),
              onTap: () {
                Navigator.pop(sheetContext);
                _openSection(AppRoutes.messages);
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _customizeQuickActions() async {
    final selected = Set<String>.of(_visibleQuickActions);
    final result = await showDialog<Set<String>>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Customize quick actions'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final action in _quickActions)
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(action.title),
                  value: selected.contains(action.title),
                  onChanged: (enabled) {
                    setDialogState(() {
                      if (enabled == true) {
                        selected.add(action.title);
                      } else {
                        selected.remove(action.title);
                      }
                    });
                  },
                ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, selected),
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );

    if (result == null || !mounted) return;
    setState(() => _visibleQuickActions = result);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 14, 18, 24),
          children: [
            DashboardHeaderWidget(
              onSearch: () => _openSection(AppRoutes.products),
              onNotifications: () => _openSection(AppRoutes.messages),
              onProfile: () => _openSection(AppRoutes.profile),
            ),
            const SizedBox(height: 24),
            const Text(
              'Good morning, Sarah 👋',
              style: TextStyle(
                color: Color(0xFF182033),
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Apex Retail Group  ·  East District',
              style: TextStyle(fontSize: 13, color: Color(0xFF6D7483)),
            ),
            const SizedBox(height: 18),
            Material(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              child: InkWell(
                onTap: () => _openSection(AppRoutes.products),
                borderRadius: BorderRadius.circular(14),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 13,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: const Color(0xFFE6EAF1)),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.search, color: Color(0xFF778092), size: 21),
                      SizedBox(width: 11),
                      Expanded(
                        child: Text(
                          'Search products, SKUs, PO numbers...',
                          style: TextStyle(
                            fontSize: 13,
                            color: Color(0xFF8A91A0),
                          ),
                        ),
                      ),
                      Icon(Icons.arrow_forward, color: Color(0xFF123B8C)),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 25),
            SectionTitleWidget(
              title: 'QUICK ACTIONS',
              action: 'Customize',
              onAction: _customizeQuickActions,
            ),
            const SizedBox(height: 13),
            Row(
              children: [
                for (final action in _quickActions)
                  if (_visibleQuickActions.contains(action.title))
                    QuickActionWidget(
                      action: action,
                      icon: switch (action.title) {
                        'New PO' => Icons.shopping_bag_outlined,
                        'Reorder' => Icons.history,
                        'RFQ Quote' => Icons.request_quote_outlined,
                        _ => Icons.warehouse_outlined,
                      },
                      onTap: () => _openSection(switch (action.title) {
                        'Reorder' => AppRoutes.orders,
                        'RFQ Quote' => AppRoutes.messages,
                        _ => AppRoutes.products,
                      }),
                    ),
              ],
            ),
            const SizedBox(height: 25),
            const SectionTitleWidget(
              title: 'PROCUREMENT OVERVIEW',
              action: 'December 2026',
            ),
            const SizedBox(height: 13),
            Row(
              children: [
                Expanded(
                  child: MetricCardWidget(
                    metric: _metrics[0],
                    icon: Icons.shopping_bag_outlined,
                    onTap: () => _openSection(AppRoutes.orders),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: MetricCardWidget(
                    metric: _metrics[1],
                    icon: Icons.local_shipping_outlined,
                    onTap: () => _openSection(AppRoutes.orders),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 11),
            Row(
              children: [
                Expanded(
                  child: MetricCardWidget(
                    metric: _metrics[2],
                    icon: Icons.payments_outlined,
                    onTap: () => _openSection(AppRoutes.orders),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: MetricCardWidget(
                    metric: _metrics[3],
                    icon: Icons.handshake_outlined,
                    onTap: () => _openSection(AppRoutes.messages),
                  ),
                ),
              ],
            ),
            if (_demandAlertVisible) ...[
              const SizedBox(height: 20),
              DemandAlertWidget(
                onReorder: () => _openSection(AppRoutes.products),
                onDismiss: () => setState(() => _demandAlertVisible = false),
              ),
            ],
            const SizedBox(height: 25),
            SectionTitleWidget(
              title: 'RECENT ORDERS',
              action: 'View all',
              onAction: () => _openSection(AppRoutes.orders),
            ),
            const SizedBox(height: 13),
            for (final order in _orders)
              OrderCardWidget(
                order: order,
                icon: switch (order.iconName) {
                  'factory' => Icons.precision_manufacturing_outlined,
                  'warehouse' => Icons.warehouse_outlined,
                  _ => Icons.inventory_2_outlined,
                },
                onTap: () => _openSection(AppRoutes.orders),
                onMore: () => _openOrderActions(order),
              ),
            const SizedBox(height: 13),
            SectionTitleWidget(
              title: 'VERIFIED VENDOR SPOTLIGHT',
              action: 'Tier 1 Partners',
              onAction: () => _openSection(AppRoutes.products),
            ),
            const SizedBox(height: 13),
            VendorCardWidget(
              vendor: _vendor,
              onTap: () => _openSection(AppRoutes.products),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationWidget(
        selectedIndex: 0,
        onTap: (index) => navigateToSection(context, index, 0),
      ),
    );
  }
}
