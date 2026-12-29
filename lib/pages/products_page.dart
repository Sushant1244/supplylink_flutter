import 'package:material_ui/material_ui.dart';

import '../app_routes.dart';
import '../models/product_model.dart';
import '../widgets/product_card_widget.dart';
import '../widgets/bottom_navigation_widget.dart';

class ProductsPage extends StatefulWidget {
  const ProductsPage({super.key});

  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  int selectedIndex = 1;

  String selectedCategory = 'All';

  final TextEditingController searchController = TextEditingController();

  final List<String> categories = ['All', 'Packaging', 'Hardware', 'Textiles'];

  final List<ProductModel> products = const [
    ProductModel(
      name: 'Industrial Grade Stretch Pallet Film 23 Micron',
      sku: 'IND-ST-23M',
      supplier: 'Everest Industrial Corp.',
      location: 'Birgunj',
      price: '650',
      unit: 'roll',
      offer: '₨520 for 50+ rolls',
      moq: '20 rolls',
      stock: '450 rolls ready to ship',
      rating: '4.8',
      image:
          'https://images.unsplash.com/photo-1586528116311-ad8dd3c8310d?w=900',
      badge: 'In Stock KTM Hub',
      category: 'Packaging',
    ),

    ProductModel(
      name: 'Heavy Duty Corrugated Carton Boxes (7-Ply Master)',
      sku: 'PKG-BOX-7PLY',
      supplier: 'Bagmati Packaging Udyog',
      location: 'Hetauda',
      price: '145',
      unit: 'pc',
      offer: '₨118 for 1,000+ pcs',
      moq: '200 pcs',
      stock: '12,500 pcs in central hub',
      rating: '4.9',
      image:
          'https://images.unsplash.com/photo-1607082349566-187342175e2f?w=900',
      badge: 'Dispatch 24h',
      category: 'Packaging',
    ),

    ProductModel(
      name: 'Precision Hex Structural Fasteners M8 × 65mm',
      sku: 'HDW-FST-M8SS',
      supplier: 'Shree Krishna Steels',
      location: 'Biratnagar',
      price: '28',
      unit: 'unit',
      offer: '₨22.50 for 5,000+',
      moq: '500 units',
      stock: '40,000 units in stock',
      rating: '4.7',
      image:
          'https://images.unsplash.com/photo-1586864387967-d02ef85d93e8?w=900',
      badge: 'Direct Mill Supply',
      category: 'Hardware',
    ),
  ];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filteredProducts = products.where((product) {
      final matchesCategory =
          selectedCategory == 'All' || product.category == selectedCategory;

      final query = searchController.text.toLowerCase();

      final matchesSearch =
          product.name.toLowerCase().contains(query) ||
          product.sku.toLowerCase().contains(query) ||
          product.supplier.toLowerCase().contains(query);

      return matchesCategory && matchesSearch;
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 14, 18, 24),
          children: [
            // Header
            Row(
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
                  onPressed: () {},
                  icon: const Icon(Icons.search, size: 21),
                  color: const Color(0xFF596274),
                  visualDensity: VisualDensity.compact,
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.notifications_none, size: 21),
                  color: const Color(0xFF596274),
                  visualDensity: VisualDensity.compact,
                ),
                const SizedBox(width: 4),
                const CircleAvatar(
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
              ],
            ),

            const SizedBox(height: 18),

            // Search and Filter
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 42,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: const Color(0xFFE5E6EE)),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.search, size: 18, color: Colors.grey),

                        const SizedBox(width: 7),

                        Expanded(
                          child: TextField(
                            controller: searchController,
                            onChanged: (_) => setState(() {}),
                            decoration: const InputDecoration(
                              hintText: 'Search products, SKUs, wholesale...',
                              hintStyle: TextStyle(fontSize: 10),
                              border: InputBorder.none,
                              isDense: true,
                            ),
                            style: const TextStyle(fontSize: 11),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(width: 7),

                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.tune, size: 14),
                  label: const Text(
                    'Filter  3',
                    style: TextStyle(fontSize: 10),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2146B8),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 13,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(9),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 13),

            // Categories
            SizedBox(
              height: 34,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                separatorBuilder: (_, _) => const SizedBox(width: 7),
                itemBuilder: (context, index) {
                  final category = categories[index];

                  final isSelected = selectedCategory == category;

                  return ChoiceChip(
                    label: Text(
                      category,
                      style: TextStyle(
                        fontSize: 10,
                        color: isSelected ? Colors.white : Colors.black87,
                      ),
                    ),
                    selected: isSelected,
                    onSelected: (_) {
                      setState(() {
                        selectedCategory = category;
                      });
                    },
                    selectedColor: const Color(0xFF2146B8),
                    backgroundColor: Colors.white,
                    side: BorderSide.none,
                    showCheckmark: false,
                  );
                },
              ),
            ),

            const SizedBox(height: 10),

            // Filter Tags
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                filterTag('Under ₨5,000'),
                filterTag('Low MOQ (<100)'),
                filterTag('Birgunj/KTM Hub'),
              ],
            ),

            const SizedBox(height: 14),

            // Verified SKU Information
            const Row(
              children: [
                Icon(Icons.verified, color: Colors.teal, size: 14),

                SizedBox(width: 5),

                Expanded(
                  child: Text(
                    '4,812 Verified SKUs in Nepal',
                    style: TextStyle(fontSize: 10, color: Colors.black54),
                  ),
                ),

                Icon(Icons.bolt, size: 14, color: Color(0xFF2146B8)),

                Text(
                  ' Tier Rate: High to Low',
                  style: TextStyle(
                    fontSize: 9,
                    color: Color(0xFF2146B8),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Product List
            if (filteredProducts.isEmpty)
              const Padding(
                padding: EdgeInsets.all(30),
                child: Center(child: Text('No products found')),
              )
            else
              ...filteredProducts.map(
                (product) => ProductCardWidget(
                  product: product,
                  onQuote: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Quote requested for ${product.name}'),
                      ),
                    );
                  },
                  onAddToPO: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('${product.name} added to PO')),
                    );
                  },
                ),
              ),

            // Freight Savings
            Container(
              padding: const EdgeInsets.all(13),
              decoration: BoxDecoration(
                color: const Color(0xFFEFF1FF),
                borderRadius: BorderRadius.circular(13),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.auto_awesome, color: Colors.teal, size: 20),

                  SizedBox(width: 9),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Consolidated Pallet Freight Savings',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 5),

                        Text(
                          'Combine Stretch Film with Corrugated Boxes '
                          'from the same Birgunj shipping corridor to '
                          'save ₨8,400 in transit handling charges.',
                          style: TextStyle(fontSize: 10, color: Colors.black54),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      // Bottom Navigation
      bottomNavigationBar: BottomNavigationWidget(
        selectedIndex: selectedIndex,
        onTap: (index) => navigateToSection(context, index, selectedIndex),
      ),
    );
  }

  Widget filterTag(String title) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0xFFE9EBF3),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text('$title  ×', style: const TextStyle(fontSize: 9)),
    );
  }
}
