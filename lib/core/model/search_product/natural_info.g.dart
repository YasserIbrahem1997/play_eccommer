// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'natural_info.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class NaturalInfoAdapter extends TypeAdapter<NaturalInfo> {
  @override
  final int typeId = 2;

  @override
  NaturalInfo read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return NaturalInfo()
      .._id = fields[0] as int?
      .._nameEn = fields[1] as String?
      .._nameAr = fields[2] as String?
      .._calories = fields[3] as int?;
  }

  @override
  void write(BinaryWriter writer, NaturalInfo obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj._id)
      ..writeByte(1)
      ..write(obj._nameEn)
      ..writeByte(2)
      ..write(obj._nameAr)
      ..writeByte(3)
      ..write(obj._calories);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NaturalInfoAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
