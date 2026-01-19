import 'package:moor_flutter/moor_flutter.dart';
import 'package:wellness1/Database/AppDatabase/app_database.dart';
import 'package:wellness1/Database/VerifierResponseDB/verifier_response.dart';
part "verifier_response_dao.g.dart";

@UseDao(tables: [VerifierResponseModels])
class VerifierResponseDao extends DatabaseAccessor<AppDatabase> with _$VerifierResponseDaoMixin {
  final AppDatabase db;
  VerifierResponseDao(this.db) : super(db);

  Future<List<VerifierResponseModel>> getAllVerifierResponse() => select(verifierResponseModels).get();
  Stream<List<VerifierResponseModel>> watchAllVerifierResponse() => select(verifierResponseModels).watch();
  Future insertVerifierResponse(VerifierResponseModel verifierResponseModel) => into(verifierResponseModels).insert(verifierResponseModel, mode: InsertMode.insertOrReplace);
  Future updateVerifierResponse(VerifierResponseModel verifierResponseModel) => update(verifierResponseModels).replace(verifierResponseModel);
  Future deleteVerifierResponse(VerifierResponseModel verifierResponseModel) => delete(verifierResponseModels).delete(verifierResponseModel);

  Future deleteAll(){
    return (delete(verifierResponseModels).go());
  }

  Future<List<VerifierResponseModel>> getVerifierResponse(String id){
    return (select(verifierResponseModels)
      ..where((t) => t.lId.equals(id))
    ).get();
  }


}