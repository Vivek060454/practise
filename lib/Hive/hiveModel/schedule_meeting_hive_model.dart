import 'package:hive/hive.dart';

part 'ScheduleMeetingHiveModel.g.dart';

@HiveType(typeId: 7)
class ScheduleMeetingHiveModel extends HiveObject {
  @HiveField(0)
  String? smId;
  @HiveField(1)
  String? lsId;
  @HiveField(2)
  String? smBy;
  @HiveField(3)
  String? lId;
  @HiveField(4)
  String? smTo;
  @HiveField(5)
  String? smTime;
  @HiveField(6)
  String? smDate;
  @HiveField(7)
  String? smStatus;

  ScheduleMeetingHiveModel({
    this.smId,
    this.lsId,
    this.smBy,
    this.lId,
    this.smTo,
    this.smTime,
    this.smDate,
    this.smStatus,
  });

  factory ScheduleMeetingHiveModel.fromJson(Map<String, dynamic> json) {
    return ScheduleMeetingHiveModel(
      smId: json['sm_id'] as String?,
      lsId: json['ls_id'] as String?,
      smBy: json['sm_by'] as String?,
      lId: json['l_id'] as String?,
      smTo: json['sm_to'] as String?,
      smTime: json['sm_time'] as String?,
      smDate: json['sm_date'] as String?,
      smStatus: json['sm_status'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    'sm_id': smId,
    'ls_id': lsId,
    'sm_by': smBy,
    'l_id': lId,
    'sm_to': smTo,
    'sm_time': smTime,
    'sm_date': smDate,
    'sm_status': smStatus,
  };
}
