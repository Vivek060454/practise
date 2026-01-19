class ScheduleMeetingTable {
  List<ScheduleMeeting>? scheduleMeetingDetails;

  ScheduleMeetingTable({this.scheduleMeetingDetails});

  ScheduleMeetingTable.fromJson(Map<String, dynamic> json) {
    if (json['schedule_meeting'] != null) {
      scheduleMeetingDetails = [];
      json['schedule_meeting'].forEach((v) {
        scheduleMeetingDetails!.add(ScheduleMeeting.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    if (scheduleMeetingDetails != null) {
      data['schedule_meeting'] =
          scheduleMeetingDetails!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ScheduleMeeting {
  String? smId;
  String? lsId;
  String? smBy;
  String? lId;
  String? smTo;
  String? smTime;
  String? smDate;
  String? smStatus;

  ScheduleMeeting({
    this.smId,
    this.lsId,
    this.smBy,
    this.lId,
    this.smTo,
    this.smTime,
    this.smDate,
    this.smStatus,
  });

  ScheduleMeeting.fromJson(Map<String, dynamic> json) {
    smId = json['sm_id'];
    lsId = json['ls_id'];
    smBy = json['sm_by'];
    lId = json['l_id'];
    smTo = json['sm_to'];
    smTime = json['sm_time'];
    smDate = json['sm_date'];
    smStatus = json['sm_status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['sm_id'] = smId;
    data['ls_id'] = lsId;
    data['sm_by'] = smBy;
    data['l_id'] = lId;
    data['sm_to'] = smTo;
    data['sm_time'] = smTime;
    data['sm_date'] = smDate;
    data['sm_status'] = smStatus;
    return data;
  }
}
