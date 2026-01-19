// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_form1_hive_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class LocationForm1HiveModelAdapter
    extends TypeAdapter<LocationForm1HiveModel> {
  @override
  final int typeId = 0;

  @override
  LocationForm1HiveModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return LocationForm1HiveModel(
      id: fields[0] as String?,
      locationId: fields[1] as String?,
      form1QuestionId: fields[2] as String?,
      responseJson: fields[3] as String?,
      locationDetailId: fields[4] as String?,
      userId: fields[5] as String?,
      createdAt: fields[6] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, LocationForm1HiveModel obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.locationId)
      ..writeByte(2)
      ..write(obj.form1QuestionId)
      ..writeByte(3)
      ..write(obj.responseJson)
      ..writeByte(4)
      ..write(obj.locationDetailId)
      ..writeByte(5)
      ..write(obj.userId)
      ..writeByte(6)
      ..write(obj.createdAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LocationForm1HiveModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
