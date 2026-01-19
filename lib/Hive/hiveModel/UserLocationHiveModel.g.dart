// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_location_hive_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UserLocationHiveModelAdapter extends TypeAdapter<UserLocationHiveModel> {
  @override
  final int typeId = 8;

  @override
  UserLocationHiveModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UserLocationHiveModel(
      rId: fields[0] as String?,
      rName: fields[1] as String?,
      srId: fields[2] as String?,
      srName: fields[3] as String?,
      pcId: fields[4] as String?,
      fromLocation: fields[5] as String?,
      toLocation: fields[6] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, UserLocationHiveModel obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.rId)
      ..writeByte(1)
      ..write(obj.rName)
      ..writeByte(2)
      ..write(obj.srId)
      ..writeByte(3)
      ..write(obj.srName)
      ..writeByte(4)
      ..write(obj.pcId)
      ..writeByte(5)
      ..write(obj.fromLocation)
      ..writeByte(6)
      ..write(obj.toLocation);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserLocationHiveModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
