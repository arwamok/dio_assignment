class ProductsResponse {
  List<Product> products = [];

  ProductsResponse.fromJson(Map<String, dynamic> json) {
    json['products']
        .forEach((e) => products.add(Product.fromJson(e)));
  }
}

class Product {
  final int? id;
  final String? title;
  final String? description;
  final double? price;
  final String? thumbnail;

  Product({
    this.id,
    this.title,
    this.description,
    this.price,
    this.thumbnail,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json['id'],
    title: json['title'],
    description: json['description'],
    price: (json['price'] as num?)?.toDouble(),
    thumbnail: json['thumbnail'],
  );
}
