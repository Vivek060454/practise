// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'schedule_meeting_hive_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ScheduleMeetingHiveModelAdapter
    extends TypeAdapter<ScheduleMeetingHiveModel> {
  @override
  final int typeId = 7;

  @override
  ScheduleMeetingHiveModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ScheduleMeetingHiveModel(
      smId: fields[0] as String?,
      lsId: fields[1] as String?,
      smBy: fields[2] as String?,
      lId: fields[3] as String?,
      smTo: fields[4] as String?,
      smTime: fields[5] as String?,
      smDate: fields[6] as String?,
      smStatus: fields[7] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, ScheduleMeetingHiveModel obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.smId)
      ..writeByte(1)
      ..write(obj.lsId)
      ..writeByte(2)
      ..write(obj.smBy)
      ..writeByte(3)
      ..write(obj.lId)
      ..writeByte(4)
      ..write(obj.smTo)
      ..writeByte(5)
      ..write(obj.smTime)
      ..writeByte(6)
      ..write(obj.smDate)
      ..writeByte(7)
      ..write(obj.smStatus);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ScheduleMeetingHiveModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
