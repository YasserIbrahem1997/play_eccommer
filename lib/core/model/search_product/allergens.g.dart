// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'allergens.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class AllergensAdapter extends TypeAdapter<Allergens> {
  @override
  final int typeId = 4;

  @override
  Allergens read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Allergens()
      .._id = fields[0] as int?
      .._nameEn = fields[1] as String?
      .._nameAr = fields[2] as String?
      .._image = fields[3] as String?;
  }

  @override
  void write(BinaryWriter writer, Allergens obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj._id)
      ..writeByte(1)
      ..write(obj._nameEn)
      ..writeByte(2)
      ..write(obj._nameAr)
      ..writeByte(3)
      ..write(obj._image);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AllergensAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
