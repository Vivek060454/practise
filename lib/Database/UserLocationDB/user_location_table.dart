class UserLocationTable {
  List<LocationData>? locationData; // Made nullable

  UserLocationTable({this.locationData});

  UserLocationTable.fromJson(Map<String, dynamic> json) {
    if (json['location_data'] != null) {
      locationData = [];
      json['location_data'].forEach((v) {
        locationData!.add(LocationData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    if (locationData != null) {
      data['location_data'] = locationData!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class LocationData {
  String? rId;
  String? rName;
  String? srId;
  String? srName;
  String? pcId;
  String? fromLocation;
  String? toLocation;

  LocationData({
    this.rId,
    this.rName,
    this.srId,
    this.srName,
    this.pcId,
    this.fromLocation,
    this.toLocation,
  });

  LocationData.fromJson(Map<String, dynamic> json) {
    rId = json['r_id'];
    rName = json['r_name'];
    srId = json['sr_id'];
    srName = json['sr_name'];
    pcId = json['pc_id'];
    fromLocation = json['from_location'];
    toLocation = json['to_location'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['r_id'] = rId;
    data['r_name'] = rName;
    data['sr_id'] = srId;
    data['sr_name'] = srName;
    data['pc_id'] = pcId;
    data['from_location'] = fromLocation;
    data['to_location'] = toLocation;
    return data;
  }
}
