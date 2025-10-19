// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ProductAdapter extends TypeAdapter<Product> {
  @override
  final int typeId = 1;

  @override
  Product read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Product()
      .._id = fields[0] as int?
      .._nameEn = fields[1] as String?
      .._nameAr = fields[2] as String?
      .._price = fields[3] as double?
      .._typeQuantity = fields[4] as String?
      .._count = fields[5] as int?
      .._total = fields[6] as double?
      .._isFavorite = fields[7] as bool?
      .._image = fields[8] as String?
      .._outOfStock = fields[9] as bool?
      .._description = fields[10] as String?
      .._alternativeProducts = (fields[11] as List?)?.cast<AlternativeProduct>()
      .._allergens = (fields[12] as List?)?.cast<Allergens>()
      .._isUnit = fields[13] as bool?
      .._quantity = fields[14] as double?
      .._naturalInfo = (fields[15] as List?)?.cast<NaturalInfo>();
  }

  @override
  void write(BinaryWriter writer, Product obj) {
    writer
      ..writeByte(16)
      ..writeByte(0)
      ..write(obj._id)
      ..writeByte(1)
      ..write(obj._nameEn)
      ..writeByte(2)
      ..write(obj._nameAr)
      ..writeByte(3)
      ..write(obj._price)
      ..writeByte(4)
      ..write(obj._typeQuantity)
      ..writeByte(5)
      ..write(obj._count)
      ..writeByte(6)
      ..write(obj._total)
      ..writeByte(7)
      ..write(obj._isFavorite)
      ..writeByte(8)
      ..write(obj._image)
      ..writeByte(9)
      ..write(obj._outOfStock)
      ..writeByte(10)
      ..write(obj._description)
      ..writeByte(11)
      ..write(obj._alternativeProducts)
      ..writeByte(12)
      ..write(obj._allergens)
      ..writeByte(13)
      ..write(obj._isUnit)
      ..writeByte(14)
      ..write(obj._quantity)
      ..writeByte(15)
      ..write(obj._naturalInfo);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ProductAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
