import 'package:hive/hive.dart';

part 'LocationStatusHiveModel.g.dart';

@HiveType(typeId: 2)
class LocationStatusHiveModel extends HiveObject {
  @HiveField(0)
  String? lId;
  @HiveField(1)
  String? lCode;
  @HiveField(2)
  String? lName;
  @HiveField(3)
  String? lLocBroker;
  @HiveField(4)
  String? lCreatedBy;
  @HiveField(5)
  String? lCreatedTime;
  @HiveField(6)
  String? lStage;
  @HiveField(7)
  String? lsId;
  @HiveField(8)
  String? lAnalyser;
  @HiveField(9)
  String? lVerifier;
  @HiveField(10)
  String? lApprover;
  @HiveField(11)
  String? lClose;
  @HiveField(12)
  String? lCloseBy;
  @HiveField(13)
  String? lCloseTime;
  @HiveField(14)
  String? rId;
  @HiveField(15)
  String? srId;
  @HiveField(16)
  String? lStage2LsId;
  @HiveField(17)
  String? lStage2Invitees;
  @HiveField(18)
  String? lStage2MeetingTime;
  @HiveField(19)
  String? lStage6LsId;
  @HiveField(20)
  String? lStage6Invitees;
  @HiveField(21)
  String? lStage6MeetingTime;
  @HiveField(22)
  String? lReschedule;
  @HiveField(23)
  String? lRescheduleTime;
  @HiveField(24)
  String? lModifiedBy;
  @HiveField(25)
  String? lModifiedTime;
  @HiveField(26)
  String? lHotColdMaybe;
  @HiveField(27)
  String? lHotReason;
  @HiveField(28)
  String? lHotScore;
  @HiveField(29)
  String? lColdReason;
  @HiveField(30)
  String? lColdScore;
  @HiveField(31)
  String? lMaybeReason;
  @HiveField(32)
  String? lMaybeScore;
  @HiveField(33)
  String? documentPresent;
  @HiveField(34)
  String? active;
  @HiveField(35)
  String? inactivatedBy;
  @HiveField(36)
  String? inactivatedTime;
  @HiveField(37)
  String? lStage13LsId;
  @HiveField(38)
  String? lStage13Invitees;
  @HiveField(39)
  String? lStage13MeetingTime;
  @HiveField(40)
  String? lNameChangeFlag;
  @HiveField(41)
  String? remark;
  @HiveField(42)
  String? remarkAV;

  LocationStatusHiveModel({
    this.lId,
    this.lCode,
    this.lName,
    this.lLocBroker,
    this.lCreatedBy,
    this.lCreatedTime,
    this.lStage,
    this.lsId,
    this.lAnalyser,
    this.lVerifier,
    this.lApprover,
    this.lClose,
    this.lCloseBy,
    this.lCloseTime,
    this.rId,
    this.srId,
    this.lStage2LsId,
    this.lStage2Invitees,
    this.lStage2MeetingTime,
    this.lStage6LsId,
    this.lStage6Invitees,
    this.lStage6MeetingTime,
    this.lReschedule,
    this.lRescheduleTime,
    this.lModifiedBy,
    this.lModifiedTime,
    this.lHotColdMaybe,
    this.lHotReason,
    this.lHotScore,
    this.lColdReason,
    this.lColdScore,
    this.lMaybeReason,
    this.lMaybeScore,
    this.documentPresent,
    this.active,
    this.inactivatedBy,
    this.inactivatedTime,
    this.lStage13LsId,
    this.lStage13Invitees,
    this.lStage13MeetingTime,
    this.lNameChangeFlag,
    this.remark,
    this.remarkAV,
  });

  factory LocationStatusHiveModel.fromJson(Map<String, dynamic> json) =>
      LocationStatusHiveModel(
        lId: json['l_id'] as String?,
        lCode: json['l_code'] as String?,
        lName: json['l_name'] as String?,
        lLocBroker: json['l_loc_broker'] as String?,
        lCreatedBy: json['l_created_by'] as String?,
        lCreatedTime: json['l_created_time'] as String?,
        lStage: json['l_stage'] as String?,
        lsId: json['ls_id'] as String?,
        lAnalyser: json['l_analyser'] as String?,
        lVerifier: json['l_verifier'] as String?,
        lApprover: json['l_approver'] as String?,
        lClose: json['l_close'] as String?,
        lCloseBy: json['l_close_by'] as String?,
        lCloseTime: json['l_close_time'] as String?,
        rId: json['r_id'] as String?,
        srId: json['sr_id'] as String?,
        lStage2LsId: json['l_stage2_ls_id'] as String?,
        lStage2Invitees: json['l_stage2_invitees'] as String?,
        lStage2MeetingTime: json['l_stage2_meeting_time'] as String?,
        lStage6LsId: json['l_stage6_ls_id'] as String?,
        lStage6Invitees: json['l_stage6_invitees'] as String?,
        lStage6MeetingTime: json['l_stage6_meeting_time'] as String?,
        lReschedule: json['l_reschedule'] as String?,
        lRescheduleTime: json['l_reschedule_time'] as String?,
        lModifiedBy: json['l_modified_by'] as String?,
        lModifiedTime: json['l_modified_time'] as String?,
        lHotColdMaybe: json['l_hot_cold_maybe'] as String?,
        lHotReason: json['l_hot_reason'] as String?,
        lHotScore: json['l_hot_score'] as String?,
        lColdReason: json['l_cold_reason'] as String?,
        lColdScore: json['l_cold_score'] as String?,
        lMaybeReason: json['l_maybe_reason'] as String?,
        lMaybeScore: json['l_maybe_score'] as String?,
        documentPresent: json['document_present'] as String?,
        active: json['active'] as String?,
        inactivatedBy: json['inactivated_by'] as String?,
        inactivatedTime: json['inactivated_time'] as String?,
        lStage13LsId: json['l_stage13_ls_id'] as String?,
        lStage13Invitees: json['l_stage13_invitees'] as String?,
        lStage13MeetingTime: json['l_stage13_meeting_time'] as String?,
        lNameChangeFlag: json['l_name_change_flag'] as String?,
        remark: json['remark'] as String?,
        remarkAV: json['remarkAV'] as String?,
      );

  Map<String, dynamic> toJson() => {
    'l_id': lId,
    'l_code': lCode,
    'l_name': lName,
    'l_loc_broker': lLocBroker,
    'l_created_by': lCreatedBy,
    'l_created_time': lCreatedTime,
    'l_stage': lStage,
    'ls_id': lsId,
    'l_analyser': lAnalyser,
    'l_verifier': lVerifier,
    'l_approver': lApprover,
    'l_close': lClose,
    'l_close_by': lCloseBy,
    'l_close_time': lCloseTime,
    'r_id': rId,
    'sr_id': srId,
    'l_stage2_ls_id': lStage2LsId,
    'l_stage2_invitees': lStage2Invitees,
    'l_stage2_meeting_time': lStage2MeetingTime,
    'l_stage6_ls_id': lStage6LsId,
    'l_stage6_invitees': lStage6Invitees,
    'l_stage6_meeting_time': lStage6MeetingTime,
    'l_reschedule': lReschedule,
    'l_reschedule_time': lRescheduleTime,
    'l_modified_by': lModifiedBy,
    'l_modified_time': lModifiedTime,
    'l_hot_cold_maybe': lHotColdMaybe,
    'remark': remark,
    'remarkAV': remarkAV,
  };
}
