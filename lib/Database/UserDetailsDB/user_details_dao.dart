import 'package:moor_flutter/moor_flutter.dart';
import 'package:wellness1/Database/AppDatabase/app_database.dart';
import 'package:wellness1/Database/UserDetailsDB/user_details.dart';
part "user_details_dao.g.dart";

@UseDao(tables: [UserDetailsModels])
class UserDetailsDao extends DatabaseAccessor<AppDatabase> with _$UserDetailsDaoMixin {
  final AppDatabase db;
  UserDetailsDao(this.db) : super(db);

  Future<List<UserDetailsModel>> getAllUserDetails() => select(userDetailsModels).get();
  Stream<List<UserDetailsModel>> watchAllUserDetails() => select(userDetailsModels).watch();
  Future insertUserDetails(UserDetailsModel userDetailsModel) => into(userDetailsModels).insert(userDetailsModel, mode: InsertMode.insertOrReplace);
  Future updateUserDetails(UserDetailsModel userDetailsModel) => update(userDetailsModels).replace(userDetailsModel);
  Future deleteUserDetails(UserDetailsModel userDetailsModel) => delete(userDetailsModels).delete(userDetailsModel);

  Future deleteAll(){
    return (delete(userDetailsModels).go());
  }

  Future<List<UserDetailsModel>> getUserDetailsById(String id){
    return (select(userDetailsModels)
        ..where((t) => t.uId.equals(id))
    ).get();
  }

  Future<List<UserDetailsModel>> getAllSelectedUserDetails(){
    return (select(userDetailsModels)
      ..where((t) => t.uType.equals("4") | t.uType.equals("5"))
    ).get();
  }


}