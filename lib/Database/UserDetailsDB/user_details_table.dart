class UserDetailsTable {
  List<AllUsers>? allUsers; // Made nullable

  UserDetailsTable({this.allUsers});

  UserDetailsTable.fromJson(Map<String, dynamic> json) {
    if (json['all_users'] != null) {
      allUsers = [];
      json['all_users'].forEach((v) {
        allUsers!.add(AllUsers.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    if (allUsers != null) {
      data['all_users'] = allUsers!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class AllUsers {
  String? uId;
  String? uName;
  String? uEmail;
  String? uType;
  String? uMobileNo;

  AllUsers({this.uId, this.uName, this.uEmail, this.uType, this.uMobileNo});

  AllUsers.fromJson(Map<String, dynamic> json) {
    uId = json['u_id'];
    uName = json['u_name'];
    uEmail = json['u_email'];
    uType = json['u_type'];
    uMobileNo = json['u_mobile_no'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['u_id'] = uId;
    data['u_name'] = uName;
    data['u_email'] = uEmail;
    data['u_type'] = uType;
    data['u_mobile_no'] = uMobileNo;
    return data;
  }
}
