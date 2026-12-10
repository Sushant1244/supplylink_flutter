
class OnboardingModel {
  final String title;
  final String description;
  final String label;
  final String metric;
  final String value;

  const OnboardingModel({
    required this.title,
    required this.description,
    required this.label,
    required this.metric,
    required this.value,
  });

  static const List<OnboardingModel> onboardingData = [
    OnboardingModel(
      title: 'Verified Suppliers, Better Sourcing',
      description:
          'Discover trusted manufacturers and distributors across Nepal and South Asia.',
      label: '10K+ Vetted',
      metric: 'Verified suppliers',
      value: 'Across South Asia',
    ),
    OnboardingModel(
      title: 'Connect With Trusted Suppliers',
      description:
          'Compare wholesale offers and build reliable business relationships in one place.',
      label: 'Direct network',
      metric: 'Supplier access',
      value: 'Made simple',
    ),
    OnboardingModel(
      title: 'Smart AI Demand Insights',
      description:
          'Predictive reorder forecasting, automated bulk tier savings, and anomaly mitigation before stockouts hit.',
      label: 'Autonomous',
      metric: 'Annual Holding Costs',
      value: '-18.6% Saved',
    ),
  ];
}
