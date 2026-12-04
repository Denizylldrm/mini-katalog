class Product {
  final int id;
  final String name, tagline, description, price, currency, image;
  final Map<String, String> specs;
  const Product(
    this.id,
    this.name,
    this.tagline,
    this.description,
    this.price,
    this.currency,
    this.image,
    this.specs,
  );

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    json['id'] as int,
    json['name'] as String,
    json['tagline'] as String,
    json['description'] as String,
    json['price'] as String,
    json['currency'] as String,
    json['image'] as String,
    Map<String, String>.from(json['specs'] as Map),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'tagline': tagline,
    'description': description,
    'price': price,
    'currency': currency,
    'image': image,
    'specs': specs,
  };

  String get asset => 'assets/images/${Uri.parse(image).pathSegments.last}';
}

