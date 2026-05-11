class UserModel {
  final String id;
  final String fullName;
  final String email;

  UserModel({required this.id, required this.fullName, required this.email});

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    id: json['id'] ?? json['_id'] ?? '',
    fullName: json['fullName'] ?? '',
    email: json['email'] ?? '',
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'fullName': fullName,
    'email': email,
  };
}

class CuisineModel {
  final String id;
  final String name;
  final String imageUrl;
  final String description;

  CuisineModel({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.description,
  });

  factory CuisineModel.fromJson(Map<String, dynamic> json) => CuisineModel(
    id: json['_id'] ?? '',
    name: json['name'] ?? '',
    imageUrl: json['imageUrl'] ?? '',
    description: json['description'] ?? '',
  );
}

class FoodModel {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final String cuisineName;
  final String cuisineId;

  FoodModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.cuisineName,
    required this.cuisineId,
  });

  factory FoodModel.fromJson(Map<String, dynamic> json) {
    final cuisine = json['cuisine'];
    return FoodModel(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      imageUrl: json['imageUrl'] ?? '',
      cuisineName: cuisine is Map ? cuisine['name'] ?? '' : '',
      cuisineId: cuisine is Map
          ? cuisine['_id'] ?? ''
          : cuisine?.toString() ?? '',
    );
  }
}

class CartItem {
  final FoodModel food;
  int quantity;

  CartItem({required this.food, this.quantity = 1});

  double get subtotal => food.price * quantity;
}

class OrderModel {
  final String id;
  final double itemsTotal;
  final double discount;
  final double tax;
  final double deliveryCharges;
  final double totalPay;
  final String status;
  final DateTime createdAt;

  OrderModel({
    required this.id,
    required this.itemsTotal,
    required this.discount,
    required this.tax,
    required this.deliveryCharges,
    required this.totalPay,
    required this.status,
    required this.createdAt,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) => OrderModel(
    id: json['_id'] ?? '',
    itemsTotal: (json['itemsTotal'] ?? 0).toDouble(),
    discount: (json['discount'] ?? 0).toDouble(),
    tax: (json['tax'] ?? 0).toDouble(),
    deliveryCharges: (json['deliveryCharges'] ?? 0).toDouble(),
    totalPay: (json['totalPay'] ?? 0).toDouble(),
    status: json['status'] ?? 'confirmed',
    createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
  );
}
