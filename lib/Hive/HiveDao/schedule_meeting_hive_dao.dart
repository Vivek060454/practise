import 'package:wellness1/Hive/HiveBoxes/boxes.dart';

import '../hiveModel/schedule_meeting_hive_model.dart';

class ScheduleMeetingHiveDao{
  final scheduleMeetingBox = Boxes.getScheduleMeeting();
  List<ScheduleMeetingHiveModel> getDataPending(String smId, String userId) {
    List<ScheduleMeetingHiveModel> list = [];
    for (var model in scheduleMeetingBox.values) {
      if(model.lsId == smId && model.smStatus == "0"
          && model.smTo == userId){
        list.add(model);
      }
    }
    return list;

  }

  List<ScheduleMeetingHiveModel> getDataUpcoming(String smId, String userId) {
    List<ScheduleMeetingHiveModel> list = [];
    for (var model in scheduleMeetingBox.values) {
      if(model.lsId == smId && model.smStatus == "1"
          && model.smTo == userId){
        list.add(model);
      }
    }
    return list;
  }
}