// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'alternative_product.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class AlternativeProductAdapter extends TypeAdapter<AlternativeProduct> {
  @override
  final int typeId = 3;

  @override
  AlternativeProduct read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return AlternativeProduct()
      .._id = fields[0] as int?
      .._nameEn = fields[1] as String?
      .._nameAr = fields[2] as String?
      .._price = fields[3] as double?
      .._outOfStock = fields[4] as bool?
      .._description = fields[5] as String?
      .._image = fields[6] as String?;
  }

  @override
  void write(BinaryWriter writer, AlternativeProduct obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj._id)
      ..writeByte(1)
      ..write(obj._nameEn)
      ..writeByte(2)
      ..write(obj._nameAr)
      ..writeByte(3)
      ..write(obj._price)
      ..writeByte(4)
      ..write(obj._outOfStock)
      ..writeByte(5)
      ..write(obj._description)
      ..writeByte(6)
      ..write(obj._image);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AlternativeProductAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
