// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_details_hive_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class LocationDetailsHiveModelAdapter
    extends TypeAdapter<LocationDetailsHiveModel> {
  @override
  final int typeId = 3;

  @override
  LocationDetailsHiveModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return LocationDetailsHiveModel(
      ldId: fields[0] as String?,
      lId: fields[1] as String?,
      lAddr1: fields[2] as String?,
      lAddr2: fields[3] as String?,
      lLandmark: fields[4] as String?,
      lSubcity: fields[5] as String?,
      lCity: fields[6] as String?,
      lPincode: fields[7] as String?,
      lLat: fields[8] as String?,
      lLong: fields[9] as String?,
      lOtherDetails: fields[10] as String?,
      lPhoto: fields[11] as String?,
      lVideo: fields[12] as String?,
      lPercentage: fields[13] as String?,
      lPercentageAnalyser: fields[14] as String?,
      bRating1: fields[15] as String?,
      bRating2: fields[16] as String?,
      bRating3: fields[17] as String?,
      bRating4: fields[18] as String?,
      bRating5: fields[19] as String?,
      bRating6: fields[20] as String?,
      aRatingFrB: fields[21] as String?,
      aRatingFrL: fields[22] as String?,
      lFloorPlan: fields[23] as String?,
      lifeCycleFirstCut: fields[24] as String?,
      heatMapFile: fields[25] as String?,
      lifeCycleFinalCut: fields[26] as String?,
      analyserRating: fields[27] as String?,
      locationRating: fields[28] as String?,
      lifeCycleFinalCutBy: fields[29] as String?,
      lifeCycleFinalCutTime: fields[30] as String?,
      analyserRatingBy: fields[31] as String?,
      analyserRatingTime: fields[32] as String?,
      locationRatingBy: fields[33] as String?,
      locationRatingTime: fields[34] as String?,
      heatMapUpdatedBy: fields[35] as String?,
      heatMapUpdatedTime: fields[36] as String?,
      analyserVideo: fields[37] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, LocationDetailsHiveModel obj) {
    writer
      ..writeByte(38)
      ..writeByte(0)
      ..write(obj.ldId)
      ..writeByte(1)
      ..write(obj.lId)
      ..writeByte(2)
      ..write(obj.lAddr1)
      ..writeByte(3)
      ..write(obj.lAddr2)
      ..writeByte(4)
      ..write(obj.lLandmark)
      ..writeByte(5)
      ..write(obj.lSubcity)
      ..writeByte(6)
      ..write(obj.lCity)
      ..writeByte(7)
      ..write(obj.lPincode)
      ..writeByte(8)
      ..write(obj.lLat)
      ..writeByte(9)
      ..write(obj.lLong)
      ..writeByte(10)
      ..write(obj.lOtherDetails)
      ..writeByte(11)
      ..write(obj.lPhoto)
      ..writeByte(12)
      ..write(obj.lVideo)
      ..writeByte(13)
      ..write(obj.lPercentage)
      ..writeByte(14)
      ..write(obj.lPercentageAnalyser)
      ..writeByte(15)
      ..write(obj.bRating1)
      ..writeByte(16)
      ..write(obj.bRating2)
      ..writeByte(17)
      ..write(obj.bRating3)
      ..writeByte(18)
      ..write(obj.bRating4)
      ..writeByte(19)
      ..write(obj.bRating5)
      ..writeByte(20)
      ..write(obj.bRating6)
      ..writeByte(21)
      ..write(obj.aRatingFrB)
      ..writeByte(22)
      ..write(obj.aRatingFrL)
      ..writeByte(23)
      ..write(obj.lFloorPlan)
      ..writeByte(24)
      ..write(obj.lifeCycleFirstCut)
      ..writeByte(25)
      ..write(obj.heatMapFile)
      ..writeByte(26)
      ..write(obj.lifeCycleFinalCut)
      ..writeByte(27)
      ..write(obj.analyserRating)
      ..writeByte(28)
      ..write(obj.locationRating)
      ..writeByte(29)
      ..write(obj.lifeCycleFinalCutBy)
      ..writeByte(30)
      ..write(obj.lifeCycleFinalCutTime)
      ..writeByte(31)
      ..write(obj.analyserRatingBy)
      ..writeByte(32)
      ..write(obj.analyserRatingTime)
      ..writeByte(33)
      ..write(obj.locationRatingBy)
      ..writeByte(34)
      ..write(obj.locationRatingTime)
      ..writeByte(35)
      ..write(obj.heatMapUpdatedBy)
      ..writeByte(36)
      ..write(obj.heatMapUpdatedTime)
      ..writeByte(37)
      ..write(obj.analyserVideo);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LocationDetailsHiveModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
