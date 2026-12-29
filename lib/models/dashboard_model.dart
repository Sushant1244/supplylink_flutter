
class QuickActionModel {
  final String title;
  final String iconName;

  const QuickActionModel({
    required this.title,
    required this.iconName,
  });
}

class MetricModel {
  final String title;
  final String value;
  final String note;
  final String iconName;

  const MetricModel({
    required this.title,
    required this.value,
    required this.note,
    required this.iconName,
  });
}

class OrderModel {
  final String supplier;
  final String order;
  final String product;
  final String price;
  final String status;
  final String iconName;

  const OrderModel({
    required this.supplier,
    required this.order,
    required this.product,
    required this.price,
    required this.status,
    required this.iconName,
  });
}

class VendorModel {
  final String name;
  final String description;
  final String rating;
  final String image;

  const VendorModel({
    required this.name,
    required this.description,
    required this.rating,
    required this.image,
  });
}
