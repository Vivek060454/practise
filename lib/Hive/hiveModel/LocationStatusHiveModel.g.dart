// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_status_hive_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class LocationStatusHiveModelAdapter
    extends TypeAdapter<LocationStatusHiveModel> {
  @override
  final int typeId = 2;

  @override
  LocationStatusHiveModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return LocationStatusHiveModel(
      lId: fields[0] as String?,
      lCode: fields[1] as String?,
      lName: fields[2] as String?,
      lLocBroker: fields[3] as String?,
      lCreatedBy: fields[4] as String?,
      lCreatedTime: fields[5] as String?,
      lStage: fields[6] as String?,
      lsId: fields[7] as String?,
      lAnalyser: fields[8] as String?,
      lVerifier: fields[9] as String?,
      lApprover: fields[10] as String?,
      lClose: fields[11] as String?,
      lCloseBy: fields[12] as String?,
      lCloseTime: fields[13] as String?,
      rId: fields[14] as String?,
      srId: fields[15] as String?,
      lStage2LsId: fields[16] as String?,
      lStage2Invitees: fields[17] as String?,
      lStage2MeetingTime: fields[18] as String?,
      lStage6LsId: fields[19] as String?,
      lStage6Invitees: fields[20] as String?,
      lStage6MeetingTime: fields[21] as String?,
      lReschedule: fields[22] as String?,
      lRescheduleTime: fields[23] as String?,
      lModifiedBy: fields[24] as String?,
      lModifiedTime: fields[25] as String?,
      lHotColdMaybe: fields[26] as String?,
      lHotReason: fields[27] as String?,
      lHotScore: fields[28] as String?,
      lColdReason: fields[29] as String?,
      lColdScore: fields[30] as String?,
      lMaybeReason: fields[31] as String?,
      lMaybeScore: fields[32] as String?,
      documentPresent: fields[33] as String?,
      active: fields[34] as String?,
      inactivatedBy: fields[35] as String?,
      inactivatedTime: fields[36] as String?,
      lStage13LsId: fields[37] as String?,
      lStage13Invitees: fields[38] as String?,
      lStage13MeetingTime: fields[39] as String?,
      lNameChangeFlag: fields[40] as String?,
      remark: fields[41] as String?,
      remarkAV: fields[42] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, LocationStatusHiveModel obj) {
    writer
      ..writeByte(43)
      ..writeByte(0)
      ..write(obj.lId)
      ..writeByte(1)
      ..write(obj.lCode)
      ..writeByte(2)
      ..write(obj.lName)
      ..writeByte(3)
      ..write(obj.lLocBroker)
      ..writeByte(4)
      ..write(obj.lCreatedBy)
      ..writeByte(5)
      ..write(obj.lCreatedTime)
      ..writeByte(6)
      ..write(obj.lStage)
      ..writeByte(7)
      ..write(obj.lsId)
      ..writeByte(8)
      ..write(obj.lAnalyser)
      ..writeByte(9)
      ..write(obj.lVerifier)
      ..writeByte(10)
      ..write(obj.lApprover)
      ..writeByte(11)
      ..write(obj.lClose)
      ..writeByte(12)
      ..write(obj.lCloseBy)
      ..writeByte(13)
      ..write(obj.lCloseTime)
      ..writeByte(14)
      ..write(obj.rId)
      ..writeByte(15)
      ..write(obj.srId)
      ..writeByte(16)
      ..write(obj.lStage2LsId)
      ..writeByte(17)
      ..write(obj.lStage2Invitees)
      ..writeByte(18)
      ..write(obj.lStage2MeetingTime)
      ..writeByte(19)
      ..write(obj.lStage6LsId)
      ..writeByte(20)
      ..write(obj.lStage6Invitees)
      ..writeByte(21)
      ..write(obj.lStage6MeetingTime)
      ..writeByte(22)
      ..write(obj.lReschedule)
      ..writeByte(23)
      ..write(obj.lRescheduleTime)
      ..writeByte(24)
      ..write(obj.lModifiedBy)
      ..writeByte(25)
      ..write(obj.lModifiedTime)
      ..writeByte(26)
      ..write(obj.lHotColdMaybe)
      ..writeByte(27)
      ..write(obj.lHotReason)
      ..writeByte(28)
      ..write(obj.lHotScore)
      ..writeByte(29)
      ..write(obj.lColdReason)
      ..writeByte(30)
      ..write(obj.lColdScore)
      ..writeByte(31)
      ..write(obj.lMaybeReason)
      ..writeByte(32)
      ..write(obj.lMaybeScore)
      ..writeByte(33)
      ..write(obj.documentPresent)
      ..writeByte(34)
      ..write(obj.active)
      ..writeByte(35)
      ..write(obj.inactivatedBy)
      ..writeByte(36)
      ..write(obj.inactivatedTime)
      ..writeByte(37)
      ..write(obj.lStage13LsId)
      ..writeByte(38)
      ..write(obj.lStage13Invitees)
      ..writeByte(39)
      ..write(obj.lStage13MeetingTime)
      ..writeByte(40)
      ..write(obj.lNameChangeFlag)
      ..writeByte(41)
      ..write(obj.remark)
      ..writeByte(42)
      ..write(obj.remarkAV);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LocationStatusHiveModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
