class Product {
  final String id;
  final String productName;
  final int productCode;
  final String img;
  final int qty;
  final double unitPrice;
  final double totalPrice;

  Product({
    required this.id,
    required this.productName,
    required this.productCode,
    required this.img,
    required this.qty,
    required this.unitPrice,
    required this.totalPrice,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['_id']?.toString() ?? '',
      productName: json['ProductName']?.toString() ?? '',
      productCode: int.tryParse(
            json['ProductCode']?.toString() ?? '',
          ) ??
          0,
      img: json['Img']?.toString() ?? '',
      qty: int.tryParse(
            json['Qty']?.toString() ?? '',
          ) ??
          0,
      unitPrice: double.tryParse(
            json['UnitPrice']?.toString() ?? '',
          ) ??
          0,
      totalPrice: double.tryParse(
            json['TotalPrice']?.toString() ?? '',
          ) ??
          0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'ProductName': productName,
      'ProductCode': productCode,
      'Img': img,
      'Qty': qty,
      'UnitPrice': unitPrice,
      'TotalPrice': totalPrice,
    };
  }
}