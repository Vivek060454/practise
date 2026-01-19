// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'broker_survey_details_hive_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class BrokerSurveyDetailsHiveModelAdapter
    extends TypeAdapter<BrokerSurveyDetailsHiveModel> {
  @override
  final int typeId = 5;

  @override
  BrokerSurveyDetailsHiveModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return BrokerSurveyDetailsHiveModel(
      lsbId: fields[0] as String?,
      lId: fields[1] as String?,
      bqId: fields[2] as String?,
      lsbAnswer: fields[3] as String?,
      lsbAnswerWithMarks: fields[4] as String?,
      lsbScore: fields[5] as String?,
      lsbBy: fields[6] as String?,
      lsbTime: fields[7] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, BrokerSurveyDetailsHiveModel obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.lsbId)
      ..writeByte(1)
      ..write(obj.lId)
      ..writeByte(2)
      ..write(obj.bqId)
      ..writeByte(3)
      ..write(obj.lsbAnswer)
      ..writeByte(4)
      ..write(obj.lsbAnswerWithMarks)
      ..writeByte(5)
      ..write(obj.lsbScore)
      ..writeByte(6)
      ..write(obj.lsbBy)
      ..writeByte(7)
      ..write(obj.lsbTime);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BrokerSurveyDetailsHiveModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
