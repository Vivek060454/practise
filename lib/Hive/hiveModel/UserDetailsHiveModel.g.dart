// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_details_hive_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UserDetailsHiveModelAdapter extends TypeAdapter<UserDetailsHiveModel> {
  @override
  final int typeId = 1;

  @override
  UserDetailsHiveModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UserDetailsHiveModel(
      uId: fields[0] as String?,
      uName: fields[1] as String?,
      uEmail: fields[2] as String?,
      uType: fields[3] as String?,
      uMobileNo: fields[4] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, UserDetailsHiveModel obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.uId)
      ..writeByte(1)
      ..write(obj.uName)
      ..writeByte(2)
      ..write(obj.uEmail)
      ..writeByte(3)
      ..write(obj.uType)
      ..writeByte(4)
      ..write(obj.uMobileNo);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserDetailsHiveModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
