import 'package:wellness1/Hive/HiveBoxes/boxes.dart';
import 'package:wellness1/Hive/hiveModel/location_details_hive_model.dart';
import 'package:wellness1/Hive/hiveModel/location_status_hive_model.dart';

class LocationDetailsHiveDao{
  final locationDetailsBox = Boxes.getLocationDetails();

  List<LocationDetailsHiveModel> getAllLocationDetails() {
    List<LocationDetailsHiveModel> list = [];
    locationDetailsBox.values.forEach((LocationDetailsHiveModel model) {
      list.add(model);
    });
    return list;
  }

  List<LocationDetailsHiveModel> getSelectedLocationDetail(String id) {
    List<LocationDetailsHiveModel> list = [];
    locationDetailsBox.values.forEach((LocationDetailsHiveModel model) {
      if (model.lId ==id ) {
        list.add(model);

      }
    });
    return list;
  }
}