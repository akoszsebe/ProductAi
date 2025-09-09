class Product {
  final int? id;
  final String name;
  final double price;
  final String description;
  final int stock;

  Product({this.id, required this.name, required this.price, required this.description, required this.stock});

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(id: json['id'], name: json['name'], price: (json['price'] as num).toDouble(), description: json['description'], stock: json['stock']);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {'name': name, 'price': price, 'description': description, 'stock': stock};
    if (id != null) {
      data['id'] = id;
    }
    return data;
  }

  Product copyWith({int? id, String? name, double? price, String? description, int? stock}) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      description: description ?? this.description,
      stock: stock ?? this.stock,
    );
  }
}
