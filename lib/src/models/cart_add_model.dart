
class CartAddModel {
  int? id;
  List<CartProduct>? products;
  double? total;
  double? discountedTotal;
  int? userId;
  int? totalProducts;
  int? totalQuantity;

  CartAddModel({
    this.id,
    this.products,
    this.total,
    this.discountedTotal,
    this.userId,
    this.totalProducts,
    this.totalQuantity,
  });

  factory CartAddModel.fromJson(Map<String, dynamic> json) {
    return CartAddModel(
      id: json['id'],
      products: (json['products'] as List?)
          ?.map((item) => CartProduct.fromJson(item))
          .toList(),
      total: (json['total'] as num?)?.toDouble(),
      discountedTotal:
          (json['discountedTotal'] as num?)?.toDouble(),
      userId: json['userId'],
      totalProducts: json['totalProducts'],
      totalQuantity: json['totalQuantity'],
    );
  }
}

class CartProduct {
  int? id;
  String? title;
  double? price;
  int? quantity;
  double? total;
  double? discountPercentage;
  double? discountedPrice;
  String? thumbnail;

  CartProduct({
    this.id,
    this.title,
    this.price,
    this.quantity,
    this.total,
    this.discountPercentage,
    this.discountedPrice,
    this.thumbnail,
  });

  factory CartProduct.fromJson(Map<String, dynamic> json) {
    return CartProduct(
      id: json['id'],
      title: json['title'],
      price: (json['price'] as num?)?.toDouble(),
      quantity: json['quantity'],
      total: (json['total'] as num?)?.toDouble(),
      discountPercentage:
          (json['discountPercentage'] as num?)?.toDouble(),
      discountedPrice:
          (json['discountedPrice'] as num?)?.toDouble(),
      thumbnail: json['thumbnail'],
    );
  }
}
