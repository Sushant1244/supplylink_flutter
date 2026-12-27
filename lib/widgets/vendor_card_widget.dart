
import 'package:flutter/material.dart';
import '../models/dashboard_model.dart';

class VendorCardWidget extends StatelessWidget {
  final VendorModel vendor;

  const VendorCardWidget({
    super.key,
    required this.vendor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE6EAF1)),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(
              vendor.image,
              width: 60,
              height: 60,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) {
                return Container(
                  width: 60,
                  height: 60,
                  color: const Color(0xFFE9EDFF),
                  child: const Icon(Icons.factory),
                );
              },
            ),
          ),

          const SizedBox(width: 10),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  vendor.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                    color: Color(0xFF182033),
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  vendor.description,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF6D7483),
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  vendor.rating,
                  style: const TextStyle(
                    fontSize: 10,
                    color: Color(0xFF00836F),
                  ),
                ),
              ],
            ),
          ),

          const Icon(
            Icons.arrow_forward_ios,
            size: 15,
            color: Color(0xFF2146B8),
          ),
        ],
      ),
    );
  }
}
