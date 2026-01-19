import 'package:hive/hive.dart';

part 'UserDetailsHiveModel.g.dart';

@HiveType(typeId: 1)
class UserDetailsHiveModel extends HiveObject {
  @HiveField(0)
  String? uId;
  @HiveField(1)
  String? uName;
  @HiveField(2)
  String? uEmail;
  @HiveField(3)
  String? uType;
  @HiveField(4)
  String? uMobileNo;

  UserDetailsHiveModel({
    this.uId,
    this.uName,
    this.uEmail,
    this.uType,
    this.uMobileNo,
  });

  factory UserDetailsHiveModel.fromJson(Map<String, dynamic> json) => UserDetailsHiveModel(
    uId: json["u_id"] as String?,
    uName: json["u_name"] as String?,
    uEmail: json["u_email"] as String?,
    uType: json["u_type"] as String?,
    uMobileNo: json["u_mobile_no"] as String?,
  );

  Map<String, dynamic> toJson() => {
    "u_id": uId,
    "u_name": uName,
    "u_email": uEmail,
    "u_type": uType,
    "u_mobile_no": uMobileNo,
  };
}
