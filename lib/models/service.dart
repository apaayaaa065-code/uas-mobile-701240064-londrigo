
class Service {
  final String id;
  final String name;
  final String category;
  final int price;
  final String description;

  Service({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.description,
  });

  factory Service.fromJson(Map<String, dynamic> json) {
    return Service(
      id: json['id']?.toString() ?? '',
      name: json['name'] ?? '',
      category: json['category'] ?? '',
      price: int.tryParse(json['price'].toString()) ?? 0,
      description: json['description'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'category': category,
      'price': price,
      'description': description,
    };
  }
}
