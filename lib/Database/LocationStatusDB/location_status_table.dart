class LocationStatusTable {
  List<LocationMaster>? locationMaster;

  LocationStatusTable({this.locationMaster});

  factory LocationStatusTable.fromJson(Map<String, dynamic> json) {
    return LocationStatusTable(
      locationMaster: json['location_master'] != null
          ? (json['location_master'] as List)
          .map((v) => LocationMaster.fromJson(v))
          .toList()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'location_master': locationMaster?.map((v) => v.toJson()).toList(),
    };
  }
}

class LocationMaster {
  String? lId;
  String? lCode;
  String? lName;
  String? lLocBroker;
  String? lCreatedBy;
  String? lCreatedTime;
  String? lStage;
  String? lsId;
  String? lAnalyser;
  String? lVerifier;
  String? lApprover;
  String? lClose;
  String? lCloseBy;
  String? lCloseTime;
  String? rId;
  String? srId;
  String? lStage2LsId;
  String? lStage2Invitees;
  String? lStage2MeetingTime;
  String? lStage6LsId;
  String? lStage6Invitees;
  String? lStage6MeetingTime;
  String? lReschedule;
  String? lRescheduleTime;
  String? lModifiedBy;
  String? lModifiedTime;
  String? lHotColdMaybe;
  String? lHotReason;
  String? lHotScore;
  String? lColdReason;
  String? lColdScore;
  String? lMaybeReason;
  String? lMaybeScore;
  String? documentPresent;
  String? active;
  String? inactivatedBy;
  String? inactivatedTime;
  String? lStage13LsId;
  String? lStage13Invitees;
  String? lStage13MeetingTime;
  String? lNameChangeFlag;
  String? remark;
  String? remarkAV;

  LocationMaster({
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

  factory LocationMaster.fromJson(Map<String, dynamic> json) {
    return LocationMaster(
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
  }

  Map<String, dynamic> toJson() {
    return {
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
      'l_hot_reason': lHotReason,
      'l_hot_score': lHotScore,
      'l_cold_reason': lColdReason,
      'l_cold_score': lColdScore,
      'l_maybe_reason': lMaybeReason,
      'l_maybe_score': lMaybeScore,
      'document_present': documentPresent,
      'active': active,
      'inactivated_by': inactivatedBy,
      'inactivated_time': inactivatedTime,
      'l_stage13_ls_id': lStage13LsId,
      'l_stage13_invitees': lStage13Invitees,
      'l_stage13_meeting_time': lStage13MeetingTime,
      'l_name_change_flag': lNameChangeFlag,
      'remark': remark,
      'remarkAV': remarkAV,
    };
  }
}
