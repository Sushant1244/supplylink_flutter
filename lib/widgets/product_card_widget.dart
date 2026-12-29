import 'package:material_ui/material_ui.dart';

import '../models/product_model.dart';

class ProductCardWidget extends StatelessWidget {
  final ProductModel product;
  final VoidCallback? onQuote;
  final VoidCallback? onAddToPO;

  const ProductCardWidget({
    super.key,
    required this.product,
    this.onQuote,
    this.onAddToPO,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE6EAF1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product Image
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  product.image,
                  height: 145,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) {
                    return Container(
                      height: 145,
                      color: const Color(0xFFE9EDFF),
                      child: const Center(
                        child: Icon(
                          Icons.inventory_2,
                          size: 40,
                          color: Color(0xFF2146B8),
                        ),
                      ),
                    );
                  },
                ),
              ),

              Positioned(
                top: 7,
                left: 7,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 7,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '● ${product.badge}',
                    style: const TextStyle(
                      fontSize: 10,
                      color: Colors.teal,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              Positioned(
                top: 7,
                right: 7,
                child: CircleAvatar(
                  radius: 14,
                  backgroundColor: Colors.white,
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    icon: const Icon(Icons.bookmark_border, size: 17),
                    onPressed: () {},
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 9),

          // SKU
          Row(
            children: [
              Expanded(
                child: Text(
                  'SKU: ${product.sku}',
                  style: const TextStyle(
                    fontSize: 10,
                    color: Color(0xFF6D7483),
                  ),
                ),
              ),
              const Text(
                'Custom Bulk Branding Available',
                style: TextStyle(fontSize: 9, color: Color(0xFF00836F)),
              ),
            ],
          ),

          const SizedBox(height: 5),

          // Product Name
          Text(
            product.name,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Color(0xFF182033),
            ),
          ),

          const SizedBox(height: 5),

          // Supplier
          Text(
            '${product.supplier}  •  ★ ${product.rating}  •  ${product.location}',
            style: const TextStyle(fontSize: 11, color: Color(0xFF6D7483)),
          ),

          const SizedBox(height: 10),

          // Price
          Container(
            padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(
              color: const Color(0xFFF0F4FF),
              borderRadius: BorderRadius.circular(11),
            ),
            child: Row(
              children: [
                Text(
                  '₨ ${product.price}',
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF123B8C),
                  ),
                ),
                Text(
                  ' / ${product.unit}',
                  style: const TextStyle(fontSize: 10),
                ),
                const Spacer(),
                Text(
                  product.offer,
                  style: const TextStyle(
                    fontSize: 10,
                    color: Color(0xFF123B8C),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 9),

          // MOQ and Stock
          Row(
            children: [
              const Icon(
                Icons.inventory_2_outlined,
                size: 12,
                color: Colors.grey,
              ),
              const SizedBox(width: 4),
              Text('MOQ: ${product.moq}', style: const TextStyle(fontSize: 9)),
              const Spacer(),
              const Icon(
                Icons.check_circle_outline,
                size: 12,
                color: Colors.teal,
              ),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  product.stock,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 9, color: Colors.teal),
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // Buttons
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: onQuote,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.black87,
                    side: const BorderSide(color: Color(0xFFDDE0EA)),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Request Quote',
                    style: TextStyle(fontSize: 10),
                  ),
                ),
              ),

              const SizedBox(width: 7),

              Expanded(
                child: ElevatedButton.icon(
                  onPressed: onAddToPO,
                  icon: const Icon(Icons.add_shopping_cart, size: 13),
                  label: const Text(
                    'Add to PO',
                    style: TextStyle(fontSize: 10),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2146B8),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
