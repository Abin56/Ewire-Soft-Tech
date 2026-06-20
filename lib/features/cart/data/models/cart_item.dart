import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';

class CartItem extends Equatable {
  const CartItem({
    required this.productId,
    required this.title,
    required this.thumbnail,
    required this.price,
    required this.quantity,
    this.subtitle = '',
    this.originalPrice,
    this.discountPercentage = 0,
    this.inStock = true,
  });

  final int productId;
  final String title;
  final String subtitle;
  final String thumbnail;

  final double price;

  final double? originalPrice;

  final double discountPercentage;

  final int quantity;
  final bool inStock;

  double get lineTotal => price * quantity;

  bool get hasDiscount =>
      discountPercentage > 0 ||
      (originalPrice != null && originalPrice! > price);

  double get lineSavings =>
      originalPrice == null ? 0 : (originalPrice! - price) * quantity;

  CartItem copyWith({
    String? title,
    String? subtitle,
    String? thumbnail,
    double? price,
    double? originalPrice,
    double? discountPercentage,
    int? quantity,
    bool? inStock,
  }) => CartItem(
    productId: productId,
    title: title ?? this.title,
    subtitle: subtitle ?? this.subtitle,
    thumbnail: thumbnail ?? this.thumbnail,
    price: price ?? this.price,
    originalPrice: originalPrice ?? this.originalPrice,
    discountPercentage: discountPercentage ?? this.discountPercentage,
    quantity: quantity ?? this.quantity,
    inStock: inStock ?? this.inStock,
  );

  @override
  List<Object?> get props => [
    productId,
    title,
    subtitle,
    thumbnail,
    price,
    originalPrice,
    discountPercentage,
    quantity,
    inStock,
  ];
}

class CartItemAdapter extends TypeAdapter<CartItem> {
  @override
  final int typeId = 1;

  @override
  CartItem read(BinaryReader reader) {
    final productId = reader.readInt();
    final title = reader.readString();
    final thumbnail = reader.readString();
    final price = reader.readDouble();
    final quantity = reader.readInt();
    final subtitle = reader.readString();

    final originalPriceRaw = reader.availableBytes > 0
        ? reader.readDouble()
        : 0.0;
    final discountPercentage = reader.availableBytes > 0
        ? reader.readDouble()
        : 0.0;
    final inStock = reader.availableBytes > 0 ? reader.readBool() : true;

    return CartItem(
      productId: productId,
      title: title,
      thumbnail: thumbnail,
      price: price,
      quantity: quantity,
      subtitle: subtitle,
      originalPrice: originalPriceRaw == 0 ? null : originalPriceRaw,
      discountPercentage: discountPercentage,
      inStock: inStock,
    );
  }

  @override
  void write(BinaryWriter writer, CartItem obj) {
    writer
      ..writeInt(obj.productId)
      ..writeString(obj.title)
      ..writeString(obj.thumbnail)
      ..writeDouble(obj.price)
      ..writeInt(obj.quantity)
      ..writeString(obj.subtitle)
      ..writeDouble(obj.originalPrice ?? 0)
      ..writeDouble(obj.discountPercentage)
      ..writeBool(obj.inStock);
  }
}
