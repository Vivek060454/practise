class Form2Model {
  String? location_id;
  String? s_analysis_json;
  String? w_analysis_json;
  String? o_analysis_json;
  String? t_analysis_json;
  String? r_analysis_json;
  String? location_detail_id;
  String? user_id;
  String? created_at;

  // Getters and Setters
  String? get getLocationId => location_id;
  set setLocationId(String? value) => location_id = value;

  String? get getSAnalysisJson => s_analysis_json;
  set setS_analysis_json(String? value) => s_analysis_json = value;

  String? get getW_analysis_json => w_analysis_json;
  set setW_analysis_json(String? value) => w_analysis_json = value;

  String? get getO_analysis_json => o_analysis_json;
  set setO_analysis_json(String? value) => o_analysis_json = value;

  String? get getT_analysis_json => t_analysis_json;
  set setT_analysis_json(String? value) => t_analysis_json = value;

  String? get getR_analysis_json => r_analysis_json;
  set setR_analysis_json(String? value) => r_analysis_json = value;

  String? get getLocation_detail_id => location_detail_id;
  set setLocation_detail_id(String? value) => location_detail_id = value;

  String? get getUser_id => user_id;
  set setUser_id(String? value) => user_id = value;

  String? get getCreated_at => created_at;
  set setCreated_at(String? value) => created_at = value;

  Map<String, dynamic> toJson() => {
    'location_id': location_id,
    's_analysis_json': s_analysis_json,
    'w_analysis_json': w_analysis_json,
    'o_analysis_json': o_analysis_json,
    't_analysis_json': t_analysis_json,
    'r_analysis_json': r_analysis_json,
    'location_detail_id': location_detail_id,
    'user_id': user_id,
    'created_at': created_at,
  };
}
