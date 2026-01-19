// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_form2_hive_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class LocationForm2HiveModelAdapter
    extends TypeAdapter<LocationForm2HiveModel> {
  @override
  final int typeId = 6;

  @override
  LocationForm2HiveModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return LocationForm2HiveModel(
      id: fields[0] as String?,
      locationId: fields[1] as String?,
      sAnalysisJson: fields[2] as String?,
      wAnalysisJson: fields[3] as String?,
      oAnalysisJson: fields[4] as String?,
      tAnalysisJson: fields[5] as String?,
      rAnalysisJson: fields[6] as String?,
      userId: fields[7] as String?,
      createdAt: fields[8] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, LocationForm2HiveModel obj) {
    writer
      ..writeByte(9)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.locationId)
      ..writeByte(2)
      ..write(obj.sAnalysisJson)
      ..writeByte(3)
      ..write(obj.wAnalysisJson)
      ..writeByte(4)
      ..write(obj.oAnalysisJson)
      ..writeByte(5)
      ..write(obj.tAnalysisJson)
      ..writeByte(6)
      ..write(obj.rAnalysisJson)
      ..writeByte(7)
      ..write(obj.userId)
      ..writeByte(8)
      ..write(obj.createdAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LocationForm2HiveModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
