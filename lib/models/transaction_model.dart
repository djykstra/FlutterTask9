class TransactionModel {
  final int? id;
  final int productId;
  final int quantity;
  final double totalPrice;
  final String date;

  TransactionModel({
    this.id,
    required this.productId,
    required this.quantity,
    required this.totalPrice,
    required this.date,
  });

  // Convert TransactionModel object to Map (for storing in SQLite)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'product_id': productId,
      'quantity': quantity,
      'total_price': totalPrice,
      'date': date,
    };
  }

  // Convert Map (from SQLite) to TransactionModel object
  factory TransactionModel.fromMap(Map<String, dynamic> map) {
    return TransactionModel(
      id: map['id'] as int?,
      productId: map['product_id'] as int,
      quantity: map['quantity'] as int,
      totalPrice: (map['total_price'] as num).toDouble(),
      date: map['date'] as String,
    );
  }
}
