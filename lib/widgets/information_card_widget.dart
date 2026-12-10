import 'package:material_ui/material_ui.dart';

import '../models/onboarding_model.dart';

class InformationCard extends StatelessWidget {
  final OnboardingModel data;

  const InformationCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF18264A).withValues(alpha: 0.1),
            blurRadius: 13,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                height: 33,
                width: 33,
                decoration: BoxDecoration(
                  color: const Color(0xFFE5E9FF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.auto_awesome,
                  color: Color(0xFF00695C),
                  size: 25,
                ),
              ),

              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F2FF),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  data.label,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF00695C),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          Text(
            data.title,
            style: const TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
              color: Color(0xFF182033),
            ),
          ),

          const SizedBox(height: 10),

          Text(
            data.description,
            style: const TextStyle(
              fontSize: 14,
              height: 1.5,
              color: Color(0xFF4A4E5E),
            ),
          ),

          const Spacer(),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
            decoration: BoxDecoration(
              color: const Color(0xFFF1F2FF),
              borderRadius: BorderRadius.circular(11),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.trending_down,
                  color: Color(0xFF00695C),
                  size: 18,
                ),

                const SizedBox(width: 8),

                Expanded(
                  child: Text(
                    data.metric,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF4A4E5E),
                    ),
                  ),
                ),

                Text(
                  data.value,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF00695C),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
