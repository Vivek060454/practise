import 'package:hive/hive.dart';

part 'UserLocationHiveModel.g.dart';

@HiveType(typeId: 8)
class UserLocationHiveModel extends HiveObject {
  @HiveField(0)
  String? rId;
  @HiveField(1)
  String? rName;
  @HiveField(2)
  String? srId;
  @HiveField(3)
  String? srName;
  @HiveField(4)
  String? pcId;
  @HiveField(5)
  String? fromLocation;
  @HiveField(6)
  String? toLocation;

  UserLocationHiveModel({
    this.rId,
    this.rName,
    this.srId,
    this.srName,
    this.pcId,
    this.fromLocation,
    this.toLocation,
  });

  factory UserLocationHiveModel.fromJson(Map<String, dynamic> json) => UserLocationHiveModel(
    rId: json['r_id'] as String?,
    rName: json['r_name'] as String?,
    srId: json['sr_id'] as String?,
    srName: json['sr_name'] as String?,
    pcId: json['pc_id'] as String?,
    fromLocation: json['from_location'] as String?,
    toLocation: json['to_location'] as String?,
  );

  Map<String, dynamic> toJson() => {
    'r_id': rId,
    'r_name': rName,
    'sr_id': srId,
    'sr_name': srName,
    'pc_id': pcId,
    'from_location': fromLocation,
    'to_location': toLocation,
  };
}
