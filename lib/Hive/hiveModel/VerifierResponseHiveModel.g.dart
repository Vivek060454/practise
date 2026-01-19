// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verifier_response_hive_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class VerifierResponseHiveModelAdapter
    extends TypeAdapter<VerifierResponseHiveModel> {
  @override
  final int typeId = 9;

  @override
  VerifierResponseHiveModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return VerifierResponseHiveModel(
      paybackMonth: fields[0] as String?,
      margin: fields[1] as String?,
      noOfStaff: fields[2] as String?,
      capex: fields[3] as String?,
      businessProjection1: fields[4] as String?,
      businessProjection6: fields[5] as String?,
      businessProjection12: fields[6] as String?,
      businessProjection60: fields[7] as String?,
      ratingBrandCommunication: fields[8] as String?,
      ratingBusinessPotential: fields[9] as String?,
      comments: fields[10] as String?,
      lId: fields[11] as String?,
      createdAt: fields[12] as String?,
      createdBy: fields[13] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, VerifierResponseHiveModel obj) {
    writer
      ..writeByte(14)
      ..writeByte(0)
      ..write(obj.paybackMonth)
      ..writeByte(1)
      ..write(obj.margin)
      ..writeByte(2)
      ..write(obj.noOfStaff)
      ..writeByte(3)
      ..write(obj.capex)
      ..writeByte(4)
      ..write(obj.businessProjection1)
      ..writeByte(5)
      ..write(obj.businessProjection6)
      ..writeByte(6)
      ..write(obj.businessProjection12)
      ..writeByte(7)
      ..write(obj.businessProjection60)
      ..writeByte(8)
      ..write(obj.ratingBrandCommunication)
      ..writeByte(9)
      ..write(obj.ratingBusinessPotential)
      ..writeByte(10)
      ..write(obj.comments)
      ..writeByte(11)
      ..write(obj.lId)
      ..writeByte(12)
      ..write(obj.createdAt)
      ..writeByte(13)
      ..write(obj.createdBy);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is VerifierResponseHiveModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
