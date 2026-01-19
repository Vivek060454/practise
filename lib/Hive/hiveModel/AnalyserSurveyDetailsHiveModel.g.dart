// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'analyser_survey_details_hive_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class AnalyserSurveyDetailsHiveModelAdapter
    extends TypeAdapter<AnalyserSurveyDetailsHiveModel> {
  @override
  final int typeId = 4;

  @override
  AnalyserSurveyDetailsHiveModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return AnalyserSurveyDetailsHiveModel(
      lsaId: fields[0] as String?,
      lId: fields[1] as String?,
      aqId: fields[2] as String?,
      lsaAnswer: fields[3] as String?,
      lsaAnswerWithMarks: fields[4] as String?,
      lsaScore: fields[5] as String?,
      lsaBy: fields[6] as String?,
      lsaTime: fields[7] as String?,
      lsaRemark: fields[8] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, AnalyserSurveyDetailsHiveModel obj) {
    writer
      ..writeByte(9)
      ..writeByte(0)
      ..write(obj.lsaId)
      ..writeByte(1)
      ..write(obj.lId)
      ..writeByte(2)
      ..write(obj.aqId)
      ..writeByte(3)
      ..write(obj.lsaAnswer)
      ..writeByte(4)
      ..write(obj.lsaAnswerWithMarks)
      ..writeByte(5)
      ..write(obj.lsaScore)
      ..writeByte(6)
      ..write(obj.lsaBy)
      ..writeByte(7)
      ..write(obj.lsaTime)
      ..writeByte(8)
      ..write(obj.lsaRemark);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AnalyserSurveyDetailsHiveModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
