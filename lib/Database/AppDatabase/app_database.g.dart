 // GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// **************************************************************************
// MoorGenerator
// **************************************************************************

// ignore_for_file: type=lint
class UserLocationModel extends DataClass
    implements Insertable<UserLocationModel> {
  final int id;
  final String regionId;
  final String regionName;
  final String subRegionId;
  final String subRregionName;
  final String pinCode;
  final String fromLocation;
  final String toLocation;
  UserLocationModel(
      {required this.id,
      required this.regionId,
      required this.regionName,
      required this.subRegionId,
      required this.subRregionName,
      required this.pinCode,
      required this.fromLocation,
      required this.toLocation});
  factory UserLocationModel.fromData(
      Map<String, dynamic> data, GeneratedDatabase db,
      {String? prefix}) {
    final effectivePrefix = prefix ?? '';
    return UserLocationModel(
      id: const IntType()
          .mapFromDatabaseResponse(data['${effectivePrefix}id'])!,
      regionId: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}region_id'])!,
      regionName: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}region_name'])!,
      subRegionId: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}sub_region_id'])!,
      subRregionName: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}sub_rregion_name'])!,
      pinCode: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}pin_code'])!,
      fromLocation: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}from_location'])!,
      toLocation: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}to_location'])!,
    );
  }
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['region_id'] = Variable<String>(regionId);
    map['region_name'] = Variable<String>(regionName);
    map['sub_region_id'] = Variable<String>(subRegionId);
    map['sub_rregion_name'] = Variable<String>(subRregionName);
    map['pin_code'] = Variable<String>(pinCode);
    map['from_location'] = Variable<String>(fromLocation);
    map['to_location'] = Variable<String>(toLocation);
    return map;
  }

  UserLocationModelsCompanion toCompanion(bool nullToAbsent) {
    return UserLocationModelsCompanion(
      id: Value(id),
      regionId: Value(regionId),
      regionName: Value(regionName),
      subRegionId: Value(subRegionId),
      subRregionName: Value(subRregionName),
      pinCode: Value(pinCode),
      fromLocation: Value(fromLocation),
      toLocation: Value(toLocation),
    );
  }

  factory UserLocationModel.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= moorRuntimeOptions.defaultSerializer;
    return UserLocationModel(
      id: serializer.fromJson<int>(json['id']),
      regionId: serializer.fromJson<String>(json['regionId']),
      regionName: serializer.fromJson<String>(json['regionName']),
      subRegionId: serializer.fromJson<String>(json['subRegionId']),
      subRregionName: serializer.fromJson<String>(json['subRregionName']),
      pinCode: serializer.fromJson<String>(json['pinCode']),
      fromLocation: serializer.fromJson<String>(json['fromLocation']),
      toLocation: serializer.fromJson<String>(json['toLocation']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= moorRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'regionId': serializer.toJson<String>(regionId),
      'regionName': serializer.toJson<String>(regionName),
      'subRegionId': serializer.toJson<String>(subRegionId),
      'subRregionName': serializer.toJson<String>(subRregionName),
      'pinCode': serializer.toJson<String>(pinCode),
      'fromLocation': serializer.toJson<String>(fromLocation),
      'toLocation': serializer.toJson<String>(toLocation),
    };
  }

  UserLocationModel copyWith(
          {int? id,
          String? regionId,
          String? regionName,
          String? subRegionId,
          String? subRregionName,
          String? pinCode,
          String? fromLocation,
          String? toLocation}) =>
      UserLocationModel(
        id: id ?? this.id,
        regionId: regionId ?? this.regionId,
        regionName: regionName ?? this.regionName,
        subRegionId: subRegionId ?? this.subRegionId,
        subRregionName: subRregionName ?? this.subRregionName,
        pinCode: pinCode ?? this.pinCode,
        fromLocation: fromLocation ?? this.fromLocation,
        toLocation: toLocation ?? this.toLocation,
      );
  @override
  String toString() {
    return (StringBuffer('UserLocationModel(')
          ..write('id: $id, ')
          ..write('regionId: $regionId, ')
          ..write('regionName: $regionName, ')
          ..write('subRegionId: $subRegionId, ')
          ..write('subRregionName: $subRregionName, ')
          ..write('pinCode: $pinCode, ')
          ..write('fromLocation: $fromLocation, ')
          ..write('toLocation: $toLocation')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, regionId, regionName, subRegionId,
      subRregionName, pinCode, fromLocation, toLocation);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserLocationModel &&
          other.id == this.id &&
          other.regionId == this.regionId &&
          other.regionName == this.regionName &&
          other.subRegionId == this.subRegionId &&
          other.subRregionName == this.subRregionName &&
          other.pinCode == this.pinCode &&
          other.fromLocation == this.fromLocation &&
          other.toLocation == this.toLocation);
}

class UserLocationModelsCompanion extends UpdateCompanion<UserLocationModel> {
  final Value<int> id;
  final Value<String> regionId;
  final Value<String> regionName;
  final Value<String> subRegionId;
  final Value<String> subRregionName;
  final Value<String> pinCode;
  final Value<String> fromLocation;
  final Value<String> toLocation;
  const UserLocationModelsCompanion({
    this.id = const Value.absent(),
    this.regionId = const Value.absent(),
    this.regionName = const Value.absent(),
    this.subRegionId = const Value.absent(),
    this.subRregionName = const Value.absent(),
    this.pinCode = const Value.absent(),
    this.fromLocation = const Value.absent(),
    this.toLocation = const Value.absent(),
  });
  UserLocationModelsCompanion.insert({
    this.id = const Value.absent(),
    required String regionId,
    required String regionName,
    required String subRegionId,
    required String subRregionName,
    required String pinCode,
    required String fromLocation,
    required String toLocation,
  })  : regionId = Value(regionId),
        regionName = Value(regionName),
        subRegionId = Value(subRegionId),
        subRregionName = Value(subRregionName),
        pinCode = Value(pinCode),
        fromLocation = Value(fromLocation),
        toLocation = Value(toLocation);
  static Insertable<UserLocationModel> custom({
    Expression<int>? id,
    Expression<String>? regionId,
    Expression<String>? regionName,
    Expression<String>? subRegionId,
    Expression<String>? subRregionName,
    Expression<String>? pinCode,
    Expression<String>? fromLocation,
    Expression<String>? toLocation,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (regionId != null) 'region_id': regionId,
      if (regionName != null) 'region_name': regionName,
      if (subRegionId != null) 'sub_region_id': subRegionId,
      if (subRregionName != null) 'sub_rregion_name': subRregionName,
      if (pinCode != null) 'pin_code': pinCode,
      if (fromLocation != null) 'from_location': fromLocation,
      if (toLocation != null) 'to_location': toLocation,
    });
  }

  UserLocationModelsCompanion copyWith(
      {Value<int>? id,
      Value<String>? regionId,
      Value<String>? regionName,
      Value<String>? subRegionId,
      Value<String>? subRregionName,
      Value<String>? pinCode,
      Value<String>? fromLocation,
      Value<String>? toLocation}) {
    return UserLocationModelsCompanion(
      id: id ?? this.id,
      regionId: regionId ?? this.regionId,
      regionName: regionName ?? this.regionName,
      subRegionId: subRegionId ?? this.subRegionId,
      subRregionName: subRregionName ?? this.subRregionName,
      pinCode: pinCode ?? this.pinCode,
      fromLocation: fromLocation ?? this.fromLocation,
      toLocation: toLocation ?? this.toLocation,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (regionId.present) {
      map['region_id'] = Variable<String>(regionId.value);
    }
    if (regionName.present) {
      map['region_name'] = Variable<String>(regionName.value);
    }
    if (subRegionId.present) {
      map['sub_region_id'] = Variable<String>(subRegionId.value);
    }
    if (subRregionName.present) {
      map['sub_rregion_name'] = Variable<String>(subRregionName.value);
    }
    if (pinCode.present) {
      map['pin_code'] = Variable<String>(pinCode.value);
    }
    if (fromLocation.present) {
      map['from_location'] = Variable<String>(fromLocation.value);
    }
    if (toLocation.present) {
      map['to_location'] = Variable<String>(toLocation.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserLocationModelsCompanion(')
          ..write('id: $id, ')
          ..write('regionId: $regionId, ')
          ..write('regionName: $regionName, ')
          ..write('subRegionId: $subRegionId, ')
          ..write('subRregionName: $subRregionName, ')
          ..write('pinCode: $pinCode, ')
          ..write('fromLocation: $fromLocation, ')
          ..write('toLocation: $toLocation')
          ..write(')'))
        .toString();
  }
}

class $UserLocationModelsTable extends UserLocationModels
    with TableInfo<$UserLocationModelsTable, UserLocationModel> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserLocationModelsTable(this.attachedDatabase, [this._alias]);
  final VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int?> id = GeneratedColumn<int?>(
      'id', aliasedName, false,
      type: const IntType(),
      requiredDuringInsert: false,
      defaultConstraints: 'PRIMARY KEY AUTOINCREMENT');
  final VerificationMeta _regionIdMeta = const VerificationMeta('regionId');
  @override
  late final GeneratedColumn<String?> regionId = GeneratedColumn<String?>(
      'region_id', aliasedName, false,
      type: const StringType(), requiredDuringInsert: true);
  final VerificationMeta _regionNameMeta = const VerificationMeta('regionName');
  @override
  late final GeneratedColumn<String?> regionName = GeneratedColumn<String?>(
      'region_name', aliasedName, false,
      type: const StringType(), requiredDuringInsert: true);
  final VerificationMeta _subRegionIdMeta =
      const VerificationMeta('subRegionId');
  @override
  late final GeneratedColumn<String?> subRegionId = GeneratedColumn<String?>(
      'sub_region_id', aliasedName, false,
      type: const StringType(), requiredDuringInsert: true);
  final VerificationMeta _subRregionNameMeta =
      const VerificationMeta('subRregionName');
  @override
  late final GeneratedColumn<String?> subRegionName = GeneratedColumn<String?>(
      'sub_rregion_name', aliasedName, false,
      type: const StringType(), requiredDuringInsert: true);
  final VerificationMeta _pinCodeMeta = const VerificationMeta('pinCode');
  @override
  late final GeneratedColumn<String?> pinCode = GeneratedColumn<String?>(
      'pin_code', aliasedName, false,
      type: const StringType(), requiredDuringInsert: true);
  final VerificationMeta _fromLocationMeta =
      const VerificationMeta('fromLocation');
  @override
  late final GeneratedColumn<String?> fromLocation = GeneratedColumn<String?>(
      'from_location', aliasedName, false,
      type: const StringType(), requiredDuringInsert: true);
  final VerificationMeta _toLocationMeta = const VerificationMeta('toLocation');
  @override
  late final GeneratedColumn<String?> toLocation = GeneratedColumn<String?>(
      'to_location', aliasedName, false,
      type: const StringType(), requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        regionId,
        regionName,
        subRegionId,
        subRegionName,
        pinCode,
        fromLocation,
        toLocation
      ];
  @override
  String get aliasedName => _alias ?? 'user_location_models';
  @override
  String get actualTableName => 'user_location_models';
  @override
  VerificationContext validateIntegrity(Insertable<UserLocationModel> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('region_id')) {
      context.handle(_regionIdMeta,
          regionId.isAcceptableOrUnknown(data['region_id']!, _regionIdMeta));
    } else if (isInserting) {
      context.missing(_regionIdMeta);
    }
    if (data.containsKey('region_name')) {
      context.handle(
          _regionNameMeta,
          regionName.isAcceptableOrUnknown(
              data['region_name']!, _regionNameMeta));
    } else if (isInserting) {
      context.missing(_regionNameMeta);
    }
    if (data.containsKey('sub_region_id')) {
      context.handle(
          _subRegionIdMeta,
          subRegionId.isAcceptableOrUnknown(
              data['sub_region_id']!, _subRegionIdMeta));
    } else if (isInserting) {
      context.missing(_subRegionIdMeta);
    }
    if (data.containsKey('sub_rregion_name')) {
      context.handle(
          _subRregionNameMeta,
          subRegionName.isAcceptableOrUnknown(
              data['sub_rregion_name']!, _subRregionNameMeta));
    } else if (isInserting) {
      context.missing(_subRregionNameMeta);
    }
    if (data.containsKey('pin_code')) {
      context.handle(_pinCodeMeta,
          pinCode.isAcceptableOrUnknown(data['pin_code']!, _pinCodeMeta));
    } else if (isInserting) {
      context.missing(_pinCodeMeta);
    }
    if (data.containsKey('from_location')) {
      context.handle(
          _fromLocationMeta,
          fromLocation.isAcceptableOrUnknown(
              data['from_location']!, _fromLocationMeta));
    } else if (isInserting) {
      context.missing(_fromLocationMeta);
    }
    if (data.containsKey('to_location')) {
      context.handle(
          _toLocationMeta,
          toLocation.isAcceptableOrUnknown(
              data['to_location']!, _toLocationMeta));
    } else if (isInserting) {
      context.missing(_toLocationMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserLocationModel map(Map<String, dynamic> data, {String? tablePrefix}) {
    return UserLocationModel.fromData(data, attachedDatabase,
        prefix: tablePrefix != null ? '$tablePrefix.' : null);
  }

  @override
  $UserLocationModelsTable createAlias(String alias) {
    return $UserLocationModelsTable(attachedDatabase, alias);
  }
}

class LocationStatusModel extends DataClass
    implements Insertable<LocationStatusModel> {
  final String? lId;
  final String? lCode;
  final String? lName;
  final String? lLocBroker;
  final String? lCreatedBy;
  final String? lCreatedTime;
  final String? lStage;
  final String? lsId;
  final String? lAnalyser;
  final String? lVerifier;
  final String? lApprover;
  final String? lClose;
  final String? lCloseBy;
  final String? lCloseTime;
  final String? rId;
  final String? srId;
  final String? lStage2LsId;
  final String? lStage2Invitees;
  final String? lStage2MeetingTime;
  final String? lStage6LsId;
  final String? lStage6Invitees;
  final String? lStage6MeetingTime;
  final String? lReschedule;
  final String? lRescheduleTime;
  final String? lModifiedBy;
  final String? lModifiedTime;
  final String? lHotColdMaybe;
  final String? lHotReason;
  final String? lHotScore;
  final String? lColdReason;
  final String? lColdScore;
  final String? lMaybeReason;
  final String? lMaybeScore;
  final String? documentPresent;
  final String? active;
  final String? inactivatedBy;
  final String? inactivatedTime;
  final String? lStage13LsId;
  final String? lStage13Invitees;
  final String? lStage13MeetingTime;
  final String? lNameChangeFlag;
  final String? remark;
  final String? remarkAV;
  LocationStatusModel(
      {this.lId,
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
      this.remarkAV});
  factory LocationStatusModel.fromData(
      Map<String, dynamic> data, GeneratedDatabase db,
      {String? prefix}) {
    final effectivePrefix = prefix ?? '';
    return LocationStatusModel(
      lId: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}l_id']),
      lCode: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}l_code']),
      lName: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}l_name']),
      lLocBroker: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}l_loc_broker']),
      lCreatedBy: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}l_created_by']),
      lCreatedTime: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}l_created_time']),
      lStage: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}l_stage']),
      lsId: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}ls_id']),
      lAnalyser: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}l_analyser']),
      lVerifier: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}l_verifier']),
      lApprover: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}l_approver']),
      lClose: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}l_close']),
      lCloseBy: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}l_close_by']),
      lCloseTime: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}l_close_time']),
      rId: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}r_id']),
      srId: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}sr_id']),
      lStage2LsId: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}l_stage2_ls_id']),
      lStage2Invitees: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}l_stage2_invitees']),
      lStage2MeetingTime: const StringType().mapFromDatabaseResponse(
          data['${effectivePrefix}l_stage2_meeting_time']),
      lStage6LsId: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}l_stage6_ls_id']),
      lStage6Invitees: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}l_stage6_invitees']),
      lStage6MeetingTime: const StringType().mapFromDatabaseResponse(
          data['${effectivePrefix}l_stage6_meeting_time']),
      lReschedule: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}l_reschedule']),
      lRescheduleTime: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}l_reschedule_time']),
      lModifiedBy: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}l_modified_by']),
      lModifiedTime: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}l_modified_time']),
      lHotColdMaybe: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}l_hot_cold_maybe']),
      lHotReason: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}l_hot_reason']),
      lHotScore: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}l_hot_score']),
      lColdReason: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}l_cold_reason']),
      lColdScore: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}l_cold_score']),
      lMaybeReason: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}l_maybe_reason']),
      lMaybeScore: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}l_maybe_score']),
      documentPresent: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}document_present']),
      active: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}active']),
      inactivatedBy: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}inactivated_by']),
      inactivatedTime: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}inactivated_time']),
      lStage13LsId: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}l_stage13_ls_id']),
      lStage13Invitees: const StringType().mapFromDatabaseResponse(
          data['${effectivePrefix}l_stage13_invitees']),
      lStage13MeetingTime: const StringType().mapFromDatabaseResponse(
          data['${effectivePrefix}l_stage13_meeting_time']),
      lNameChangeFlag: const StringType().mapFromDatabaseResponse(
          data['${effectivePrefix}l_name_change_flag']),
      remark: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}remark']),
      remarkAV: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}remark_a_v']),
    );
  }
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || lId != null) {
      map['l_id'] = Variable<String?>(lId);
    }
    if (!nullToAbsent || lCode != null) {
      map['l_code'] = Variable<String?>(lCode);
    }
    if (!nullToAbsent || lName != null) {
      map['l_name'] = Variable<String?>(lName);
    }
    if (!nullToAbsent || lLocBroker != null) {
      map['l_loc_broker'] = Variable<String?>(lLocBroker);
    }
    if (!nullToAbsent || lCreatedBy != null) {
      map['l_created_by'] = Variable<String?>(lCreatedBy);
    }
    if (!nullToAbsent || lCreatedTime != null) {
      map['l_created_time'] = Variable<String?>(lCreatedTime);
    }
    if (!nullToAbsent || lStage != null) {
      map['l_stage'] = Variable<String?>(lStage);
    }
    if (!nullToAbsent || lsId != null) {
      map['ls_id'] = Variable<String?>(lsId);
    }
    if (!nullToAbsent || lAnalyser != null) {
      map['l_analyser'] = Variable<String?>(lAnalyser);
    }
    if (!nullToAbsent || lVerifier != null) {
      map['l_verifier'] = Variable<String?>(lVerifier);
    }
    if (!nullToAbsent || lApprover != null) {
      map['l_approver'] = Variable<String?>(lApprover);
    }
    if (!nullToAbsent || lClose != null) {
      map['l_close'] = Variable<String?>(lClose);
    }
    if (!nullToAbsent || lCloseBy != null) {
      map['l_close_by'] = Variable<String?>(lCloseBy);
    }
    if (!nullToAbsent || lCloseTime != null) {
      map['l_close_time'] = Variable<String?>(lCloseTime);
    }
    if (!nullToAbsent || rId != null) {
      map['r_id'] = Variable<String?>(rId);
    }
    if (!nullToAbsent || srId != null) {
      map['sr_id'] = Variable<String?>(srId);
    }
    if (!nullToAbsent || lStage2LsId != null) {
      map['l_stage2_ls_id'] = Variable<String?>(lStage2LsId);
    }
    if (!nullToAbsent || lStage2Invitees != null) {
      map['l_stage2_invitees'] = Variable<String?>(lStage2Invitees);
    }
    if (!nullToAbsent || lStage2MeetingTime != null) {
      map['l_stage2_meeting_time'] = Variable<String?>(lStage2MeetingTime);
    }
    if (!nullToAbsent || lStage6LsId != null) {
      map['l_stage6_ls_id'] = Variable<String?>(lStage6LsId);
    }
    if (!nullToAbsent || lStage6Invitees != null) {
      map['l_stage6_invitees'] = Variable<String?>(lStage6Invitees);
    }
    if (!nullToAbsent || lStage6MeetingTime != null) {
      map['l_stage6_meeting_time'] = Variable<String?>(lStage6MeetingTime);
    }
    if (!nullToAbsent || lReschedule != null) {
      map['l_reschedule'] = Variable<String?>(lReschedule);
    }
    if (!nullToAbsent || lRescheduleTime != null) {
      map['l_reschedule_time'] = Variable<String?>(lRescheduleTime);
    }
    if (!nullToAbsent || lModifiedBy != null) {
      map['l_modified_by'] = Variable<String?>(lModifiedBy);
    }
    if (!nullToAbsent || lModifiedTime != null) {
      map['l_modified_time'] = Variable<String?>(lModifiedTime);
    }
    if (!nullToAbsent || lHotColdMaybe != null) {
      map['l_hot_cold_maybe'] = Variable<String?>(lHotColdMaybe);
    }
    if (!nullToAbsent || lHotReason != null) {
      map['l_hot_reason'] = Variable<String?>(lHotReason);
    }
    if (!nullToAbsent || lHotScore != null) {
      map['l_hot_score'] = Variable<String?>(lHotScore);
    }
    if (!nullToAbsent || lColdReason != null) {
      map['l_cold_reason'] = Variable<String?>(lColdReason);
    }
    if (!nullToAbsent || lColdScore != null) {
      map['l_cold_score'] = Variable<String?>(lColdScore);
    }
    if (!nullToAbsent || lMaybeReason != null) {
      map['l_maybe_reason'] = Variable<String?>(lMaybeReason);
    }
    if (!nullToAbsent || lMaybeScore != null) {
      map['l_maybe_score'] = Variable<String?>(lMaybeScore);
    }
    if (!nullToAbsent || documentPresent != null) {
      map['document_present'] = Variable<String?>(documentPresent);
    }
    if (!nullToAbsent || active != null) {
      map['active'] = Variable<String?>(active);
    }
    if (!nullToAbsent || inactivatedBy != null) {
      map['inactivated_by'] = Variable<String?>(inactivatedBy);
    }
    if (!nullToAbsent || inactivatedTime != null) {
      map['inactivated_time'] = Variable<String?>(inactivatedTime);
    }
    if (!nullToAbsent || lStage13LsId != null) {
      map['l_stage13_ls_id'] = Variable<String?>(lStage13LsId);
    }
    if (!nullToAbsent || lStage13Invitees != null) {
      map['l_stage13_invitees'] = Variable<String?>(lStage13Invitees);
    }
    if (!nullToAbsent || lStage13MeetingTime != null) {
      map['l_stage13_meeting_time'] = Variable<String?>(lStage13MeetingTime);
    }
    if (!nullToAbsent || lNameChangeFlag != null) {
      map['l_name_change_flag'] = Variable<String?>(lNameChangeFlag);
    }
    if (!nullToAbsent || remark != null) {
      map['remark'] = Variable<String?>(remark);
    }
    if (!nullToAbsent || remarkAV != null) {
      map['remark_a_v'] = Variable<String?>(remarkAV);
    }
    return map;
  }

  LocationStatusModelsCompanion toCompanion(bool nullToAbsent) {
    return LocationStatusModelsCompanion(
      lId: lId == null && nullToAbsent ? const Value.absent() : Value(lId),
      lCode:
          lCode == null && nullToAbsent ? const Value.absent() : Value(lCode),
      lName:
          lName == null && nullToAbsent ? const Value.absent() : Value(lName),
      lLocBroker: lLocBroker == null && nullToAbsent
          ? const Value.absent()
          : Value(lLocBroker),
      lCreatedBy: lCreatedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(lCreatedBy),
      lCreatedTime: lCreatedTime == null && nullToAbsent
          ? const Value.absent()
          : Value(lCreatedTime),
      lStage:
          lStage == null && nullToAbsent ? const Value.absent() : Value(lStage),
      lsId: lsId == null && nullToAbsent ? const Value.absent() : Value(lsId),
      lAnalyser: lAnalyser == null && nullToAbsent
          ? const Value.absent()
          : Value(lAnalyser),
      lVerifier: lVerifier == null && nullToAbsent
          ? const Value.absent()
          : Value(lVerifier),
      lApprover: lApprover == null && nullToAbsent
          ? const Value.absent()
          : Value(lApprover),
      lClose:
          lClose == null && nullToAbsent ? const Value.absent() : Value(lClose),
      lCloseBy: lCloseBy == null && nullToAbsent
          ? const Value.absent()
          : Value(lCloseBy),
      lCloseTime: lCloseTime == null && nullToAbsent
          ? const Value.absent()
          : Value(lCloseTime),
      rId: rId == null && nullToAbsent ? const Value.absent() : Value(rId),
      srId: srId == null && nullToAbsent ? const Value.absent() : Value(srId),
      lStage2LsId: lStage2LsId == null && nullToAbsent
          ? const Value.absent()
          : Value(lStage2LsId),
      lStage2Invitees: lStage2Invitees == null && nullToAbsent
          ? const Value.absent()
          : Value(lStage2Invitees),
      lStage2MeetingTime: lStage2MeetingTime == null && nullToAbsent
          ? const Value.absent()
          : Value(lStage2MeetingTime),
      lStage6LsId: lStage6LsId == null && nullToAbsent
          ? const Value.absent()
          : Value(lStage6LsId),
      lStage6Invitees: lStage6Invitees == null && nullToAbsent
          ? const Value.absent()
          : Value(lStage6Invitees),
      lStage6MeetingTime: lStage6MeetingTime == null && nullToAbsent
          ? const Value.absent()
          : Value(lStage6MeetingTime),
      lReschedule: lReschedule == null && nullToAbsent
          ? const Value.absent()
          : Value(lReschedule),
      lRescheduleTime: lRescheduleTime == null && nullToAbsent
          ? const Value.absent()
          : Value(lRescheduleTime),
      lModifiedBy: lModifiedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(lModifiedBy),
      lModifiedTime: lModifiedTime == null && nullToAbsent
          ? const Value.absent()
          : Value(lModifiedTime),
      lHotColdMaybe: lHotColdMaybe == null && nullToAbsent
          ? const Value.absent()
          : Value(lHotColdMaybe),
      lHotReason: lHotReason == null && nullToAbsent
          ? const Value.absent()
          : Value(lHotReason),
      lHotScore: lHotScore == null && nullToAbsent
          ? const Value.absent()
          : Value(lHotScore),
      lColdReason: lColdReason == null && nullToAbsent
          ? const Value.absent()
          : Value(lColdReason),
      lColdScore: lColdScore == null && nullToAbsent
          ? const Value.absent()
          : Value(lColdScore),
      lMaybeReason: lMaybeReason == null && nullToAbsent
          ? const Value.absent()
          : Value(lMaybeReason),
      lMaybeScore: lMaybeScore == null && nullToAbsent
          ? const Value.absent()
          : Value(lMaybeScore),
      documentPresent: documentPresent == null && nullToAbsent
          ? const Value.absent()
          : Value(documentPresent),
      active:
          active == null && nullToAbsent ? const Value.absent() : Value(active),
      inactivatedBy: inactivatedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(inactivatedBy),
      inactivatedTime: inactivatedTime == null && nullToAbsent
          ? const Value.absent()
          : Value(inactivatedTime),
      lStage13LsId: lStage13LsId == null && nullToAbsent
          ? const Value.absent()
          : Value(lStage13LsId),
      lStage13Invitees: lStage13Invitees == null && nullToAbsent
          ? const Value.absent()
          : Value(lStage13Invitees),
      lStage13MeetingTime: lStage13MeetingTime == null && nullToAbsent
          ? const Value.absent()
          : Value(lStage13MeetingTime),
      lNameChangeFlag: lNameChangeFlag == null && nullToAbsent
          ? const Value.absent()
          : Value(lNameChangeFlag),
      remark:
          remark == null && nullToAbsent ? const Value.absent() : Value(remark),
      remarkAV: remarkAV == null && nullToAbsent
          ? const Value.absent()
          : Value(remarkAV),
    );
  }

  factory LocationStatusModel.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= moorRuntimeOptions.defaultSerializer;
    return LocationStatusModel(
      lId: serializer.fromJson<String?>(json['lId']),
      lCode: serializer.fromJson<String?>(json['lCode']),
      lName: serializer.fromJson<String?>(json['lName']),
      lLocBroker: serializer.fromJson<String?>(json['lLocBroker']),
      lCreatedBy: serializer.fromJson<String?>(json['lCreatedBy']),
      lCreatedTime: serializer.fromJson<String?>(json['lCreatedTime']),
      lStage: serializer.fromJson<String?>(json['lStage']),
      lsId: serializer.fromJson<String?>(json['lsId']),
      lAnalyser: serializer.fromJson<String?>(json['lAnalyser']),
      lVerifier: serializer.fromJson<String?>(json['lVerifier']),
      lApprover: serializer.fromJson<String?>(json['lApprover']),
      lClose: serializer.fromJson<String?>(json['lClose']),
      lCloseBy: serializer.fromJson<String?>(json['lCloseBy']),
      lCloseTime: serializer.fromJson<String?>(json['lCloseTime']),
      rId: serializer.fromJson<String?>(json['rId']),
      srId: serializer.fromJson<String?>(json['srId']),
      lStage2LsId: serializer.fromJson<String?>(json['lStage2LsId']),
      lStage2Invitees: serializer.fromJson<String?>(json['lStage2Invitees']),
      lStage2MeetingTime:
          serializer.fromJson<String?>(json['lStage2MeetingTime']),
      lStage6LsId: serializer.fromJson<String?>(json['lStage6LsId']),
      lStage6Invitees: serializer.fromJson<String?>(json['lStage6Invitees']),
      lStage6MeetingTime:
          serializer.fromJson<String?>(json['lStage6MeetingTime']),
      lReschedule: serializer.fromJson<String?>(json['lReschedule']),
      lRescheduleTime: serializer.fromJson<String?>(json['lRescheduleTime']),
      lModifiedBy: serializer.fromJson<String?>(json['lModifiedBy']),
      lModifiedTime: serializer.fromJson<String?>(json['lModifiedTime']),
      lHotColdMaybe: serializer.fromJson<String?>(json['lHotColdMaybe']),
      lHotReason: serializer.fromJson<String?>(json['lHotReason']),
      lHotScore: serializer.fromJson<String?>(json['lHotScore']),
      lColdReason: serializer.fromJson<String?>(json['lColdReason']),
      lColdScore: serializer.fromJson<String?>(json['lColdScore']),
      lMaybeReason: serializer.fromJson<String?>(json['lMaybeReason']),
      lMaybeScore: serializer.fromJson<String?>(json['lMaybeScore']),
      documentPresent: serializer.fromJson<String?>(json['documentPresent']),
      active: serializer.fromJson<String?>(json['active']),
      inactivatedBy: serializer.fromJson<String?>(json['inactivatedBy']),
      inactivatedTime: serializer.fromJson<String?>(json['inactivatedTime']),
      lStage13LsId: serializer.fromJson<String?>(json['lStage13LsId']),
      lStage13Invitees: serializer.fromJson<String?>(json['lStage13Invitees']),
      lStage13MeetingTime:
          serializer.fromJson<String?>(json['lStage13MeetingTime']),
      lNameChangeFlag: serializer.fromJson<String?>(json['lNameChangeFlag']),
      remark: serializer.fromJson<String?>(json['remark']),
      remarkAV: serializer.fromJson<String?>(json['remarkAV']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= moorRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'lId': serializer.toJson<String?>(lId),
      'lCode': serializer.toJson<String?>(lCode),
      'lName': serializer.toJson<String?>(lName),
      'lLocBroker': serializer.toJson<String?>(lLocBroker),
      'lCreatedBy': serializer.toJson<String?>(lCreatedBy),
      'lCreatedTime': serializer.toJson<String?>(lCreatedTime),
      'lStage': serializer.toJson<String?>(lStage),
      'lsId': serializer.toJson<String?>(lsId),
      'lAnalyser': serializer.toJson<String?>(lAnalyser),
      'lVerifier': serializer.toJson<String?>(lVerifier),
      'lApprover': serializer.toJson<String?>(lApprover),
      'lClose': serializer.toJson<String?>(lClose),
      'lCloseBy': serializer.toJson<String?>(lCloseBy),
      'lCloseTime': serializer.toJson<String?>(lCloseTime),
      'rId': serializer.toJson<String?>(rId),
      'srId': serializer.toJson<String?>(srId),
      'lStage2LsId': serializer.toJson<String?>(lStage2LsId),
      'lStage2Invitees': serializer.toJson<String?>(lStage2Invitees),
      'lStage2MeetingTime': serializer.toJson<String?>(lStage2MeetingTime),
      'lStage6LsId': serializer.toJson<String?>(lStage6LsId),
      'lStage6Invitees': serializer.toJson<String?>(lStage6Invitees),
      'lStage6MeetingTime': serializer.toJson<String?>(lStage6MeetingTime),
      'lReschedule': serializer.toJson<String?>(lReschedule),
      'lRescheduleTime': serializer.toJson<String?>(lRescheduleTime),
      'lModifiedBy': serializer.toJson<String?>(lModifiedBy),
      'lModifiedTime': serializer.toJson<String?>(lModifiedTime),
      'lHotColdMaybe': serializer.toJson<String?>(lHotColdMaybe),
      'lHotReason': serializer.toJson<String?>(lHotReason),
      'lHotScore': serializer.toJson<String?>(lHotScore),
      'lColdReason': serializer.toJson<String?>(lColdReason),
      'lColdScore': serializer.toJson<String?>(lColdScore),
      'lMaybeReason': serializer.toJson<String?>(lMaybeReason),
      'lMaybeScore': serializer.toJson<String?>(lMaybeScore),
      'documentPresent': serializer.toJson<String?>(documentPresent),
      'active': serializer.toJson<String?>(active),
      'inactivatedBy': serializer.toJson<String?>(inactivatedBy),
      'inactivatedTime': serializer.toJson<String?>(inactivatedTime),
      'lStage13LsId': serializer.toJson<String?>(lStage13LsId),
      'lStage13Invitees': serializer.toJson<String?>(lStage13Invitees),
      'lStage13MeetingTime': serializer.toJson<String?>(lStage13MeetingTime),
      'lNameChangeFlag': serializer.toJson<String?>(lNameChangeFlag),
      'remark': serializer.toJson<String?>(remark),
      'remarkAV': serializer.toJson<String?>(remarkAV),
    };
  }

  LocationStatusModel copyWith(
          {String? lId,
          String? lCode,
          String? lName,
          String? lLocBroker,
          String? lCreatedBy,
          String? lCreatedTime,
          String? lStage,
          String? lsId,
          String? lAnalyser,
          String? lVerifier,
          String? lApprover,
          String? lClose,
          String? lCloseBy,
          String? lCloseTime,
          String? rId,
          String? srId,
          String? lStage2LsId,
          String? lStage2Invitees,
          String? lStage2MeetingTime,
          String? lStage6LsId,
          String? lStage6Invitees,
          String? lStage6MeetingTime,
          String? lReschedule,
          String? lRescheduleTime,
          String? lModifiedBy,
          String? lModifiedTime,
          String? lHotColdMaybe,
          String? lHotReason,
          String? lHotScore,
          String? lColdReason,
          String? lColdScore,
          String? lMaybeReason,
          String? lMaybeScore,
          String? documentPresent,
          String? active,
          String? inactivatedBy,
          String? inactivatedTime,
          String? lStage13LsId,
          String? lStage13Invitees,
          String? lStage13MeetingTime,
          String? lNameChangeFlag,
          String? remark,
          String? remarkAV}) =>
      LocationStatusModel(
        lId: lId ?? this.lId,
        lCode: lCode ?? this.lCode,
        lName: lName ?? this.lName,
        lLocBroker: lLocBroker ?? this.lLocBroker,
        lCreatedBy: lCreatedBy ?? this.lCreatedBy,
        lCreatedTime: lCreatedTime ?? this.lCreatedTime,
        lStage: lStage ?? this.lStage,
        lsId: lsId ?? this.lsId,
        lAnalyser: lAnalyser ?? this.lAnalyser,
        lVerifier: lVerifier ?? this.lVerifier,
        lApprover: lApprover ?? this.lApprover,
        lClose: lClose ?? this.lClose,
        lCloseBy: lCloseBy ?? this.lCloseBy,
        lCloseTime: lCloseTime ?? this.lCloseTime,
        rId: rId ?? this.rId,
        srId: srId ?? this.srId,
        lStage2LsId: lStage2LsId ?? this.lStage2LsId,
        lStage2Invitees: lStage2Invitees ?? this.lStage2Invitees,
        lStage2MeetingTime: lStage2MeetingTime ?? this.lStage2MeetingTime,
        lStage6LsId: lStage6LsId ?? this.lStage6LsId,
        lStage6Invitees: lStage6Invitees ?? this.lStage6Invitees,
        lStage6MeetingTime: lStage6MeetingTime ?? this.lStage6MeetingTime,
        lReschedule: lReschedule ?? this.lReschedule,
        lRescheduleTime: lRescheduleTime ?? this.lRescheduleTime,
        lModifiedBy: lModifiedBy ?? this.lModifiedBy,
        lModifiedTime: lModifiedTime ?? this.lModifiedTime,
        lHotColdMaybe: lHotColdMaybe ?? this.lHotColdMaybe,
        lHotReason: lHotReason ?? this.lHotReason,
        lHotScore: lHotScore ?? this.lHotScore,
        lColdReason: lColdReason ?? this.lColdReason,
        lColdScore: lColdScore ?? this.lColdScore,
        lMaybeReason: lMaybeReason ?? this.lMaybeReason,
        lMaybeScore: lMaybeScore ?? this.lMaybeScore,
        documentPresent: documentPresent ?? this.documentPresent,
        active: active ?? this.active,
        inactivatedBy: inactivatedBy ?? this.inactivatedBy,
        inactivatedTime: inactivatedTime ?? this.inactivatedTime,
        lStage13LsId: lStage13LsId ?? this.lStage13LsId,
        lStage13Invitees: lStage13Invitees ?? this.lStage13Invitees,
        lStage13MeetingTime: lStage13MeetingTime ?? this.lStage13MeetingTime,
        lNameChangeFlag: lNameChangeFlag ?? this.lNameChangeFlag,
        remark: remark ?? this.remark,
        remarkAV: remarkAV ?? this.remarkAV,
      );
  @override
  String toString() {
    return (StringBuffer('LocationStatusModel(')
          ..write('lId: $lId, ')
          ..write('lCode: $lCode, ')
          ..write('lName: $lName, ')
          ..write('lLocBroker: $lLocBroker, ')
          ..write('lCreatedBy: $lCreatedBy, ')
          ..write('lCreatedTime: $lCreatedTime, ')
          ..write('lStage: $lStage, ')
          ..write('lsId: $lsId, ')
          ..write('lAnalyser: $lAnalyser, ')
          ..write('lVerifier: $lVerifier, ')
          ..write('lApprover: $lApprover, ')
          ..write('lClose: $lClose, ')
          ..write('lCloseBy: $lCloseBy, ')
          ..write('lCloseTime: $lCloseTime, ')
          ..write('rId: $rId, ')
          ..write('srId: $srId, ')
          ..write('lStage2LsId: $lStage2LsId, ')
          ..write('lStage2Invitees: $lStage2Invitees, ')
          ..write('lStage2MeetingTime: $lStage2MeetingTime, ')
          ..write('lStage6LsId: $lStage6LsId, ')
          ..write('lStage6Invitees: $lStage6Invitees, ')
          ..write('lStage6MeetingTime: $lStage6MeetingTime, ')
          ..write('lReschedule: $lReschedule, ')
          ..write('lRescheduleTime: $lRescheduleTime, ')
          ..write('lModifiedBy: $lModifiedBy, ')
          ..write('lModifiedTime: $lModifiedTime, ')
          ..write('lHotColdMaybe: $lHotColdMaybe, ')
          ..write('lHotReason: $lHotReason, ')
          ..write('lHotScore: $lHotScore, ')
          ..write('lColdReason: $lColdReason, ')
          ..write('lColdScore: $lColdScore, ')
          ..write('lMaybeReason: $lMaybeReason, ')
          ..write('lMaybeScore: $lMaybeScore, ')
          ..write('documentPresent: $documentPresent, ')
          ..write('active: $active, ')
          ..write('inactivatedBy: $inactivatedBy, ')
          ..write('inactivatedTime: $inactivatedTime, ')
          ..write('lStage13LsId: $lStage13LsId, ')
          ..write('lStage13Invitees: $lStage13Invitees, ')
          ..write('lStage13MeetingTime: $lStage13MeetingTime, ')
          ..write('lNameChangeFlag: $lNameChangeFlag, ')
          ..write('remark: $remark, ')
          ..write('remarkAV: $remarkAV')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
        lId,
        lCode,
        lName,
        lLocBroker,
        lCreatedBy,
        lCreatedTime,
        lStage,
        lsId,
        lAnalyser,
        lVerifier,
        lApprover,
        lClose,
        lCloseBy,
        lCloseTime,
        rId,
        srId,
        lStage2LsId,
        lStage2Invitees,
        lStage2MeetingTime,
        lStage6LsId,
        lStage6Invitees,
        lStage6MeetingTime,
        lReschedule,
        lRescheduleTime,
        lModifiedBy,
        lModifiedTime,
        lHotColdMaybe,
        lHotReason,
        lHotScore,
        lColdReason,
        lColdScore,
        lMaybeReason,
        lMaybeScore,
        documentPresent,
        active,
        inactivatedBy,
        inactivatedTime,
        lStage13LsId,
        lStage13Invitees,
        lStage13MeetingTime,
        lNameChangeFlag,
        remark,
        remarkAV
      ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocationStatusModel &&
          other.lId == this.lId &&
          other.lCode == this.lCode &&
          other.lName == this.lName &&
          other.lLocBroker == this.lLocBroker &&
          other.lCreatedBy == this.lCreatedBy &&
          other.lCreatedTime == this.lCreatedTime &&
          other.lStage == this.lStage &&
          other.lsId == this.lsId &&
          other.lAnalyser == this.lAnalyser &&
          other.lVerifier == this.lVerifier &&
          other.lApprover == this.lApprover &&
          other.lClose == this.lClose &&
          other.lCloseBy == this.lCloseBy &&
          other.lCloseTime == this.lCloseTime &&
          other.rId == this.rId &&
          other.srId == this.srId &&
          other.lStage2LsId == this.lStage2LsId &&
          other.lStage2Invitees == this.lStage2Invitees &&
          other.lStage2MeetingTime == this.lStage2MeetingTime &&
          other.lStage6LsId == this.lStage6LsId &&
          other.lStage6Invitees == this.lStage6Invitees &&
          other.lStage6MeetingTime == this.lStage6MeetingTime &&
          other.lReschedule == this.lReschedule &&
          other.lRescheduleTime == this.lRescheduleTime &&
          other.lModifiedBy == this.lModifiedBy &&
          other.lModifiedTime == this.lModifiedTime &&
          other.lHotColdMaybe == this.lHotColdMaybe &&
          other.lHotReason == this.lHotReason &&
          other.lHotScore == this.lHotScore &&
          other.lColdReason == this.lColdReason &&
          other.lColdScore == this.lColdScore &&
          other.lMaybeReason == this.lMaybeReason &&
          other.lMaybeScore == this.lMaybeScore &&
          other.documentPresent == this.documentPresent &&
          other.active == this.active &&
          other.inactivatedBy == this.inactivatedBy &&
          other.inactivatedTime == this.inactivatedTime &&
          other.lStage13LsId == this.lStage13LsId &&
          other.lStage13Invitees == this.lStage13Invitees &&
          other.lStage13MeetingTime == this.lStage13MeetingTime &&
          other.lNameChangeFlag == this.lNameChangeFlag &&
          other.remark == this.remark &&
          other.remarkAV == this.remarkAV);
}

class LocationStatusModelsCompanion
    extends UpdateCompanion<LocationStatusModel> {
  final Value<String?> lId;
  final Value<String?> lCode;
  final Value<String?> lName;
  final Value<String?> lLocBroker;
  final Value<String?> lCreatedBy;
  final Value<String?> lCreatedTime;
  final Value<String?> lStage;
  final Value<String?> lsId;
  final Value<String?> lAnalyser;
  final Value<String?> lVerifier;
  final Value<String?> lApprover;
  final Value<String?> lClose;
  final Value<String?> lCloseBy;
  final Value<String?> lCloseTime;
  final Value<String?> rId;
  final Value<String?> srId;
  final Value<String?> lStage2LsId;
  final Value<String?> lStage2Invitees;
  final Value<String?> lStage2MeetingTime;
  final Value<String?> lStage6LsId;
  final Value<String?> lStage6Invitees;
  final Value<String?> lStage6MeetingTime;
  final Value<String?> lReschedule;
  final Value<String?> lRescheduleTime;
  final Value<String?> lModifiedBy;
  final Value<String?> lModifiedTime;
  final Value<String?> lHotColdMaybe;
  final Value<String?> lHotReason;
  final Value<String?> lHotScore;
  final Value<String?> lColdReason;
  final Value<String?> lColdScore;
  final Value<String?> lMaybeReason;
  final Value<String?> lMaybeScore;
  final Value<String?> documentPresent;
  final Value<String?> active;
  final Value<String?> inactivatedBy;
  final Value<String?> inactivatedTime;
  final Value<String?> lStage13LsId;
  final Value<String?> lStage13Invitees;
  final Value<String?> lStage13MeetingTime;
  final Value<String?> lNameChangeFlag;
  final Value<String?> remark;
  final Value<String?> remarkAV;
  const LocationStatusModelsCompanion({
    this.lId = const Value.absent(),
    this.lCode = const Value.absent(),
    this.lName = const Value.absent(),
    this.lLocBroker = const Value.absent(),
    this.lCreatedBy = const Value.absent(),
    this.lCreatedTime = const Value.absent(),
    this.lStage = const Value.absent(),
    this.lsId = const Value.absent(),
    this.lAnalyser = const Value.absent(),
    this.lVerifier = const Value.absent(),
    this.lApprover = const Value.absent(),
    this.lClose = const Value.absent(),
    this.lCloseBy = const Value.absent(),
    this.lCloseTime = const Value.absent(),
    this.rId = const Value.absent(),
    this.srId = const Value.absent(),
    this.lStage2LsId = const Value.absent(),
    this.lStage2Invitees = const Value.absent(),
    this.lStage2MeetingTime = const Value.absent(),
    this.lStage6LsId = const Value.absent(),
    this.lStage6Invitees = const Value.absent(),
    this.lStage6MeetingTime = const Value.absent(),
    this.lReschedule = const Value.absent(),
    this.lRescheduleTime = const Value.absent(),
    this.lModifiedBy = const Value.absent(),
    this.lModifiedTime = const Value.absent(),
    this.lHotColdMaybe = const Value.absent(),
    this.lHotReason = const Value.absent(),
    this.lHotScore = const Value.absent(),
    this.lColdReason = const Value.absent(),
    this.lColdScore = const Value.absent(),
    this.lMaybeReason = const Value.absent(),
    this.lMaybeScore = const Value.absent(),
    this.documentPresent = const Value.absent(),
    this.active = const Value.absent(),
    this.inactivatedBy = const Value.absent(),
    this.inactivatedTime = const Value.absent(),
    this.lStage13LsId = const Value.absent(),
    this.lStage13Invitees = const Value.absent(),
    this.lStage13MeetingTime = const Value.absent(),
    this.lNameChangeFlag = const Value.absent(),
    this.remark = const Value.absent(),
    this.remarkAV = const Value.absent(),
  });
  LocationStatusModelsCompanion.insert({
    this.lId = const Value.absent(),
    this.lCode = const Value.absent(),
    this.lName = const Value.absent(),
    this.lLocBroker = const Value.absent(),
    this.lCreatedBy = const Value.absent(),
    this.lCreatedTime = const Value.absent(),
    this.lStage = const Value.absent(),
    this.lsId = const Value.absent(),
    this.lAnalyser = const Value.absent(),
    this.lVerifier = const Value.absent(),
    this.lApprover = const Value.absent(),
    this.lClose = const Value.absent(),
    this.lCloseBy = const Value.absent(),
    this.lCloseTime = const Value.absent(),
    this.rId = const Value.absent(),
    this.srId = const Value.absent(),
    this.lStage2LsId = const Value.absent(),
    this.lStage2Invitees = const Value.absent(),
    this.lStage2MeetingTime = const Value.absent(),
    this.lStage6LsId = const Value.absent(),
    this.lStage6Invitees = const Value.absent(),
    this.lStage6MeetingTime = const Value.absent(),
    this.lReschedule = const Value.absent(),
    this.lRescheduleTime = const Value.absent(),
    this.lModifiedBy = const Value.absent(),
    this.lModifiedTime = const Value.absent(),
    this.lHotColdMaybe = const Value.absent(),
    this.lHotReason = const Value.absent(),
    this.lHotScore = const Value.absent(),
    this.lColdReason = const Value.absent(),
    this.lColdScore = const Value.absent(),
    this.lMaybeReason = const Value.absent(),
    this.lMaybeScore = const Value.absent(),
    this.documentPresent = const Value.absent(),
    this.active = const Value.absent(),
    this.inactivatedBy = const Value.absent(),
    this.inactivatedTime = const Value.absent(),
    this.lStage13LsId = const Value.absent(),
    this.lStage13Invitees = const Value.absent(),
    this.lStage13MeetingTime = const Value.absent(),
    this.lNameChangeFlag = const Value.absent(),
    this.remark = const Value.absent(),
    this.remarkAV = const Value.absent(),
  });
  static Insertable<LocationStatusModel> custom({
    Expression<String?>? lId,
    Expression<String?>? lCode,
    Expression<String?>? lName,
    Expression<String?>? lLocBroker,
    Expression<String?>? lCreatedBy,
    Expression<String?>? lCreatedTime,
    Expression<String?>? lStage,
    Expression<String?>? lsId,
    Expression<String?>? lAnalyser,
    Expression<String?>? lVerifier,
    Expression<String?>? lApprover,
    Expression<String?>? lClose,
    Expression<String?>? lCloseBy,
    Expression<String?>? lCloseTime,
    Expression<String?>? rId,
    Expression<String?>? srId,
    Expression<String?>? lStage2LsId,
    Expression<String?>? lStage2Invitees,
    Expression<String?>? lStage2MeetingTime,
    Expression<String?>? lStage6LsId,
    Expression<String?>? lStage6Invitees,
    Expression<String?>? lStage6MeetingTime,
    Expression<String?>? lReschedule,
    Expression<String?>? lRescheduleTime,
    Expression<String?>? lModifiedBy,
    Expression<String?>? lModifiedTime,
    Expression<String?>? lHotColdMaybe,
    Expression<String?>? lHotReason,
    Expression<String?>? lHotScore,
    Expression<String?>? lColdReason,
    Expression<String?>? lColdScore,
    Expression<String?>? lMaybeReason,
    Expression<String?>? lMaybeScore,
    Expression<String?>? documentPresent,
    Expression<String?>? active,
    Expression<String?>? inactivatedBy,
    Expression<String?>? inactivatedTime,
    Expression<String?>? lStage13LsId,
    Expression<String?>? lStage13Invitees,
    Expression<String?>? lStage13MeetingTime,
    Expression<String?>? lNameChangeFlag,
    Expression<String?>? remark,
    Expression<String?>? remarkAV,
  }) {
    return RawValuesInsertable({
      if (lId != null) 'l_id': lId,
      if (lCode != null) 'l_code': lCode,
      if (lName != null) 'l_name': lName,
      if (lLocBroker != null) 'l_loc_broker': lLocBroker,
      if (lCreatedBy != null) 'l_created_by': lCreatedBy,
      if (lCreatedTime != null) 'l_created_time': lCreatedTime,
      if (lStage != null) 'l_stage': lStage,
      if (lsId != null) 'ls_id': lsId,
      if (lAnalyser != null) 'l_analyser': lAnalyser,
      if (lVerifier != null) 'l_verifier': lVerifier,
      if (lApprover != null) 'l_approver': lApprover,
      if (lClose != null) 'l_close': lClose,
      if (lCloseBy != null) 'l_close_by': lCloseBy,
      if (lCloseTime != null) 'l_close_time': lCloseTime,
      if (rId != null) 'r_id': rId,
      if (srId != null) 'sr_id': srId,
      if (lStage2LsId != null) 'l_stage2_ls_id': lStage2LsId,
      if (lStage2Invitees != null) 'l_stage2_invitees': lStage2Invitees,
      if (lStage2MeetingTime != null)
        'l_stage2_meeting_time': lStage2MeetingTime,
      if (lStage6LsId != null) 'l_stage6_ls_id': lStage6LsId,
      if (lStage6Invitees != null) 'l_stage6_invitees': lStage6Invitees,
      if (lStage6MeetingTime != null)
        'l_stage6_meeting_time': lStage6MeetingTime,
      if (lReschedule != null) 'l_reschedule': lReschedule,
      if (lRescheduleTime != null) 'l_reschedule_time': lRescheduleTime,
      if (lModifiedBy != null) 'l_modified_by': lModifiedBy,
      if (lModifiedTime != null) 'l_modified_time': lModifiedTime,
      if (lHotColdMaybe != null) 'l_hot_cold_maybe': lHotColdMaybe,
      if (lHotReason != null) 'l_hot_reason': lHotReason,
      if (lHotScore != null) 'l_hot_score': lHotScore,
      if (lColdReason != null) 'l_cold_reason': lColdReason,
      if (lColdScore != null) 'l_cold_score': lColdScore,
      if (lMaybeReason != null) 'l_maybe_reason': lMaybeReason,
      if (lMaybeScore != null) 'l_maybe_score': lMaybeScore,
      if (documentPresent != null) 'document_present': documentPresent,
      if (active != null) 'active': active,
      if (inactivatedBy != null) 'inactivated_by': inactivatedBy,
      if (inactivatedTime != null) 'inactivated_time': inactivatedTime,
      if (lStage13LsId != null) 'l_stage13_ls_id': lStage13LsId,
      if (lStage13Invitees != null) 'l_stage13_invitees': lStage13Invitees,
      if (lStage13MeetingTime != null)
        'l_stage13_meeting_time': lStage13MeetingTime,
      if (lNameChangeFlag != null) 'l_name_change_flag': lNameChangeFlag,
      if (remark != null) 'remark': remark,
      if (remarkAV != null) 'remark_a_v': remarkAV,
    });
  }

  LocationStatusModelsCompanion copyWith(
      {Value<String?>? lId,
      Value<String?>? lCode,
      Value<String?>? lName,
      Value<String?>? lLocBroker,
      Value<String?>? lCreatedBy,
      Value<String?>? lCreatedTime,
      Value<String?>? lStage,
      Value<String?>? lsId,
      Value<String?>? lAnalyser,
      Value<String?>? lVerifier,
      Value<String?>? lApprover,
      Value<String?>? lClose,
      Value<String?>? lCloseBy,
      Value<String?>? lCloseTime,
      Value<String?>? rId,
      Value<String?>? srId,
      Value<String?>? lStage2LsId,
      Value<String?>? lStage2Invitees,
      Value<String?>? lStage2MeetingTime,
      Value<String?>? lStage6LsId,
      Value<String?>? lStage6Invitees,
      Value<String?>? lStage6MeetingTime,
      Value<String?>? lReschedule,
      Value<String?>? lRescheduleTime,
      Value<String?>? lModifiedBy,
      Value<String?>? lModifiedTime,
      Value<String?>? lHotColdMaybe,
      Value<String?>? lHotReason,
      Value<String?>? lHotScore,
      Value<String?>? lColdReason,
      Value<String?>? lColdScore,
      Value<String?>? lMaybeReason,
      Value<String?>? lMaybeScore,
      Value<String?>? documentPresent,
      Value<String?>? active,
      Value<String?>? inactivatedBy,
      Value<String?>? inactivatedTime,
      Value<String?>? lStage13LsId,
      Value<String?>? lStage13Invitees,
      Value<String?>? lStage13MeetingTime,
      Value<String?>? lNameChangeFlag,
      Value<String?>? remark,
      Value<String?>? remarkAV}) {
    return LocationStatusModelsCompanion(
      lId: lId ?? this.lId,
      lCode: lCode ?? this.lCode,
      lName: lName ?? this.lName,
      lLocBroker: lLocBroker ?? this.lLocBroker,
      lCreatedBy: lCreatedBy ?? this.lCreatedBy,
      lCreatedTime: lCreatedTime ?? this.lCreatedTime,
      lStage: lStage ?? this.lStage,
      lsId: lsId ?? this.lsId,
      lAnalyser: lAnalyser ?? this.lAnalyser,
      lVerifier: lVerifier ?? this.lVerifier,
      lApprover: lApprover ?? this.lApprover,
      lClose: lClose ?? this.lClose,
      lCloseBy: lCloseBy ?? this.lCloseBy,
      lCloseTime: lCloseTime ?? this.lCloseTime,
      rId: rId ?? this.rId,
      srId: srId ?? this.srId,
      lStage2LsId: lStage2LsId ?? this.lStage2LsId,
      lStage2Invitees: lStage2Invitees ?? this.lStage2Invitees,
      lStage2MeetingTime: lStage2MeetingTime ?? this.lStage2MeetingTime,
      lStage6LsId: lStage6LsId ?? this.lStage6LsId,
      lStage6Invitees: lStage6Invitees ?? this.lStage6Invitees,
      lStage6MeetingTime: lStage6MeetingTime ?? this.lStage6MeetingTime,
      lReschedule: lReschedule ?? this.lReschedule,
      lRescheduleTime: lRescheduleTime ?? this.lRescheduleTime,
      lModifiedBy: lModifiedBy ?? this.lModifiedBy,
      lModifiedTime: lModifiedTime ?? this.lModifiedTime,
      lHotColdMaybe: lHotColdMaybe ?? this.lHotColdMaybe,
      lHotReason: lHotReason ?? this.lHotReason,
      lHotScore: lHotScore ?? this.lHotScore,
      lColdReason: lColdReason ?? this.lColdReason,
      lColdScore: lColdScore ?? this.lColdScore,
      lMaybeReason: lMaybeReason ?? this.lMaybeReason,
      lMaybeScore: lMaybeScore ?? this.lMaybeScore,
      documentPresent: documentPresent ?? this.documentPresent,
      active: active ?? this.active,
      inactivatedBy: inactivatedBy ?? this.inactivatedBy,
      inactivatedTime: inactivatedTime ?? this.inactivatedTime,
      lStage13LsId: lStage13LsId ?? this.lStage13LsId,
      lStage13Invitees: lStage13Invitees ?? this.lStage13Invitees,
      lStage13MeetingTime: lStage13MeetingTime ?? this.lStage13MeetingTime,
      lNameChangeFlag: lNameChangeFlag ?? this.lNameChangeFlag,
      remark: remark ?? this.remark,
      remarkAV: remarkAV ?? this.remarkAV,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (lId.present) {
      map['l_id'] = Variable<String?>(lId.value);
    }
    if (lCode.present) {
      map['l_code'] = Variable<String?>(lCode.value);
    }
    if (lName.present) {
      map['l_name'] = Variable<String?>(lName.value);
    }
    if (lLocBroker.present) {
      map['l_loc_broker'] = Variable<String?>(lLocBroker.value);
    }
    if (lCreatedBy.present) {
      map['l_created_by'] = Variable<String?>(lCreatedBy.value);
    }
    if (lCreatedTime.present) {
      map['l_created_time'] = Variable<String?>(lCreatedTime.value);
    }
    if (lStage.present) {
      map['l_stage'] = Variable<String?>(lStage.value);
    }
    if (lsId.present) {
      map['ls_id'] = Variable<String?>(lsId.value);
    }
    if (lAnalyser.present) {
      map['l_analyser'] = Variable<String?>(lAnalyser.value);
    }
    if (lVerifier.present) {
      map['l_verifier'] = Variable<String?>(lVerifier.value);
    }
    if (lApprover.present) {
      map['l_approver'] = Variable<String?>(lApprover.value);
    }
    if (lClose.present) {
      map['l_close'] = Variable<String?>(lClose.value);
    }
    if (lCloseBy.present) {
      map['l_close_by'] = Variable<String?>(lCloseBy.value);
    }
    if (lCloseTime.present) {
      map['l_close_time'] = Variable<String?>(lCloseTime.value);
    }
    if (rId.present) {
      map['r_id'] = Variable<String?>(rId.value);
    }
    if (srId.present) {
      map['sr_id'] = Variable<String?>(srId.value);
    }
    if (lStage2LsId.present) {
      map['l_stage2_ls_id'] = Variable<String?>(lStage2LsId.value);
    }
    if (lStage2Invitees.present) {
      map['l_stage2_invitees'] = Variable<String?>(lStage2Invitees.value);
    }
    if (lStage2MeetingTime.present) {
      map['l_stage2_meeting_time'] =
          Variable<String?>(lStage2MeetingTime.value);
    }
    if (lStage6LsId.present) {
      map['l_stage6_ls_id'] = Variable<String?>(lStage6LsId.value);
    }
    if (lStage6Invitees.present) {
      map['l_stage6_invitees'] = Variable<String?>(lStage6Invitees.value);
    }
    if (lStage6MeetingTime.present) {
      map['l_stage6_meeting_time'] =
          Variable<String?>(lStage6MeetingTime.value);
    }
    if (lReschedule.present) {
      map['l_reschedule'] = Variable<String?>(lReschedule.value);
    }
    if (lRescheduleTime.present) {
      map['l_reschedule_time'] = Variable<String?>(lRescheduleTime.value);
    }
    if (lModifiedBy.present) {
      map['l_modified_by'] = Variable<String?>(lModifiedBy.value);
    }
    if (lModifiedTime.present) {
      map['l_modified_time'] = Variable<String?>(lModifiedTime.value);
    }
    if (lHotColdMaybe.present) {
      map['l_hot_cold_maybe'] = Variable<String?>(lHotColdMaybe.value);
    }
    if (lHotReason.present) {
      map['l_hot_reason'] = Variable<String?>(lHotReason.value);
    }
    if (lHotScore.present) {
      map['l_hot_score'] = Variable<String?>(lHotScore.value);
    }
    if (lColdReason.present) {
      map['l_cold_reason'] = Variable<String?>(lColdReason.value);
    }
    if (lColdScore.present) {
      map['l_cold_score'] = Variable<String?>(lColdScore.value);
    }
    if (lMaybeReason.present) {
      map['l_maybe_reason'] = Variable<String?>(lMaybeReason.value);
    }
    if (lMaybeScore.present) {
      map['l_maybe_score'] = Variable<String?>(lMaybeScore.value);
    }
    if (documentPresent.present) {
      map['document_present'] = Variable<String?>(documentPresent.value);
    }
    if (active.present) {
      map['active'] = Variable<String?>(active.value);
    }
    if (inactivatedBy.present) {
      map['inactivated_by'] = Variable<String?>(inactivatedBy.value);
    }
    if (inactivatedTime.present) {
      map['inactivated_time'] = Variable<String?>(inactivatedTime.value);
    }
    if (lStage13LsId.present) {
      map['l_stage13_ls_id'] = Variable<String?>(lStage13LsId.value);
    }
    if (lStage13Invitees.present) {
      map['l_stage13_invitees'] = Variable<String?>(lStage13Invitees.value);
    }
    if (lStage13MeetingTime.present) {
      map['l_stage13_meeting_time'] =
          Variable<String?>(lStage13MeetingTime.value);
    }
    if (lNameChangeFlag.present) {
      map['l_name_change_flag'] = Variable<String?>(lNameChangeFlag.value);
    }
    if (remark.present) {
      map['remark'] = Variable<String?>(remark.value);
    }
    if (remarkAV.present) {
      map['remark_a_v'] = Variable<String?>(remarkAV.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocationStatusModelsCompanion(')
          ..write('lId: $lId, ')
          ..write('lCode: $lCode, ')
          ..write('lName: $lName, ')
          ..write('lLocBroker: $lLocBroker, ')
          ..write('lCreatedBy: $lCreatedBy, ')
          ..write('lCreatedTime: $lCreatedTime, ')
          ..write('lStage: $lStage, ')
          ..write('lsId: $lsId, ')
          ..write('lAnalyser: $lAnalyser, ')
          ..write('lVerifier: $lVerifier, ')
          ..write('lApprover: $lApprover, ')
          ..write('lClose: $lClose, ')
          ..write('lCloseBy: $lCloseBy, ')
          ..write('lCloseTime: $lCloseTime, ')
          ..write('rId: $rId, ')
          ..write('srId: $srId, ')
          ..write('lStage2LsId: $lStage2LsId, ')
          ..write('lStage2Invitees: $lStage2Invitees, ')
          ..write('lStage2MeetingTime: $lStage2MeetingTime, ')
          ..write('lStage6LsId: $lStage6LsId, ')
          ..write('lStage6Invitees: $lStage6Invitees, ')
          ..write('lStage6MeetingTime: $lStage6MeetingTime, ')
          ..write('lReschedule: $lReschedule, ')
          ..write('lRescheduleTime: $lRescheduleTime, ')
          ..write('lModifiedBy: $lModifiedBy, ')
          ..write('lModifiedTime: $lModifiedTime, ')
          ..write('lHotColdMaybe: $lHotColdMaybe, ')
          ..write('lHotReason: $lHotReason, ')
          ..write('lHotScore: $lHotScore, ')
          ..write('lColdReason: $lColdReason, ')
          ..write('lColdScore: $lColdScore, ')
          ..write('lMaybeReason: $lMaybeReason, ')
          ..write('lMaybeScore: $lMaybeScore, ')
          ..write('documentPresent: $documentPresent, ')
          ..write('active: $active, ')
          ..write('inactivatedBy: $inactivatedBy, ')
          ..write('inactivatedTime: $inactivatedTime, ')
          ..write('lStage13LsId: $lStage13LsId, ')
          ..write('lStage13Invitees: $lStage13Invitees, ')
          ..write('lStage13MeetingTime: $lStage13MeetingTime, ')
          ..write('lNameChangeFlag: $lNameChangeFlag, ')
          ..write('remark: $remark, ')
          ..write('remarkAV: $remarkAV')
          ..write(')'))
        .toString();
  }
}

class $LocationStatusModelsTable extends LocationStatusModels
    with TableInfo<$LocationStatusModelsTable, LocationStatusModel> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocationStatusModelsTable(this.attachedDatabase, [this._alias]);
  final VerificationMeta _lIdMeta = const VerificationMeta('lId');
  @override
  late final GeneratedColumn<String?> lId = GeneratedColumn<String?>(
      'l_id', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lCodeMeta = const VerificationMeta('lCode');
  @override
  late final GeneratedColumn<String?> lCode = GeneratedColumn<String?>(
      'l_code', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lNameMeta = const VerificationMeta('lName');
  @override
  late final GeneratedColumn<String?> lName = GeneratedColumn<String?>(
      'l_name', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lLocBrokerMeta = const VerificationMeta('lLocBroker');
  @override
  late final GeneratedColumn<String?> lLocBroker = GeneratedColumn<String?>(
      'l_loc_broker', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lCreatedByMeta = const VerificationMeta('lCreatedBy');
  @override
  late final GeneratedColumn<String?> lCreatedBy = GeneratedColumn<String?>(
      'l_created_by', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lCreatedTimeMeta =
      const VerificationMeta('lCreatedTime');
  @override
  late final GeneratedColumn<String?> lCreatedTime = GeneratedColumn<String?>(
      'l_created_time', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lStageMeta = const VerificationMeta('lStage');
  @override
  late final GeneratedColumn<String?> lStage = GeneratedColumn<String?>(
      'l_stage', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lsIdMeta = const VerificationMeta('lsId');
  @override
  late final GeneratedColumn<String?> lsId = GeneratedColumn<String?>(
      'ls_id', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lAnalyserMeta = const VerificationMeta('lAnalyser');
  @override
  late final GeneratedColumn<String?> lAnalyser = GeneratedColumn<String?>(
      'l_analyser', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lVerifierMeta = const VerificationMeta('lVerifier');
  @override
  late final GeneratedColumn<String?> lVerifier = GeneratedColumn<String?>(
      'l_verifier', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lApproverMeta = const VerificationMeta('lApprover');
  @override
  late final GeneratedColumn<String?> lApprover = GeneratedColumn<String?>(
      'l_approver', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lCloseMeta = const VerificationMeta('lClose');
  @override
  late final GeneratedColumn<String?> lClose = GeneratedColumn<String?>(
      'l_close', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lCloseByMeta = const VerificationMeta('lCloseBy');
  @override
  late final GeneratedColumn<String?> lCloseBy = GeneratedColumn<String?>(
      'l_close_by', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lCloseTimeMeta = const VerificationMeta('lCloseTime');
  @override
  late final GeneratedColumn<String?> lCloseTime = GeneratedColumn<String?>(
      'l_close_time', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _rIdMeta = const VerificationMeta('rId');
  @override
  late final GeneratedColumn<String?> rId = GeneratedColumn<String?>(
      'r_id', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _srIdMeta = const VerificationMeta('srId');
  @override
  late final GeneratedColumn<String?> srId = GeneratedColumn<String?>(
      'sr_id', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lStage2LsIdMeta =
      const VerificationMeta('lStage2LsId');
  @override
  late final GeneratedColumn<String?> lStage2LsId = GeneratedColumn<String?>(
      'l_stage2_ls_id', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lStage2InviteesMeta =
      const VerificationMeta('lStage2Invitees');
  @override
  late final GeneratedColumn<String?> lStage2Invitees =
      GeneratedColumn<String?>('l_stage2_invitees', aliasedName, true,
          type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lStage2MeetingTimeMeta =
      const VerificationMeta('lStage2MeetingTime');
  @override
  late final GeneratedColumn<String?> lStage2MeetingTime =
      GeneratedColumn<String?>('l_stage2_meeting_time', aliasedName, true,
          type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lStage6LsIdMeta =
      const VerificationMeta('lStage6LsId');
  @override
  late final GeneratedColumn<String?> lStage6LsId = GeneratedColumn<String?>(
      'l_stage6_ls_id', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lStage6InviteesMeta =
      const VerificationMeta('lStage6Invitees');
  @override
  late final GeneratedColumn<String?> lStage6Invitees =
      GeneratedColumn<String?>('l_stage6_invitees', aliasedName, true,
          type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lStage6MeetingTimeMeta =
      const VerificationMeta('lStage6MeetingTime');
  @override
  late final GeneratedColumn<String?> lStage6MeetingTime =
      GeneratedColumn<String?>('l_stage6_meeting_time', aliasedName, true,
          type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lRescheduleMeta =
      const VerificationMeta('lReschedule');
  @override
  late final GeneratedColumn<String?> lReschedule = GeneratedColumn<String?>(
      'l_reschedule', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lRescheduleTimeMeta =
      const VerificationMeta('lRescheduleTime');
  @override
  late final GeneratedColumn<String?> lRescheduleTime =
      GeneratedColumn<String?>('l_reschedule_time', aliasedName, true,
          type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lModifiedByMeta =
      const VerificationMeta('lModifiedBy');
  @override
  late final GeneratedColumn<String?> lModifiedBy = GeneratedColumn<String?>(
      'l_modified_by', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lModifiedTimeMeta =
      const VerificationMeta('lModifiedTime');
  @override
  late final GeneratedColumn<String?> lModifiedTime = GeneratedColumn<String?>(
      'l_modified_time', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lHotColdMaybeMeta =
      const VerificationMeta('lHotColdMaybe');
  @override
  late final GeneratedColumn<String?> lHotColdMaybe = GeneratedColumn<String?>(
      'l_hot_cold_maybe', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lHotReasonMeta = const VerificationMeta('lHotReason');
  @override
  late final GeneratedColumn<String?> lHotReason = GeneratedColumn<String?>(
      'l_hot_reason', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lHotScoreMeta = const VerificationMeta('lHotScore');
  @override
  late final GeneratedColumn<String?> lHotScore = GeneratedColumn<String?>(
      'l_hot_score', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lColdReasonMeta =
      const VerificationMeta('lColdReason');
  @override
  late final GeneratedColumn<String?> lColdReason = GeneratedColumn<String?>(
      'l_cold_reason', aliasedName, true,
      additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 200),
      type: const StringType(),
      requiredDuringInsert: false);
  final VerificationMeta _lColdScoreMeta = const VerificationMeta('lColdScore');
  @override
  late final GeneratedColumn<String?> lColdScore = GeneratedColumn<String?>(
      'l_cold_score', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lMaybeReasonMeta =
      const VerificationMeta('lMaybeReason');
  @override
  late final GeneratedColumn<String?> lMaybeReason = GeneratedColumn<String?>(
      'l_maybe_reason', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lMaybeScoreMeta =
      const VerificationMeta('lMaybeScore');
  @override
  late final GeneratedColumn<String?> lMaybeScore = GeneratedColumn<String?>(
      'l_maybe_score', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _documentPresentMeta =
      const VerificationMeta('documentPresent');
  @override
  late final GeneratedColumn<String?> documentPresent =
      GeneratedColumn<String?>('document_present', aliasedName, true,
          type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _activeMeta = const VerificationMeta('active');
  @override
  late final GeneratedColumn<String?> active = GeneratedColumn<String?>(
      'active', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _inactivatedByMeta =
      const VerificationMeta('inactivatedBy');
  @override
  late final GeneratedColumn<String?> inactivatedBy = GeneratedColumn<String?>(
      'inactivated_by', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _inactivatedTimeMeta =
      const VerificationMeta('inactivatedTime');
  @override
  late final GeneratedColumn<String?> inactivatedTime =
      GeneratedColumn<String?>('inactivated_time', aliasedName, true,
          type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lStage13LsIdMeta =
      const VerificationMeta('lStage13LsId');
  @override
  late final GeneratedColumn<String?> lStage13LsId = GeneratedColumn<String?>(
      'l_stage13_ls_id', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lStage13InviteesMeta =
      const VerificationMeta('lStage13Invitees');
  @override
  late final GeneratedColumn<String?> lStage13Invitees =
      GeneratedColumn<String?>('l_stage13_invitees', aliasedName, true,
          type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lStage13MeetingTimeMeta =
      const VerificationMeta('lStage13MeetingTime');
  @override
  late final GeneratedColumn<String?> lStage13MeetingTime =
      GeneratedColumn<String?>('l_stage13_meeting_time', aliasedName, true,
          type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lNameChangeFlagMeta =
      const VerificationMeta('lNameChangeFlag');
  @override
  late final GeneratedColumn<String?> lNameChangeFlag =
      GeneratedColumn<String?>('l_name_change_flag', aliasedName, true,
          type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _remarkMeta = const VerificationMeta('remark');
  @override
  late final GeneratedColumn<String?> remark = GeneratedColumn<String?>(
      'remark', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _remarkAVMeta = const VerificationMeta('remarkAV');
  @override
  late final GeneratedColumn<String?> remarkAV = GeneratedColumn<String?>(
      'remark_a_v', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        lId,
        lCode,
        lName,
        lLocBroker,
        lCreatedBy,
        lCreatedTime,
        lStage,
        lsId,
        lAnalyser,
        lVerifier,
        lApprover,
        lClose,
        lCloseBy,
        lCloseTime,
        rId,
        srId,
        lStage2LsId,
        lStage2Invitees,
        lStage2MeetingTime,
        lStage6LsId,
        lStage6Invitees,
        lStage6MeetingTime,
        lReschedule,
        lRescheduleTime,
        lModifiedBy,
        lModifiedTime,
        lHotColdMaybe,
        lHotReason,
        lHotScore,
        lColdReason,
        lColdScore,
        lMaybeReason,
        lMaybeScore,
        documentPresent,
        active,
        inactivatedBy,
        inactivatedTime,
        lStage13LsId,
        lStage13Invitees,
        lStage13MeetingTime,
        lNameChangeFlag,
        remark,
        remarkAV
      ];
  @override
  String get aliasedName => _alias ?? 'location_status_models';
  @override
  String get actualTableName => 'location_status_models';
  @override
  VerificationContext validateIntegrity(
      Insertable<LocationStatusModel> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('l_id')) {
      context.handle(
          _lIdMeta, lId.isAcceptableOrUnknown(data['l_id']!, _lIdMeta));
    }
    if (data.containsKey('l_code')) {
      context.handle(
          _lCodeMeta, lCode.isAcceptableOrUnknown(data['l_code']!, _lCodeMeta));
    }
    if (data.containsKey('l_name')) {
      context.handle(
          _lNameMeta, lName.isAcceptableOrUnknown(data['l_name']!, _lNameMeta));
    }
    if (data.containsKey('l_loc_broker')) {
      context.handle(
          _lLocBrokerMeta,
          lLocBroker.isAcceptableOrUnknown(
              data['l_loc_broker']!, _lLocBrokerMeta));
    }
    if (data.containsKey('l_created_by')) {
      context.handle(
          _lCreatedByMeta,
          lCreatedBy.isAcceptableOrUnknown(
              data['l_created_by']!, _lCreatedByMeta));
    }
    if (data.containsKey('l_created_time')) {
      context.handle(
          _lCreatedTimeMeta,
          lCreatedTime.isAcceptableOrUnknown(
              data['l_created_time']!, _lCreatedTimeMeta));
    }
    if (data.containsKey('l_stage')) {
      context.handle(_lStageMeta,
          lStage.isAcceptableOrUnknown(data['l_stage']!, _lStageMeta));
    }
    if (data.containsKey('ls_id')) {
      context.handle(
          _lsIdMeta, lsId.isAcceptableOrUnknown(data['ls_id']!, _lsIdMeta));
    }
    if (data.containsKey('l_analyser')) {
      context.handle(_lAnalyserMeta,
          lAnalyser.isAcceptableOrUnknown(data['l_analyser']!, _lAnalyserMeta));
    }
    if (data.containsKey('l_verifier')) {
      context.handle(_lVerifierMeta,
          lVerifier.isAcceptableOrUnknown(data['l_verifier']!, _lVerifierMeta));
    }
    if (data.containsKey('l_approver')) {
      context.handle(_lApproverMeta,
          lApprover.isAcceptableOrUnknown(data['l_approver']!, _lApproverMeta));
    }
    if (data.containsKey('l_close')) {
      context.handle(_lCloseMeta,
          lClose.isAcceptableOrUnknown(data['l_close']!, _lCloseMeta));
    }
    if (data.containsKey('l_close_by')) {
      context.handle(_lCloseByMeta,
          lCloseBy.isAcceptableOrUnknown(data['l_close_by']!, _lCloseByMeta));
    }
    if (data.containsKey('l_close_time')) {
      context.handle(
          _lCloseTimeMeta,
          lCloseTime.isAcceptableOrUnknown(
              data['l_close_time']!, _lCloseTimeMeta));
    }
    if (data.containsKey('r_id')) {
      context.handle(
          _rIdMeta, rId.isAcceptableOrUnknown(data['r_id']!, _rIdMeta));
    }
    if (data.containsKey('sr_id')) {
      context.handle(
          _srIdMeta, srId.isAcceptableOrUnknown(data['sr_id']!, _srIdMeta));
    }
    if (data.containsKey('l_stage2_ls_id')) {
      context.handle(
          _lStage2LsIdMeta,
          lStage2LsId.isAcceptableOrUnknown(
              data['l_stage2_ls_id']!, _lStage2LsIdMeta));
    }
    if (data.containsKey('l_stage2_invitees')) {
      context.handle(
          _lStage2InviteesMeta,
          lStage2Invitees.isAcceptableOrUnknown(
              data['l_stage2_invitees']!, _lStage2InviteesMeta));
    }
    if (data.containsKey('l_stage2_meeting_time')) {
      context.handle(
          _lStage2MeetingTimeMeta,
          lStage2MeetingTime.isAcceptableOrUnknown(
              data['l_stage2_meeting_time']!, _lStage2MeetingTimeMeta));
    }
    if (data.containsKey('l_stage6_ls_id')) {
      context.handle(
          _lStage6LsIdMeta,
          lStage6LsId.isAcceptableOrUnknown(
              data['l_stage6_ls_id']!, _lStage6LsIdMeta));
    }
    if (data.containsKey('l_stage6_invitees')) {
      context.handle(
          _lStage6InviteesMeta,
          lStage6Invitees.isAcceptableOrUnknown(
              data['l_stage6_invitees']!, _lStage6InviteesMeta));
    }
    if (data.containsKey('l_stage6_meeting_time')) {
      context.handle(
          _lStage6MeetingTimeMeta,
          lStage6MeetingTime.isAcceptableOrUnknown(
              data['l_stage6_meeting_time']!, _lStage6MeetingTimeMeta));
    }
    if (data.containsKey('l_reschedule')) {
      context.handle(
          _lRescheduleMeta,
          lReschedule.isAcceptableOrUnknown(
              data['l_reschedule']!, _lRescheduleMeta));
    }
    if (data.containsKey('l_reschedule_time')) {
      context.handle(
          _lRescheduleTimeMeta,
          lRescheduleTime.isAcceptableOrUnknown(
              data['l_reschedule_time']!, _lRescheduleTimeMeta));
    }
    if (data.containsKey('l_modified_by')) {
      context.handle(
          _lModifiedByMeta,
          lModifiedBy.isAcceptableOrUnknown(
              data['l_modified_by']!, _lModifiedByMeta));
    }
    if (data.containsKey('l_modified_time')) {
      context.handle(
          _lModifiedTimeMeta,
          lModifiedTime.isAcceptableOrUnknown(
              data['l_modified_time']!, _lModifiedTimeMeta));
    }
    if (data.containsKey('l_hot_cold_maybe')) {
      context.handle(
          _lHotColdMaybeMeta,
          lHotColdMaybe.isAcceptableOrUnknown(
              data['l_hot_cold_maybe']!, _lHotColdMaybeMeta));
    }
    if (data.containsKey('l_hot_reason')) {
      context.handle(
          _lHotReasonMeta,
          lHotReason.isAcceptableOrUnknown(
              data['l_hot_reason']!, _lHotReasonMeta));
    }
    if (data.containsKey('l_hot_score')) {
      context.handle(
          _lHotScoreMeta,
          lHotScore.isAcceptableOrUnknown(
              data['l_hot_score']!, _lHotScoreMeta));
    }
    if (data.containsKey('l_cold_reason')) {
      context.handle(
          _lColdReasonMeta,
          lColdReason.isAcceptableOrUnknown(
              data['l_cold_reason']!, _lColdReasonMeta));
    }
    if (data.containsKey('l_cold_score')) {
      context.handle(
          _lColdScoreMeta,
          lColdScore.isAcceptableOrUnknown(
              data['l_cold_score']!, _lColdScoreMeta));
    }
    if (data.containsKey('l_maybe_reason')) {
      context.handle(
          _lMaybeReasonMeta,
          lMaybeReason.isAcceptableOrUnknown(
              data['l_maybe_reason']!, _lMaybeReasonMeta));
    }
    if (data.containsKey('l_maybe_score')) {
      context.handle(
          _lMaybeScoreMeta,
          lMaybeScore.isAcceptableOrUnknown(
              data['l_maybe_score']!, _lMaybeScoreMeta));
    }
    if (data.containsKey('document_present')) {
      context.handle(
          _documentPresentMeta,
          documentPresent.isAcceptableOrUnknown(
              data['document_present']!, _documentPresentMeta));
    }
    if (data.containsKey('active')) {
      context.handle(_activeMeta,
          active.isAcceptableOrUnknown(data['active']!, _activeMeta));
    }
    if (data.containsKey('inactivated_by')) {
      context.handle(
          _inactivatedByMeta,
          inactivatedBy.isAcceptableOrUnknown(
              data['inactivated_by']!, _inactivatedByMeta));
    }
    if (data.containsKey('inactivated_time')) {
      context.handle(
          _inactivatedTimeMeta,
          inactivatedTime.isAcceptableOrUnknown(
              data['inactivated_time']!, _inactivatedTimeMeta));
    }
    if (data.containsKey('l_stage13_ls_id')) {
      context.handle(
          _lStage13LsIdMeta,
          lStage13LsId.isAcceptableOrUnknown(
              data['l_stage13_ls_id']!, _lStage13LsIdMeta));
    }
    if (data.containsKey('l_stage13_invitees')) {
      context.handle(
          _lStage13InviteesMeta,
          lStage13Invitees.isAcceptableOrUnknown(
              data['l_stage13_invitees']!, _lStage13InviteesMeta));
    }
    if (data.containsKey('l_stage13_meeting_time')) {
      context.handle(
          _lStage13MeetingTimeMeta,
          lStage13MeetingTime.isAcceptableOrUnknown(
              data['l_stage13_meeting_time']!, _lStage13MeetingTimeMeta));
    }
    if (data.containsKey('l_name_change_flag')) {
      context.handle(
          _lNameChangeFlagMeta,
          lNameChangeFlag.isAcceptableOrUnknown(
              data['l_name_change_flag']!, _lNameChangeFlagMeta));
    }
    if (data.containsKey('remark')) {
      context.handle(_remarkMeta,
          remark.isAcceptableOrUnknown(data['remark']!, _remarkMeta));
    }
    if (data.containsKey('remark_a_v')) {
      context.handle(_remarkAVMeta,
          remarkAV.isAcceptableOrUnknown(data['remark_a_v']!, _remarkAVMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {lId};
  @override
  LocationStatusModel map(Map<String, dynamic> data, {String? tablePrefix}) {
    return LocationStatusModel.fromData(data, attachedDatabase,
        prefix: tablePrefix != null ? '$tablePrefix.' : null);
  }

  @override
  $LocationStatusModelsTable createAlias(String alias) {
    return $LocationStatusModelsTable(attachedDatabase, alias);
  }
}

class LocationDetailModel extends DataClass
    implements Insertable<LocationDetailModel> {
  final String? ldId;
  final String? lId;
  final String? lAddr1;
  final String? lAddr2;
  final String? lLandmark;
  final String? lSubcity;
  final String? lCity;
  final String? lPincode;
  final String? lLat;
  final String? lLong;
  final String? lOtherDetails;
  final String? lPhoto;
  final String? lVideo;
  final String? lPercentage;
  final String? lPercentageAnalyser;
  final String? bRating1;
  final String? bRating2;
  final String? bRating3;
  final String? bRating4;
  final String? bRating5;
  final String? bRating6;
  final String? aRatingFrB;
  final String? aRatingFrL;
  final String? lFloorPlan;
  final String? lifeCycleFirstCut;
  final String? heatMapFile;
  final String? lifeCycleFinalCut;
  final String? analyserRating;
  final String? analyserVideo;
  final String? locationRating;
  final String? lifeCycleFinalCutBy;
  final String? lifeCycleFinalCutTime;
  final String? analyserRatingBy;
  final String? analyserRatingTime;
  final String? locationRatingBy;
  final String? locationRatingTime;
  final String? heatMapUpdatedBy;
  final String? heatMapUpdatedTime;
  LocationDetailModel(
      {this.ldId,
      this.lId,
      this.lAddr1,
      this.lAddr2,
      this.lLandmark,
      this.lSubcity,
      this.lCity,
      this.lPincode,
      this.lLat,
      this.lLong,
      this.lOtherDetails,
      this.lPhoto,
      this.lVideo,
      this.lPercentage,
      this.lPercentageAnalyser,
      this.bRating1,
      this.bRating2,
      this.bRating3,
      this.bRating4,
      this.bRating5,
      this.bRating6,
      this.aRatingFrB,
      this.aRatingFrL,
      this.lFloorPlan,
      this.lifeCycleFirstCut,
      this.heatMapFile,
      this.lifeCycleFinalCut,
      this.analyserRating,
      this.analyserVideo,
      this.locationRating,
      this.lifeCycleFinalCutBy,
      this.lifeCycleFinalCutTime,
      this.analyserRatingBy,
      this.analyserRatingTime,
      this.locationRatingBy,
      this.locationRatingTime,
      this.heatMapUpdatedBy,
      this.heatMapUpdatedTime});
  factory LocationDetailModel.fromData(
      Map<String, dynamic> data, GeneratedDatabase db,
      {String? prefix}) {
    final effectivePrefix = prefix ?? '';
    return LocationDetailModel(
      ldId: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}ld_id']),
      lId: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}l_id']),
      lAddr1: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}l_addr1']),
      lAddr2: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}l_addr2']),
      lLandmark: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}l_landmark']),
      lSubcity: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}l_subcity']),
      lCity: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}l_city']),
      lPincode: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}l_pincode']),
      lLat: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}l_lat']),
      lLong: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}l_long']),
      lOtherDetails: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}l_other_details']),
      lPhoto: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}l_photo']),
      lVideo: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}l_video']),
      lPercentage: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}l_percentage']),
      lPercentageAnalyser: const StringType().mapFromDatabaseResponse(
          data['${effectivePrefix}l_percentage_analyser']),
      bRating1: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}b_rating1']),
      bRating2: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}b_rating2']),
      bRating3: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}b_rating3']),
      bRating4: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}b_rating4']),
      bRating5: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}b_rating5']),
      bRating6: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}b_rating6']),
      aRatingFrB: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}a_rating_fr_b']),
      aRatingFrL: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}a_rating_fr_l']),
      lFloorPlan: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}l_floor_plan']),
      lifeCycleFirstCut: const StringType().mapFromDatabaseResponse(
          data['${effectivePrefix}life_cycle_first_cut']),
      heatMapFile: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}heat_map_file']),
      lifeCycleFinalCut: const StringType().mapFromDatabaseResponse(
          data['${effectivePrefix}life_cycle_final_cut']),
      analyserRating: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}analyser_rating']),
      analyserVideo: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}analyser_video']),
      locationRating: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}location_rating']),
      lifeCycleFinalCutBy: const StringType().mapFromDatabaseResponse(
          data['${effectivePrefix}life_cycle_final_cut_by']),
      lifeCycleFinalCutTime: const StringType().mapFromDatabaseResponse(
          data['${effectivePrefix}life_cycle_final_cut_time']),
      analyserRatingBy: const StringType().mapFromDatabaseResponse(
          data['${effectivePrefix}analyser_rating_by']),
      analyserRatingTime: const StringType().mapFromDatabaseResponse(
          data['${effectivePrefix}analyser_rating_time']),
      locationRatingBy: const StringType().mapFromDatabaseResponse(
          data['${effectivePrefix}location_rating_by']),
      locationRatingTime: const StringType().mapFromDatabaseResponse(
          data['${effectivePrefix}location_rating_time']),
      heatMapUpdatedBy: const StringType().mapFromDatabaseResponse(
          data['${effectivePrefix}heat_map_updated_by']),
      heatMapUpdatedTime: const StringType().mapFromDatabaseResponse(
          data['${effectivePrefix}heat_map_updated_time']),
    );
  }
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || ldId != null) {
      map['ld_id'] = Variable<String?>(ldId);
    }
    if (!nullToAbsent || lId != null) {
      map['l_id'] = Variable<String?>(lId);
    }
    if (!nullToAbsent || lAddr1 != null) {
      map['l_addr1'] = Variable<String?>(lAddr1);
    }
    if (!nullToAbsent || lAddr2 != null) {
      map['l_addr2'] = Variable<String?>(lAddr2);
    }
    if (!nullToAbsent || lLandmark != null) {
      map['l_landmark'] = Variable<String?>(lLandmark);
    }
    if (!nullToAbsent || lSubcity != null) {
      map['l_subcity'] = Variable<String?>(lSubcity);
    }
    if (!nullToAbsent || lCity != null) {
      map['l_city'] = Variable<String?>(lCity);
    }
    if (!nullToAbsent || lPincode != null) {
      map['l_pincode'] = Variable<String?>(lPincode);
    }
    if (!nullToAbsent || lLat != null) {
      map['l_lat'] = Variable<String?>(lLat);
    }
    if (!nullToAbsent || lLong != null) {
      map['l_long'] = Variable<String?>(lLong);
    }
    if (!nullToAbsent || lOtherDetails != null) {
      map['l_other_details'] = Variable<String?>(lOtherDetails);
    }
    if (!nullToAbsent || lPhoto != null) {
      map['l_photo'] = Variable<String?>(lPhoto);
    }
    if (!nullToAbsent || lVideo != null) {
      map['l_video'] = Variable<String?>(lVideo);
    }
    if (!nullToAbsent || lPercentage != null) {
      map['l_percentage'] = Variable<String?>(lPercentage);
    }
    if (!nullToAbsent || lPercentageAnalyser != null) {
      map['l_percentage_analyser'] = Variable<String?>(lPercentageAnalyser);
    }
    if (!nullToAbsent || bRating1 != null) {
      map['b_rating1'] = Variable<String?>(bRating1);
    }
    if (!nullToAbsent || bRating2 != null) {
      map['b_rating2'] = Variable<String?>(bRating2);
    }
    if (!nullToAbsent || bRating3 != null) {
      map['b_rating3'] = Variable<String?>(bRating3);
    }
    if (!nullToAbsent || bRating4 != null) {
      map['b_rating4'] = Variable<String?>(bRating4);
    }
    if (!nullToAbsent || bRating5 != null) {
      map['b_rating5'] = Variable<String?>(bRating5);
    }
    if (!nullToAbsent || bRating6 != null) {
      map['b_rating6'] = Variable<String?>(bRating6);
    }
    if (!nullToAbsent || aRatingFrB != null) {
      map['a_rating_fr_b'] = Variable<String?>(aRatingFrB);
    }
    if (!nullToAbsent || aRatingFrL != null) {
      map['a_rating_fr_l'] = Variable<String?>(aRatingFrL);
    }
    if (!nullToAbsent || lFloorPlan != null) {
      map['l_floor_plan'] = Variable<String?>(lFloorPlan);
    }
    if (!nullToAbsent || lifeCycleFirstCut != null) {
      map['life_cycle_first_cut'] = Variable<String?>(lifeCycleFirstCut);
    }
    if (!nullToAbsent || heatMapFile != null) {
      map['heat_map_file'] = Variable<String?>(heatMapFile);
    }
    if (!nullToAbsent || lifeCycleFinalCut != null) {
      map['life_cycle_final_cut'] = Variable<String?>(lifeCycleFinalCut);
    }
    if (!nullToAbsent || analyserRating != null) {
      map['analyser_rating'] = Variable<String?>(analyserRating);
    }
    if (!nullToAbsent || analyserVideo != null) {
      map['analyser_video'] = Variable<String?>(analyserVideo);
    }
    if (!nullToAbsent || locationRating != null) {
      map['location_rating'] = Variable<String?>(locationRating);
    }
    if (!nullToAbsent || lifeCycleFinalCutBy != null) {
      map['life_cycle_final_cut_by'] = Variable<String?>(lifeCycleFinalCutBy);
    }
    if (!nullToAbsent || lifeCycleFinalCutTime != null) {
      map['life_cycle_final_cut_time'] =
          Variable<String?>(lifeCycleFinalCutTime);
    }
    if (!nullToAbsent || analyserRatingBy != null) {
      map['analyser_rating_by'] = Variable<String?>(analyserRatingBy);
    }
    if (!nullToAbsent || analyserRatingTime != null) {
      map['analyser_rating_time'] = Variable<String?>(analyserRatingTime);
    }
    if (!nullToAbsent || locationRatingBy != null) {
      map['location_rating_by'] = Variable<String?>(locationRatingBy);
    }
    if (!nullToAbsent || locationRatingTime != null) {
      map['location_rating_time'] = Variable<String?>(locationRatingTime);
    }
    if (!nullToAbsent || heatMapUpdatedBy != null) {
      map['heat_map_updated_by'] = Variable<String?>(heatMapUpdatedBy);
    }
    if (!nullToAbsent || heatMapUpdatedTime != null) {
      map['heat_map_updated_time'] = Variable<String?>(heatMapUpdatedTime);
    }
    return map;
  }

  LocationDetailModelsCompanion toCompanion(bool nullToAbsent) {
    return LocationDetailModelsCompanion(
      ldId: ldId == null && nullToAbsent ? const Value.absent() : Value(ldId),
      lId: lId == null && nullToAbsent ? const Value.absent() : Value(lId),
      lAddr1:
          lAddr1 == null && nullToAbsent ? const Value.absent() : Value(lAddr1),
      lAddr2:
          lAddr2 == null && nullToAbsent ? const Value.absent() : Value(lAddr2),
      lLandmark: lLandmark == null && nullToAbsent
          ? const Value.absent()
          : Value(lLandmark),
      lSubcity: lSubcity == null && nullToAbsent
          ? const Value.absent()
          : Value(lSubcity),
      lCity:
          lCity == null && nullToAbsent ? const Value.absent() : Value(lCity),
      lPincode: lPincode == null && nullToAbsent
          ? const Value.absent()
          : Value(lPincode),
      lLat: lLat == null && nullToAbsent ? const Value.absent() : Value(lLat),
      lLong:
          lLong == null && nullToAbsent ? const Value.absent() : Value(lLong),
      lOtherDetails: lOtherDetails == null && nullToAbsent
          ? const Value.absent()
          : Value(lOtherDetails),
      lPhoto:
          lPhoto == null && nullToAbsent ? const Value.absent() : Value(lPhoto),
      lVideo:
          lVideo == null && nullToAbsent ? const Value.absent() : Value(lVideo),
      lPercentage: lPercentage == null && nullToAbsent
          ? const Value.absent()
          : Value(lPercentage),
      lPercentageAnalyser: lPercentageAnalyser == null && nullToAbsent
          ? const Value.absent()
          : Value(lPercentageAnalyser),
      bRating1: bRating1 == null && nullToAbsent
          ? const Value.absent()
          : Value(bRating1),
      bRating2: bRating2 == null && nullToAbsent
          ? const Value.absent()
          : Value(bRating2),
      bRating3: bRating3 == null && nullToAbsent
          ? const Value.absent()
          : Value(bRating3),
      bRating4: bRating4 == null && nullToAbsent
          ? const Value.absent()
          : Value(bRating4),
      bRating5: bRating5 == null && nullToAbsent
          ? const Value.absent()
          : Value(bRating5),
      bRating6: bRating6 == null && nullToAbsent
          ? const Value.absent()
          : Value(bRating6),
      aRatingFrB: aRatingFrB == null && nullToAbsent
          ? const Value.absent()
          : Value(aRatingFrB),
      aRatingFrL: aRatingFrL == null && nullToAbsent
          ? const Value.absent()
          : Value(aRatingFrL),
      lFloorPlan: lFloorPlan == null && nullToAbsent
          ? const Value.absent()
          : Value(lFloorPlan),
      lifeCycleFirstCut: lifeCycleFirstCut == null && nullToAbsent
          ? const Value.absent()
          : Value(lifeCycleFirstCut),
      heatMapFile: heatMapFile == null && nullToAbsent
          ? const Value.absent()
          : Value(heatMapFile),
      lifeCycleFinalCut: lifeCycleFinalCut == null && nullToAbsent
          ? const Value.absent()
          : Value(lifeCycleFinalCut),
      analyserRating: analyserRating == null && nullToAbsent
          ? const Value.absent()
          : Value(analyserRating),
      analyserVideo: analyserVideo == null && nullToAbsent
          ? const Value.absent()
          : Value(analyserVideo),
      locationRating: locationRating == null && nullToAbsent
          ? const Value.absent()
          : Value(locationRating),
      lifeCycleFinalCutBy: lifeCycleFinalCutBy == null && nullToAbsent
          ? const Value.absent()
          : Value(lifeCycleFinalCutBy),
      lifeCycleFinalCutTime: lifeCycleFinalCutTime == null && nullToAbsent
          ? const Value.absent()
          : Value(lifeCycleFinalCutTime),
      analyserRatingBy: analyserRatingBy == null && nullToAbsent
          ? const Value.absent()
          : Value(analyserRatingBy),
      analyserRatingTime: analyserRatingTime == null && nullToAbsent
          ? const Value.absent()
          : Value(analyserRatingTime),
      locationRatingBy: locationRatingBy == null && nullToAbsent
          ? const Value.absent()
          : Value(locationRatingBy),
      locationRatingTime: locationRatingTime == null && nullToAbsent
          ? const Value.absent()
          : Value(locationRatingTime),
      heatMapUpdatedBy: heatMapUpdatedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(heatMapUpdatedBy),
      heatMapUpdatedTime: heatMapUpdatedTime == null && nullToAbsent
          ? const Value.absent()
          : Value(heatMapUpdatedTime),
    );
  }

  factory LocationDetailModel.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= moorRuntimeOptions.defaultSerializer;
    return LocationDetailModel(
      ldId: serializer.fromJson<String?>(json['ldId']),
      lId: serializer.fromJson<String?>(json['lId']),
      lAddr1: serializer.fromJson<String?>(json['lAddr1']),
      lAddr2: serializer.fromJson<String?>(json['lAddr2']),
      lLandmark: serializer.fromJson<String?>(json['lLandmark']),
      lSubcity: serializer.fromJson<String?>(json['lSubcity']),
      lCity: serializer.fromJson<String?>(json['lCity']),
      lPincode: serializer.fromJson<String?>(json['lPincode']),
      lLat: serializer.fromJson<String?>(json['lLat']),
      lLong: serializer.fromJson<String?>(json['lLong']),
      lOtherDetails: serializer.fromJson<String?>(json['lOtherDetails']),
      lPhoto: serializer.fromJson<String?>(json['lPhoto']),
      lVideo: serializer.fromJson<String?>(json['lVideo']),
      lPercentage: serializer.fromJson<String?>(json['lPercentage']),
      lPercentageAnalyser:
          serializer.fromJson<String?>(json['lPercentageAnalyser']),
      bRating1: serializer.fromJson<String?>(json['bRating1']),
      bRating2: serializer.fromJson<String?>(json['bRating2']),
      bRating3: serializer.fromJson<String?>(json['bRating3']),
      bRating4: serializer.fromJson<String?>(json['bRating4']),
      bRating5: serializer.fromJson<String?>(json['bRating5']),
      bRating6: serializer.fromJson<String?>(json['bRating6']),
      aRatingFrB: serializer.fromJson<String?>(json['aRatingFrB']),
      aRatingFrL: serializer.fromJson<String?>(json['aRatingFrL']),
      lFloorPlan: serializer.fromJson<String?>(json['lFloorPlan']),
      lifeCycleFirstCut:
          serializer.fromJson<String?>(json['lifeCycleFirstCut']),
      heatMapFile: serializer.fromJson<String?>(json['heatMapFile']),
      lifeCycleFinalCut:
          serializer.fromJson<String?>(json['lifeCycleFinalCut']),
      analyserRating: serializer.fromJson<String?>(json['analyserRating']),
      analyserVideo: serializer.fromJson<String?>(json['analyserVideo']),
      locationRating: serializer.fromJson<String?>(json['locationRating']),
      lifeCycleFinalCutBy:
          serializer.fromJson<String?>(json['lifeCycleFinalCutBy']),
      lifeCycleFinalCutTime:
          serializer.fromJson<String?>(json['lifeCycleFinalCutTime']),
      analyserRatingBy: serializer.fromJson<String?>(json['analyserRatingBy']),
      analyserRatingTime:
          serializer.fromJson<String?>(json['analyserRatingTime']),
      locationRatingBy: serializer.fromJson<String?>(json['locationRatingBy']),
      locationRatingTime:
          serializer.fromJson<String?>(json['locationRatingTime']),
      heatMapUpdatedBy: serializer.fromJson<String?>(json['heatMapUpdatedBy']),
      heatMapUpdatedTime:
          serializer.fromJson<String?>(json['heatMapUpdatedTime']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= moorRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'ldId': serializer.toJson<String?>(ldId),
      'lId': serializer.toJson<String?>(lId),
      'lAddr1': serializer.toJson<String?>(lAddr1),
      'lAddr2': serializer.toJson<String?>(lAddr2),
      'lLandmark': serializer.toJson<String?>(lLandmark),
      'lSubcity': serializer.toJson<String?>(lSubcity),
      'lCity': serializer.toJson<String?>(lCity),
      'lPincode': serializer.toJson<String?>(lPincode),
      'lLat': serializer.toJson<String?>(lLat),
      'lLong': serializer.toJson<String?>(lLong),
      'lOtherDetails': serializer.toJson<String?>(lOtherDetails),
      'lPhoto': serializer.toJson<String?>(lPhoto),
      'lVideo': serializer.toJson<String?>(lVideo),
      'lPercentage': serializer.toJson<String?>(lPercentage),
      'lPercentageAnalyser': serializer.toJson<String?>(lPercentageAnalyser),
      'bRating1': serializer.toJson<String?>(bRating1),
      'bRating2': serializer.toJson<String?>(bRating2),
      'bRating3': serializer.toJson<String?>(bRating3),
      'bRating4': serializer.toJson<String?>(bRating4),
      'bRating5': serializer.toJson<String?>(bRating5),
      'bRating6': serializer.toJson<String?>(bRating6),
      'aRatingFrB': serializer.toJson<String?>(aRatingFrB),
      'aRatingFrL': serializer.toJson<String?>(aRatingFrL),
      'lFloorPlan': serializer.toJson<String?>(lFloorPlan),
      'lifeCycleFirstCut': serializer.toJson<String?>(lifeCycleFirstCut),
      'heatMapFile': serializer.toJson<String?>(heatMapFile),
      'lifeCycleFinalCut': serializer.toJson<String?>(lifeCycleFinalCut),
      'analyserRating': serializer.toJson<String?>(analyserRating),
      'analyserVideo': serializer.toJson<String?>(analyserVideo),
      'locationRating': serializer.toJson<String?>(locationRating),
      'lifeCycleFinalCutBy': serializer.toJson<String?>(lifeCycleFinalCutBy),
      'lifeCycleFinalCutTime':
          serializer.toJson<String?>(lifeCycleFinalCutTime),
      'analyserRatingBy': serializer.toJson<String?>(analyserRatingBy),
      'analyserRatingTime': serializer.toJson<String?>(analyserRatingTime),
      'locationRatingBy': serializer.toJson<String?>(locationRatingBy),
      'locationRatingTime': serializer.toJson<String?>(locationRatingTime),
      'heatMapUpdatedBy': serializer.toJson<String?>(heatMapUpdatedBy),
      'heatMapUpdatedTime': serializer.toJson<String?>(heatMapUpdatedTime),
    };
  }

  LocationDetailModel copyWith(
          {String? ldId,
          String? lId,
          String? lAddr1,
          String? lAddr2,
          String? lLandmark,
          String? lSubcity,
          String? lCity,
          String? lPincode,
          String? lLat,
          String? lLong,
          String? lOtherDetails,
          String? lPhoto,
          String? lVideo,
          String? lPercentage,
          String? lPercentageAnalyser,
          String? bRating1,
          String? bRating2,
          String? bRating3,
          String? bRating4,
          String? bRating5,
          String? bRating6,
          String? aRatingFrB,
          String? aRatingFrL,
          String? lFloorPlan,
          String? lifeCycleFirstCut,
          String? heatMapFile,
          String? lifeCycleFinalCut,
          String? analyserRating,
          String? analyserVideo,
          String? locationRating,
          String? lifeCycleFinalCutBy,
          String? lifeCycleFinalCutTime,
          String? analyserRatingBy,
          String? analyserRatingTime,
          String? locationRatingBy,
          String? locationRatingTime,
          String? heatMapUpdatedBy,
          String? heatMapUpdatedTime}) =>
      LocationDetailModel(
        ldId: ldId ?? this.ldId,
        lId: lId ?? this.lId,
        lAddr1: lAddr1 ?? this.lAddr1,
        lAddr2: lAddr2 ?? this.lAddr2,
        lLandmark: lLandmark ?? this.lLandmark,
        lSubcity: lSubcity ?? this.lSubcity,
        lCity: lCity ?? this.lCity,
        lPincode: lPincode ?? this.lPincode,
        lLat: lLat ?? this.lLat,
        lLong: lLong ?? this.lLong,
        lOtherDetails: lOtherDetails ?? this.lOtherDetails,
        lPhoto: lPhoto ?? this.lPhoto,
        lVideo: lVideo ?? this.lVideo,
        lPercentage: lPercentage ?? this.lPercentage,
        lPercentageAnalyser: lPercentageAnalyser ?? this.lPercentageAnalyser,
        bRating1: bRating1 ?? this.bRating1,
        bRating2: bRating2 ?? this.bRating2,
        bRating3: bRating3 ?? this.bRating3,
        bRating4: bRating4 ?? this.bRating4,
        bRating5: bRating5 ?? this.bRating5,
        bRating6: bRating6 ?? this.bRating6,
        aRatingFrB: aRatingFrB ?? this.aRatingFrB,
        aRatingFrL: aRatingFrL ?? this.aRatingFrL,
        lFloorPlan: lFloorPlan ?? this.lFloorPlan,
        lifeCycleFirstCut: lifeCycleFirstCut ?? this.lifeCycleFirstCut,
        heatMapFile: heatMapFile ?? this.heatMapFile,
        lifeCycleFinalCut: lifeCycleFinalCut ?? this.lifeCycleFinalCut,
        analyserRating: analyserRating ?? this.analyserRating,
        analyserVideo: analyserVideo ?? this.analyserVideo,
        locationRating: locationRating ?? this.locationRating,
        lifeCycleFinalCutBy: lifeCycleFinalCutBy ?? this.lifeCycleFinalCutBy,
        lifeCycleFinalCutTime:
            lifeCycleFinalCutTime ?? this.lifeCycleFinalCutTime,
        analyserRatingBy: analyserRatingBy ?? this.analyserRatingBy,
        analyserRatingTime: analyserRatingTime ?? this.analyserRatingTime,
        locationRatingBy: locationRatingBy ?? this.locationRatingBy,
        locationRatingTime: locationRatingTime ?? this.locationRatingTime,
        heatMapUpdatedBy: heatMapUpdatedBy ?? this.heatMapUpdatedBy,
        heatMapUpdatedTime: heatMapUpdatedTime ?? this.heatMapUpdatedTime,
      );
  @override
  String toString() {
    return (StringBuffer('LocationDetailModel(')
          ..write('ldId: $ldId, ')
          ..write('lId: $lId, ')
          ..write('lAddr1: $lAddr1, ')
          ..write('lAddr2: $lAddr2, ')
          ..write('lLandmark: $lLandmark, ')
          ..write('lSubcity: $lSubcity, ')
          ..write('lCity: $lCity, ')
          ..write('lPincode: $lPincode, ')
          ..write('lLat: $lLat, ')
          ..write('lLong: $lLong, ')
          ..write('lOtherDetails: $lOtherDetails, ')
          ..write('lPhoto: $lPhoto, ')
          ..write('lVideo: $lVideo, ')
          ..write('lPercentage: $lPercentage, ')
          ..write('lPercentageAnalyser: $lPercentageAnalyser, ')
          ..write('bRating1: $bRating1, ')
          ..write('bRating2: $bRating2, ')
          ..write('bRating3: $bRating3, ')
          ..write('bRating4: $bRating4, ')
          ..write('bRating5: $bRating5, ')
          ..write('bRating6: $bRating6, ')
          ..write('aRatingFrB: $aRatingFrB, ')
          ..write('aRatingFrL: $aRatingFrL, ')
          ..write('lFloorPlan: $lFloorPlan, ')
          ..write('lifeCycleFirstCut: $lifeCycleFirstCut, ')
          ..write('heatMapFile: $heatMapFile, ')
          ..write('lifeCycleFinalCut: $lifeCycleFinalCut, ')
          ..write('analyserRating: $analyserRating, ')
          ..write('analyserVideo: $analyserVideo, ')
          ..write('locationRating: $locationRating, ')
          ..write('lifeCycleFinalCutBy: $lifeCycleFinalCutBy, ')
          ..write('lifeCycleFinalCutTime: $lifeCycleFinalCutTime, ')
          ..write('analyserRatingBy: $analyserRatingBy, ')
          ..write('analyserRatingTime: $analyserRatingTime, ')
          ..write('locationRatingBy: $locationRatingBy, ')
          ..write('locationRatingTime: $locationRatingTime, ')
          ..write('heatMapUpdatedBy: $heatMapUpdatedBy, ')
          ..write('heatMapUpdatedTime: $heatMapUpdatedTime')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
        ldId,
        lId,
        lAddr1,
        lAddr2,
        lLandmark,
        lSubcity,
        lCity,
        lPincode,
        lLat,
        lLong,
        lOtherDetails,
        lPhoto,
        lVideo,
        lPercentage,
        lPercentageAnalyser,
        bRating1,
        bRating2,
        bRating3,
        bRating4,
        bRating5,
        bRating6,
        aRatingFrB,
        aRatingFrL,
        lFloorPlan,
        lifeCycleFirstCut,
        heatMapFile,
        lifeCycleFinalCut,
        analyserRating,
        analyserVideo,
        locationRating,
        lifeCycleFinalCutBy,
        lifeCycleFinalCutTime,
        analyserRatingBy,
        analyserRatingTime,
        locationRatingBy,
        locationRatingTime,
        heatMapUpdatedBy,
        heatMapUpdatedTime
      ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocationDetailModel &&
          other.ldId == this.ldId &&
          other.lId == this.lId &&
          other.lAddr1 == this.lAddr1 &&
          other.lAddr2 == this.lAddr2 &&
          other.lLandmark == this.lLandmark &&
          other.lSubcity == this.lSubcity &&
          other.lCity == this.lCity &&
          other.lPincode == this.lPincode &&
          other.lLat == this.lLat &&
          other.lLong == this.lLong &&
          other.lOtherDetails == this.lOtherDetails &&
          other.lPhoto == this.lPhoto &&
          other.lVideo == this.lVideo &&
          other.lPercentage == this.lPercentage &&
          other.lPercentageAnalyser == this.lPercentageAnalyser &&
          other.bRating1 == this.bRating1 &&
          other.bRating2 == this.bRating2 &&
          other.bRating3 == this.bRating3 &&
          other.bRating4 == this.bRating4 &&
          other.bRating5 == this.bRating5 &&
          other.bRating6 == this.bRating6 &&
          other.aRatingFrB == this.aRatingFrB &&
          other.aRatingFrL == this.aRatingFrL &&
          other.lFloorPlan == this.lFloorPlan &&
          other.lifeCycleFirstCut == this.lifeCycleFirstCut &&
          other.heatMapFile == this.heatMapFile &&
          other.lifeCycleFinalCut == this.lifeCycleFinalCut &&
          other.analyserRating == this.analyserRating &&
          other.analyserVideo == this.analyserVideo &&
          other.locationRating == this.locationRating &&
          other.lifeCycleFinalCutBy == this.lifeCycleFinalCutBy &&
          other.lifeCycleFinalCutTime == this.lifeCycleFinalCutTime &&
          other.analyserRatingBy == this.analyserRatingBy &&
          other.analyserRatingTime == this.analyserRatingTime &&
          other.locationRatingBy == this.locationRatingBy &&
          other.locationRatingTime == this.locationRatingTime &&
          other.heatMapUpdatedBy == this.heatMapUpdatedBy &&
          other.heatMapUpdatedTime == this.heatMapUpdatedTime);
}

class LocationDetailModelsCompanion
    extends UpdateCompanion<LocationDetailModel> {
  final Value<String?> ldId;
  final Value<String?> lId;
  final Value<String?> lAddr1;
  final Value<String?> lAddr2;
  final Value<String?> lLandmark;
  final Value<String?> lSubcity;
  final Value<String?> lCity;
  final Value<String?> lPincode;
  final Value<String?> lLat;
  final Value<String?> lLong;
  final Value<String?> lOtherDetails;
  final Value<String?> lPhoto;
  final Value<String?> lVideo;
  final Value<String?> lPercentage;
  final Value<String?> lPercentageAnalyser;
  final Value<String?> bRating1;
  final Value<String?> bRating2;
  final Value<String?> bRating3;
  final Value<String?> bRating4;
  final Value<String?> bRating5;
  final Value<String?> bRating6;
  final Value<String?> aRatingFrB;
  final Value<String?> aRatingFrL;
  final Value<String?> lFloorPlan;
  final Value<String?> lifeCycleFirstCut;
  final Value<String?> heatMapFile;
  final Value<String?> lifeCycleFinalCut;
  final Value<String?> analyserRating;
  final Value<String?> analyserVideo;
  final Value<String?> locationRating;
  final Value<String?> lifeCycleFinalCutBy;
  final Value<String?> lifeCycleFinalCutTime;
  final Value<String?> analyserRatingBy;
  final Value<String?> analyserRatingTime;
  final Value<String?> locationRatingBy;
  final Value<String?> locationRatingTime;
  final Value<String?> heatMapUpdatedBy;
  final Value<String?> heatMapUpdatedTime;
  const LocationDetailModelsCompanion({
    this.ldId = const Value.absent(),
    this.lId = const Value.absent(),
    this.lAddr1 = const Value.absent(),
    this.lAddr2 = const Value.absent(),
    this.lLandmark = const Value.absent(),
    this.lSubcity = const Value.absent(),
    this.lCity = const Value.absent(),
    this.lPincode = const Value.absent(),
    this.lLat = const Value.absent(),
    this.lLong = const Value.absent(),
    this.lOtherDetails = const Value.absent(),
    this.lPhoto = const Value.absent(),
    this.lVideo = const Value.absent(),
    this.lPercentage = const Value.absent(),
    this.lPercentageAnalyser = const Value.absent(),
    this.bRating1 = const Value.absent(),
    this.bRating2 = const Value.absent(),
    this.bRating3 = const Value.absent(),
    this.bRating4 = const Value.absent(),
    this.bRating5 = const Value.absent(),
    this.bRating6 = const Value.absent(),
    this.aRatingFrB = const Value.absent(),
    this.aRatingFrL = const Value.absent(),
    this.lFloorPlan = const Value.absent(),
    this.lifeCycleFirstCut = const Value.absent(),
    this.heatMapFile = const Value.absent(),
    this.lifeCycleFinalCut = const Value.absent(),
    this.analyserRating = const Value.absent(),
    this.analyserVideo = const Value.absent(),
    this.locationRating = const Value.absent(),
    this.lifeCycleFinalCutBy = const Value.absent(),
    this.lifeCycleFinalCutTime = const Value.absent(),
    this.analyserRatingBy = const Value.absent(),
    this.analyserRatingTime = const Value.absent(),
    this.locationRatingBy = const Value.absent(),
    this.locationRatingTime = const Value.absent(),
    this.heatMapUpdatedBy = const Value.absent(),
    this.heatMapUpdatedTime = const Value.absent(),
  });
  LocationDetailModelsCompanion.insert({
    this.ldId = const Value.absent(),
    this.lId = const Value.absent(),
    this.lAddr1 = const Value.absent(),
    this.lAddr2 = const Value.absent(),
    this.lLandmark = const Value.absent(),
    this.lSubcity = const Value.absent(),
    this.lCity = const Value.absent(),
    this.lPincode = const Value.absent(),
    this.lLat = const Value.absent(),
    this.lLong = const Value.absent(),
    this.lOtherDetails = const Value.absent(),
    this.lPhoto = const Value.absent(),
    this.lVideo = const Value.absent(),
    this.lPercentage = const Value.absent(),
    this.lPercentageAnalyser = const Value.absent(),
    this.bRating1 = const Value.absent(),
    this.bRating2 = const Value.absent(),
    this.bRating3 = const Value.absent(),
    this.bRating4 = const Value.absent(),
    this.bRating5 = const Value.absent(),
    this.bRating6 = const Value.absent(),
    this.aRatingFrB = const Value.absent(),
    this.aRatingFrL = const Value.absent(),
    this.lFloorPlan = const Value.absent(),
    this.lifeCycleFirstCut = const Value.absent(),
    this.heatMapFile = const Value.absent(),
    this.lifeCycleFinalCut = const Value.absent(),
    this.analyserRating = const Value.absent(),
    this.analyserVideo = const Value.absent(),
    this.locationRating = const Value.absent(),
    this.lifeCycleFinalCutBy = const Value.absent(),
    this.lifeCycleFinalCutTime = const Value.absent(),
    this.analyserRatingBy = const Value.absent(),
    this.analyserRatingTime = const Value.absent(),
    this.locationRatingBy = const Value.absent(),
    this.locationRatingTime = const Value.absent(),
    this.heatMapUpdatedBy = const Value.absent(),
    this.heatMapUpdatedTime = const Value.absent(),
  });
  static Insertable<LocationDetailModel> custom({
    Expression<String?>? ldId,
    Expression<String?>? lId,
    Expression<String?>? lAddr1,
    Expression<String?>? lAddr2,
    Expression<String?>? lLandmark,
    Expression<String?>? lSubcity,
    Expression<String?>? lCity,
    Expression<String?>? lPincode,
    Expression<String?>? lLat,
    Expression<String?>? lLong,
    Expression<String?>? lOtherDetails,
    Expression<String?>? lPhoto,
    Expression<String?>? lVideo,
    Expression<String?>? lPercentage,
    Expression<String?>? lPercentageAnalyser,
    Expression<String?>? bRating1,
    Expression<String?>? bRating2,
    Expression<String?>? bRating3,
    Expression<String?>? bRating4,
    Expression<String?>? bRating5,
    Expression<String?>? bRating6,
    Expression<String?>? aRatingFrB,
    Expression<String?>? aRatingFrL,
    Expression<String?>? lFloorPlan,
    Expression<String?>? lifeCycleFirstCut,
    Expression<String?>? heatMapFile,
    Expression<String?>? lifeCycleFinalCut,
    Expression<String?>? analyserRating,
    Expression<String?>? analyserVideo,
    Expression<String?>? locationRating,
    Expression<String?>? lifeCycleFinalCutBy,
    Expression<String?>? lifeCycleFinalCutTime,
    Expression<String?>? analyserRatingBy,
    Expression<String?>? analyserRatingTime,
    Expression<String?>? locationRatingBy,
    Expression<String?>? locationRatingTime,
    Expression<String?>? heatMapUpdatedBy,
    Expression<String?>? heatMapUpdatedTime,
  }) {
    return RawValuesInsertable({
      if (ldId != null) 'ld_id': ldId,
      if (lId != null) 'l_id': lId,
      if (lAddr1 != null) 'l_addr1': lAddr1,
      if (lAddr2 != null) 'l_addr2': lAddr2,
      if (lLandmark != null) 'l_landmark': lLandmark,
      if (lSubcity != null) 'l_subcity': lSubcity,
      if (lCity != null) 'l_city': lCity,
      if (lPincode != null) 'l_pincode': lPincode,
      if (lLat != null) 'l_lat': lLat,
      if (lLong != null) 'l_long': lLong,
      if (lOtherDetails != null) 'l_other_details': lOtherDetails,
      if (lPhoto != null) 'l_photo': lPhoto,
      if (lVideo != null) 'l_video': lVideo,
      if (lPercentage != null) 'l_percentage': lPercentage,
      if (lPercentageAnalyser != null)
        'l_percentage_analyser': lPercentageAnalyser,
      if (bRating1 != null) 'b_rating1': bRating1,
      if (bRating2 != null) 'b_rating2': bRating2,
      if (bRating3 != null) 'b_rating3': bRating3,
      if (bRating4 != null) 'b_rating4': bRating4,
      if (bRating5 != null) 'b_rating5': bRating5,
      if (bRating6 != null) 'b_rating6': bRating6,
      if (aRatingFrB != null) 'a_rating_fr_b': aRatingFrB,
      if (aRatingFrL != null) 'a_rating_fr_l': aRatingFrL,
      if (lFloorPlan != null) 'l_floor_plan': lFloorPlan,
      if (lifeCycleFirstCut != null) 'life_cycle_first_cut': lifeCycleFirstCut,
      if (heatMapFile != null) 'heat_map_file': heatMapFile,
      if (lifeCycleFinalCut != null) 'life_cycle_final_cut': lifeCycleFinalCut,
      if (analyserRating != null) 'analyser_rating': analyserRating,
      if (analyserVideo != null) 'analyser_video': analyserVideo,
      if (locationRating != null) 'location_rating': locationRating,
      if (lifeCycleFinalCutBy != null)
        'life_cycle_final_cut_by': lifeCycleFinalCutBy,
      if (lifeCycleFinalCutTime != null)
        'life_cycle_final_cut_time': lifeCycleFinalCutTime,
      if (analyserRatingBy != null) 'analyser_rating_by': analyserRatingBy,
      if (analyserRatingTime != null)
        'analyser_rating_time': analyserRatingTime,
      if (locationRatingBy != null) 'location_rating_by': locationRatingBy,
      if (locationRatingTime != null)
        'location_rating_time': locationRatingTime,
      if (heatMapUpdatedBy != null) 'heat_map_updated_by': heatMapUpdatedBy,
      if (heatMapUpdatedTime != null)
        'heat_map_updated_time': heatMapUpdatedTime,
    });
  }

  LocationDetailModelsCompanion copyWith(
      {Value<String?>? ldId,
      Value<String?>? lId,
      Value<String?>? lAddr1,
      Value<String?>? lAddr2,
      Value<String?>? lLandmark,
      Value<String?>? lSubcity,
      Value<String?>? lCity,
      Value<String?>? lPincode,
      Value<String?>? lLat,
      Value<String?>? lLong,
      Value<String?>? lOtherDetails,
      Value<String?>? lPhoto,
      Value<String?>? lVideo,
      Value<String?>? lPercentage,
      Value<String?>? lPercentageAnalyser,
      Value<String?>? bRating1,
      Value<String?>? bRating2,
      Value<String?>? bRating3,
      Value<String?>? bRating4,
      Value<String?>? bRating5,
      Value<String?>? bRating6,
      Value<String?>? aRatingFrB,
      Value<String?>? aRatingFrL,
      Value<String?>? lFloorPlan,
      Value<String?>? lifeCycleFirstCut,
      Value<String?>? heatMapFile,
      Value<String?>? lifeCycleFinalCut,
      Value<String?>? analyserRating,
      Value<String?>? analyserVideo,
      Value<String?>? locationRating,
      Value<String?>? lifeCycleFinalCutBy,
      Value<String?>? lifeCycleFinalCutTime,
      Value<String?>? analyserRatingBy,
      Value<String?>? analyserRatingTime,
      Value<String?>? locationRatingBy,
      Value<String?>? locationRatingTime,
      Value<String?>? heatMapUpdatedBy,
      Value<String?>? heatMapUpdatedTime}) {
    return LocationDetailModelsCompanion(
      ldId: ldId ?? this.ldId,
      lId: lId ?? this.lId,
      lAddr1: lAddr1 ?? this.lAddr1,
      lAddr2: lAddr2 ?? this.lAddr2,
      lLandmark: lLandmark ?? this.lLandmark,
      lSubcity: lSubcity ?? this.lSubcity,
      lCity: lCity ?? this.lCity,
      lPincode: lPincode ?? this.lPincode,
      lLat: lLat ?? this.lLat,
      lLong: lLong ?? this.lLong,
      lOtherDetails: lOtherDetails ?? this.lOtherDetails,
      lPhoto: lPhoto ?? this.lPhoto,
      lVideo: lVideo ?? this.lVideo,
      lPercentage: lPercentage ?? this.lPercentage,
      lPercentageAnalyser: lPercentageAnalyser ?? this.lPercentageAnalyser,
      bRating1: bRating1 ?? this.bRating1,
      bRating2: bRating2 ?? this.bRating2,
      bRating3: bRating3 ?? this.bRating3,
      bRating4: bRating4 ?? this.bRating4,
      bRating5: bRating5 ?? this.bRating5,
      bRating6: bRating6 ?? this.bRating6,
      aRatingFrB: aRatingFrB ?? this.aRatingFrB,
      aRatingFrL: aRatingFrL ?? this.aRatingFrL,
      lFloorPlan: lFloorPlan ?? this.lFloorPlan,
      lifeCycleFirstCut: lifeCycleFirstCut ?? this.lifeCycleFirstCut,
      heatMapFile: heatMapFile ?? this.heatMapFile,
      lifeCycleFinalCut: lifeCycleFinalCut ?? this.lifeCycleFinalCut,
      analyserRating: analyserRating ?? this.analyserRating,
      analyserVideo: analyserVideo ?? this.analyserVideo,
      locationRating: locationRating ?? this.locationRating,
      lifeCycleFinalCutBy: lifeCycleFinalCutBy ?? this.lifeCycleFinalCutBy,
      lifeCycleFinalCutTime:
          lifeCycleFinalCutTime ?? this.lifeCycleFinalCutTime,
      analyserRatingBy: analyserRatingBy ?? this.analyserRatingBy,
      analyserRatingTime: analyserRatingTime ?? this.analyserRatingTime,
      locationRatingBy: locationRatingBy ?? this.locationRatingBy,
      locationRatingTime: locationRatingTime ?? this.locationRatingTime,
      heatMapUpdatedBy: heatMapUpdatedBy ?? this.heatMapUpdatedBy,
      heatMapUpdatedTime: heatMapUpdatedTime ?? this.heatMapUpdatedTime,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (ldId.present) {
      map['ld_id'] = Variable<String?>(ldId.value);
    }
    if (lId.present) {
      map['l_id'] = Variable<String?>(lId.value);
    }
    if (lAddr1.present) {
      map['l_addr1'] = Variable<String?>(lAddr1.value);
    }
    if (lAddr2.present) {
      map['l_addr2'] = Variable<String?>(lAddr2.value);
    }
    if (lLandmark.present) {
      map['l_landmark'] = Variable<String?>(lLandmark.value);
    }
    if (lSubcity.present) {
      map['l_subcity'] = Variable<String?>(lSubcity.value);
    }
    if (lCity.present) {
      map['l_city'] = Variable<String?>(lCity.value);
    }
    if (lPincode.present) {
      map['l_pincode'] = Variable<String?>(lPincode.value);
    }
    if (lLat.present) {
      map['l_lat'] = Variable<String?>(lLat.value);
    }
    if (lLong.present) {
      map['l_long'] = Variable<String?>(lLong.value);
    }
    if (lOtherDetails.present) {
      map['l_other_details'] = Variable<String?>(lOtherDetails.value);
    }
    if (lPhoto.present) {
      map['l_photo'] = Variable<String?>(lPhoto.value);
    }
    if (lVideo.present) {
      map['l_video'] = Variable<String?>(lVideo.value);
    }
    if (lPercentage.present) {
      map['l_percentage'] = Variable<String?>(lPercentage.value);
    }
    if (lPercentageAnalyser.present) {
      map['l_percentage_analyser'] =
          Variable<String?>(lPercentageAnalyser.value);
    }
    if (bRating1.present) {
      map['b_rating1'] = Variable<String?>(bRating1.value);
    }
    if (bRating2.present) {
      map['b_rating2'] = Variable<String?>(bRating2.value);
    }
    if (bRating3.present) {
      map['b_rating3'] = Variable<String?>(bRating3.value);
    }
    if (bRating4.present) {
      map['b_rating4'] = Variable<String?>(bRating4.value);
    }
    if (bRating5.present) {
      map['b_rating5'] = Variable<String?>(bRating5.value);
    }
    if (bRating6.present) {
      map['b_rating6'] = Variable<String?>(bRating6.value);
    }
    if (aRatingFrB.present) {
      map['a_rating_fr_b'] = Variable<String?>(aRatingFrB.value);
    }
    if (aRatingFrL.present) {
      map['a_rating_fr_l'] = Variable<String?>(aRatingFrL.value);
    }
    if (lFloorPlan.present) {
      map['l_floor_plan'] = Variable<String?>(lFloorPlan.value);
    }
    if (lifeCycleFirstCut.present) {
      map['life_cycle_first_cut'] = Variable<String?>(lifeCycleFirstCut.value);
    }
    if (heatMapFile.present) {
      map['heat_map_file'] = Variable<String?>(heatMapFile.value);
    }
    if (lifeCycleFinalCut.present) {
      map['life_cycle_final_cut'] = Variable<String?>(lifeCycleFinalCut.value);
    }
    if (analyserRating.present) {
      map['analyser_rating'] = Variable<String?>(analyserRating.value);
    }
    if (analyserVideo.present) {
      map['analyser_video'] = Variable<String?>(analyserVideo.value);
    }
    if (locationRating.present) {
      map['location_rating'] = Variable<String?>(locationRating.value);
    }
    if (lifeCycleFinalCutBy.present) {
      map['life_cycle_final_cut_by'] =
          Variable<String?>(lifeCycleFinalCutBy.value);
    }
    if (lifeCycleFinalCutTime.present) {
      map['life_cycle_final_cut_time'] =
          Variable<String?>(lifeCycleFinalCutTime.value);
    }
    if (analyserRatingBy.present) {
      map['analyser_rating_by'] = Variable<String?>(analyserRatingBy.value);
    }
    if (analyserRatingTime.present) {
      map['analyser_rating_time'] = Variable<String?>(analyserRatingTime.value);
    }
    if (locationRatingBy.present) {
      map['location_rating_by'] = Variable<String?>(locationRatingBy.value);
    }
    if (locationRatingTime.present) {
      map['location_rating_time'] = Variable<String?>(locationRatingTime.value);
    }
    if (heatMapUpdatedBy.present) {
      map['heat_map_updated_by'] = Variable<String?>(heatMapUpdatedBy.value);
    }
    if (heatMapUpdatedTime.present) {
      map['heat_map_updated_time'] =
          Variable<String?>(heatMapUpdatedTime.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocationDetailModelsCompanion(')
          ..write('ldId: $ldId, ')
          ..write('lId: $lId, ')
          ..write('lAddr1: $lAddr1, ')
          ..write('lAddr2: $lAddr2, ')
          ..write('lLandmark: $lLandmark, ')
          ..write('lSubcity: $lSubcity, ')
          ..write('lCity: $lCity, ')
          ..write('lPincode: $lPincode, ')
          ..write('lLat: $lLat, ')
          ..write('lLong: $lLong, ')
          ..write('lOtherDetails: $lOtherDetails, ')
          ..write('lPhoto: $lPhoto, ')
          ..write('lVideo: $lVideo, ')
          ..write('lPercentage: $lPercentage, ')
          ..write('lPercentageAnalyser: $lPercentageAnalyser, ')
          ..write('bRating1: $bRating1, ')
          ..write('bRating2: $bRating2, ')
          ..write('bRating3: $bRating3, ')
          ..write('bRating4: $bRating4, ')
          ..write('bRating5: $bRating5, ')
          ..write('bRating6: $bRating6, ')
          ..write('aRatingFrB: $aRatingFrB, ')
          ..write('aRatingFrL: $aRatingFrL, ')
          ..write('lFloorPlan: $lFloorPlan, ')
          ..write('lifeCycleFirstCut: $lifeCycleFirstCut, ')
          ..write('heatMapFile: $heatMapFile, ')
          ..write('lifeCycleFinalCut: $lifeCycleFinalCut, ')
          ..write('analyserRating: $analyserRating, ')
          ..write('analyserVideo: $analyserVideo, ')
          ..write('locationRating: $locationRating, ')
          ..write('lifeCycleFinalCutBy: $lifeCycleFinalCutBy, ')
          ..write('lifeCycleFinalCutTime: $lifeCycleFinalCutTime, ')
          ..write('analyserRatingBy: $analyserRatingBy, ')
          ..write('analyserRatingTime: $analyserRatingTime, ')
          ..write('locationRatingBy: $locationRatingBy, ')
          ..write('locationRatingTime: $locationRatingTime, ')
          ..write('heatMapUpdatedBy: $heatMapUpdatedBy, ')
          ..write('heatMapUpdatedTime: $heatMapUpdatedTime')
          ..write(')'))
        .toString();
  }
}

class $LocationDetailModelsTable extends LocationDetailModels
    with TableInfo<$LocationDetailModelsTable, LocationDetailModel> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocationDetailModelsTable(this.attachedDatabase, [this._alias]);
  final VerificationMeta _ldIdMeta = const VerificationMeta('ldId');
  @override
  late final GeneratedColumn<String?> ldId = GeneratedColumn<String?>(
      'ld_id', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lIdMeta = const VerificationMeta('lId');
  @override
  late final GeneratedColumn<String?> lId = GeneratedColumn<String?>(
      'l_id', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lAddr1Meta = const VerificationMeta('lAddr1');
  @override
  late final GeneratedColumn<String?> lAddr1 = GeneratedColumn<String?>(
      'l_addr1', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lAddr2Meta = const VerificationMeta('lAddr2');
  @override
  late final GeneratedColumn<String?> lAddr2 = GeneratedColumn<String?>(
      'l_addr2', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lLandmarkMeta = const VerificationMeta('lLandmark');
  @override
  late final GeneratedColumn<String?> lLandmark = GeneratedColumn<String?>(
      'l_landmark', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lSubcityMeta = const VerificationMeta('lSubcity');
  @override
  late final GeneratedColumn<String?> lSubcity = GeneratedColumn<String?>(
      'l_subcity', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lCityMeta = const VerificationMeta('lCity');
  @override
  late final GeneratedColumn<String?> lCity = GeneratedColumn<String?>(
      'l_city', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lPincodeMeta = const VerificationMeta('lPincode');
  @override
  late final GeneratedColumn<String?> lPincode = GeneratedColumn<String?>(
      'l_pincode', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lLatMeta = const VerificationMeta('lLat');
  @override
  late final GeneratedColumn<String?> lLat = GeneratedColumn<String?>(
      'l_lat', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lLongMeta = const VerificationMeta('lLong');
  @override
  late final GeneratedColumn<String?> lLong = GeneratedColumn<String?>(
      'l_long', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lOtherDetailsMeta =
      const VerificationMeta('lOtherDetails');
  @override
  late final GeneratedColumn<String?> lOtherDetails = GeneratedColumn<String?>(
      'l_other_details', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lPhotoMeta = const VerificationMeta('lPhoto');
  @override
  late final GeneratedColumn<String?> lPhoto = GeneratedColumn<String?>(
      'l_photo', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lVideoMeta = const VerificationMeta('lVideo');
  @override
  late final GeneratedColumn<String?> lVideo = GeneratedColumn<String?>(
      'l_video', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lPercentageMeta =
      const VerificationMeta('lPercentage');
  @override
  late final GeneratedColumn<String?> lPercentage = GeneratedColumn<String?>(
      'l_percentage', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lPercentageAnalyserMeta =
      const VerificationMeta('lPercentageAnalyser');
  @override
  late final GeneratedColumn<String?> lPercentageAnalyser =
      GeneratedColumn<String?>('l_percentage_analyser', aliasedName, true,
          type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _bRating1Meta = const VerificationMeta('bRating1');
  @override
  late final GeneratedColumn<String?> bRating1 = GeneratedColumn<String?>(
      'b_rating1', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _bRating2Meta = const VerificationMeta('bRating2');
  @override
  late final GeneratedColumn<String?> bRating2 = GeneratedColumn<String?>(
      'b_rating2', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _bRating3Meta = const VerificationMeta('bRating3');
  @override
  late final GeneratedColumn<String?> bRating3 = GeneratedColumn<String?>(
      'b_rating3', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _bRating4Meta = const VerificationMeta('bRating4');
  @override
  late final GeneratedColumn<String?> bRating4 = GeneratedColumn<String?>(
      'b_rating4', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _bRating5Meta = const VerificationMeta('bRating5');
  @override
  late final GeneratedColumn<String?> bRating5 = GeneratedColumn<String?>(
      'b_rating5', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _bRating6Meta = const VerificationMeta('bRating6');
  @override
  late final GeneratedColumn<String?> bRating6 = GeneratedColumn<String?>(
      'b_rating6', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _aRatingFrBMeta = const VerificationMeta('aRatingFrB');
  @override
  late final GeneratedColumn<String?> aRatingFrB = GeneratedColumn<String?>(
      'a_rating_fr_b', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _aRatingFrLMeta = const VerificationMeta('aRatingFrL');
  @override
  late final GeneratedColumn<String?> aRatingFrL = GeneratedColumn<String?>(
      'a_rating_fr_l', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lFloorPlanMeta = const VerificationMeta('lFloorPlan');
  @override
  late final GeneratedColumn<String?> lFloorPlan = GeneratedColumn<String?>(
      'l_floor_plan', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lifeCycleFirstCutMeta =
      const VerificationMeta('lifeCycleFirstCut');
  @override
  late final GeneratedColumn<String?> lifeCycleFirstCut =
      GeneratedColumn<String?>('life_cycle_first_cut', aliasedName, true,
          type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _heatMapFileMeta =
      const VerificationMeta('heatMapFile');
  @override
  late final GeneratedColumn<String?> heatMapFile = GeneratedColumn<String?>(
      'heat_map_file', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lifeCycleFinalCutMeta =
      const VerificationMeta('lifeCycleFinalCut');
  @override
  late final GeneratedColumn<String?> lifeCycleFinalCut =
      GeneratedColumn<String?>('life_cycle_final_cut', aliasedName, true,
          type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _analyserRatingMeta =
      const VerificationMeta('analyserRating');
  @override
  late final GeneratedColumn<String?> analyserRating = GeneratedColumn<String?>(
      'analyser_rating', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _analyserVideoMeta =
      const VerificationMeta('analyserVideo');
  @override
  late final GeneratedColumn<String?> analyserVideo = GeneratedColumn<String?>(
      'analyser_video', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _locationRatingMeta =
      const VerificationMeta('locationRating');
  @override
  late final GeneratedColumn<String?> locationRating = GeneratedColumn<String?>(
      'location_rating', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lifeCycleFinalCutByMeta =
      const VerificationMeta('lifeCycleFinalCutBy');
  @override
  late final GeneratedColumn<String?> lifeCycleFinalCutBy =
      GeneratedColumn<String?>('life_cycle_final_cut_by', aliasedName, true,
          type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _lifeCycleFinalCutTimeMeta =
      const VerificationMeta('lifeCycleFinalCutTime');
  @override
  late final GeneratedColumn<String?> lifeCycleFinalCutTime =
      GeneratedColumn<String?>('life_cycle_final_cut_time', aliasedName, true,
          type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _analyserRatingByMeta =
      const VerificationMeta('analyserRatingBy');
  @override
  late final GeneratedColumn<String?> analyserRatingBy =
      GeneratedColumn<String?>('analyser_rating_by', aliasedName, true,
          type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _analyserRatingTimeMeta =
      const VerificationMeta('analyserRatingTime');
  @override
  late final GeneratedColumn<String?> analyserRatingTime =
      GeneratedColumn<String?>('analyser_rating_time', aliasedName, true,
          type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _locationRatingByMeta =
      const VerificationMeta('locationRatingBy');
  @override
  late final GeneratedColumn<String?> locationRatingBy =
      GeneratedColumn<String?>('location_rating_by', aliasedName, true,
          type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _locationRatingTimeMeta =
      const VerificationMeta('locationRatingTime');
  @override
  late final GeneratedColumn<String?> locationRatingTime =
      GeneratedColumn<String?>('location_rating_time', aliasedName, true,
          type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _heatMapUpdatedByMeta =
      const VerificationMeta('heatMapUpdatedBy');
  @override
  late final GeneratedColumn<String?> heatMapUpdatedBy =
      GeneratedColumn<String?>('heat_map_updated_by', aliasedName, true,
          type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _heatMapUpdatedTimeMeta =
      const VerificationMeta('heatMapUpdatedTime');
  @override
  late final GeneratedColumn<String?> heatMapUpdatedTime =
      GeneratedColumn<String?>('heat_map_updated_time', aliasedName, true,
          type: const StringType(), requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        ldId,
        lId,
        lAddr1,
        lAddr2,
        lLandmark,
        lSubcity,
        lCity,
        lPincode,
        lLat,
        lLong,
        lOtherDetails,
        lPhoto,
        lVideo,
        lPercentage,
        lPercentageAnalyser,
        bRating1,
        bRating2,
        bRating3,
        bRating4,
        bRating5,
        bRating6,
        aRatingFrB,
        aRatingFrL,
        lFloorPlan,
        lifeCycleFirstCut,
        heatMapFile,
        lifeCycleFinalCut,
        analyserRating,
        analyserVideo,
        locationRating,
        lifeCycleFinalCutBy,
        lifeCycleFinalCutTime,
        analyserRatingBy,
        analyserRatingTime,
        locationRatingBy,
        locationRatingTime,
        heatMapUpdatedBy,
        heatMapUpdatedTime
      ];
  @override
  String get aliasedName => _alias ?? 'location_detail_models';
  @override
  String get actualTableName => 'location_detail_models';
  @override
  VerificationContext validateIntegrity(
      Insertable<LocationDetailModel> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('ld_id')) {
      context.handle(
          _ldIdMeta, ldId.isAcceptableOrUnknown(data['ld_id']!, _ldIdMeta));
    }
    if (data.containsKey('l_id')) {
      context.handle(
          _lIdMeta, lId.isAcceptableOrUnknown(data['l_id']!, _lIdMeta));
    }
    if (data.containsKey('l_addr1')) {
      context.handle(_lAddr1Meta,
          lAddr1.isAcceptableOrUnknown(data['l_addr1']!, _lAddr1Meta));
    }
    if (data.containsKey('l_addr2')) {
      context.handle(_lAddr2Meta,
          lAddr2.isAcceptableOrUnknown(data['l_addr2']!, _lAddr2Meta));
    }
    if (data.containsKey('l_landmark')) {
      context.handle(_lLandmarkMeta,
          lLandmark.isAcceptableOrUnknown(data['l_landmark']!, _lLandmarkMeta));
    }
    if (data.containsKey('l_subcity')) {
      context.handle(_lSubcityMeta,
          lSubcity.isAcceptableOrUnknown(data['l_subcity']!, _lSubcityMeta));
    }
    if (data.containsKey('l_city')) {
      context.handle(
          _lCityMeta, lCity.isAcceptableOrUnknown(data['l_city']!, _lCityMeta));
    }
    if (data.containsKey('l_pincode')) {
      context.handle(_lPincodeMeta,
          lPincode.isAcceptableOrUnknown(data['l_pincode']!, _lPincodeMeta));
    }
    if (data.containsKey('l_lat')) {
      context.handle(
          _lLatMeta, lLat.isAcceptableOrUnknown(data['l_lat']!, _lLatMeta));
    }
    if (data.containsKey('l_long')) {
      context.handle(
          _lLongMeta, lLong.isAcceptableOrUnknown(data['l_long']!, _lLongMeta));
    }
    if (data.containsKey('l_other_details')) {
      context.handle(
          _lOtherDetailsMeta,
          lOtherDetails.isAcceptableOrUnknown(
              data['l_other_details']!, _lOtherDetailsMeta));
    }
    if (data.containsKey('l_photo')) {
      context.handle(_lPhotoMeta,
          lPhoto.isAcceptableOrUnknown(data['l_photo']!, _lPhotoMeta));
    }
    if (data.containsKey('l_video')) {
      context.handle(_lVideoMeta,
          lVideo.isAcceptableOrUnknown(data['l_video']!, _lVideoMeta));
    }
    if (data.containsKey('l_percentage')) {
      context.handle(
          _lPercentageMeta,
          lPercentage.isAcceptableOrUnknown(
              data['l_percentage']!, _lPercentageMeta));
    }
    if (data.containsKey('l_percentage_analyser')) {
      context.handle(
          _lPercentageAnalyserMeta,
          lPercentageAnalyser.isAcceptableOrUnknown(
              data['l_percentage_analyser']!, _lPercentageAnalyserMeta));
    }
    if (data.containsKey('b_rating1')) {
      context.handle(_bRating1Meta,
          bRating1.isAcceptableOrUnknown(data['b_rating1']!, _bRating1Meta));
    }
    if (data.containsKey('b_rating2')) {
      context.handle(_bRating2Meta,
          bRating2.isAcceptableOrUnknown(data['b_rating2']!, _bRating2Meta));
    }
    if (data.containsKey('b_rating3')) {
      context.handle(_bRating3Meta,
          bRating3.isAcceptableOrUnknown(data['b_rating3']!, _bRating3Meta));
    }
    if (data.containsKey('b_rating4')) {
      context.handle(_bRating4Meta,
          bRating4.isAcceptableOrUnknown(data['b_rating4']!, _bRating4Meta));
    }
    if (data.containsKey('b_rating5')) {
      context.handle(_bRating5Meta,
          bRating5.isAcceptableOrUnknown(data['b_rating5']!, _bRating5Meta));
    }
    if (data.containsKey('b_rating6')) {
      context.handle(_bRating6Meta,
          bRating6.isAcceptableOrUnknown(data['b_rating6']!, _bRating6Meta));
    }
    if (data.containsKey('a_rating_fr_b')) {
      context.handle(
          _aRatingFrBMeta,
          aRatingFrB.isAcceptableOrUnknown(
              data['a_rating_fr_b']!, _aRatingFrBMeta));
    }
    if (data.containsKey('a_rating_fr_l')) {
      context.handle(
          _aRatingFrLMeta,
          aRatingFrL.isAcceptableOrUnknown(
              data['a_rating_fr_l']!, _aRatingFrLMeta));
    }
    if (data.containsKey('l_floor_plan')) {
      context.handle(
          _lFloorPlanMeta,
          lFloorPlan.isAcceptableOrUnknown(
              data['l_floor_plan']!, _lFloorPlanMeta));
    }
    if (data.containsKey('life_cycle_first_cut')) {
      context.handle(
          _lifeCycleFirstCutMeta,
          lifeCycleFirstCut.isAcceptableOrUnknown(
              data['life_cycle_first_cut']!, _lifeCycleFirstCutMeta));
    }
    if (data.containsKey('heat_map_file')) {
      context.handle(
          _heatMapFileMeta,
          heatMapFile.isAcceptableOrUnknown(
              data['heat_map_file']!, _heatMapFileMeta));
    }
    if (data.containsKey('life_cycle_final_cut')) {
      context.handle(
          _lifeCycleFinalCutMeta,
          lifeCycleFinalCut.isAcceptableOrUnknown(
              data['life_cycle_final_cut']!, _lifeCycleFinalCutMeta));
    }
    if (data.containsKey('analyser_rating')) {
      context.handle(
          _analyserRatingMeta,
          analyserRating.isAcceptableOrUnknown(
              data['analyser_rating']!, _analyserRatingMeta));
    }
    if (data.containsKey('analyser_video')) {
      context.handle(
          _analyserVideoMeta,
          analyserVideo.isAcceptableOrUnknown(
              data['analyser_video']!, _analyserVideoMeta));
    }
    if (data.containsKey('location_rating')) {
      context.handle(
          _locationRatingMeta,
          locationRating.isAcceptableOrUnknown(
              data['location_rating']!, _locationRatingMeta));
    }
    if (data.containsKey('life_cycle_final_cut_by')) {
      context.handle(
          _lifeCycleFinalCutByMeta,
          lifeCycleFinalCutBy.isAcceptableOrUnknown(
              data['life_cycle_final_cut_by']!, _lifeCycleFinalCutByMeta));
    }
    if (data.containsKey('life_cycle_final_cut_time')) {
      context.handle(
          _lifeCycleFinalCutTimeMeta,
          lifeCycleFinalCutTime.isAcceptableOrUnknown(
              data['life_cycle_final_cut_time']!, _lifeCycleFinalCutTimeMeta));
    }
    if (data.containsKey('analyser_rating_by')) {
      context.handle(
          _analyserRatingByMeta,
          analyserRatingBy.isAcceptableOrUnknown(
              data['analyser_rating_by']!, _analyserRatingByMeta));
    }
    if (data.containsKey('analyser_rating_time')) {
      context.handle(
          _analyserRatingTimeMeta,
          analyserRatingTime.isAcceptableOrUnknown(
              data['analyser_rating_time']!, _analyserRatingTimeMeta));
    }
    if (data.containsKey('location_rating_by')) {
      context.handle(
          _locationRatingByMeta,
          locationRatingBy.isAcceptableOrUnknown(
              data['location_rating_by']!, _locationRatingByMeta));
    }
    if (data.containsKey('location_rating_time')) {
      context.handle(
          _locationRatingTimeMeta,
          locationRatingTime.isAcceptableOrUnknown(
              data['location_rating_time']!, _locationRatingTimeMeta));
    }
    if (data.containsKey('heat_map_updated_by')) {
      context.handle(
          _heatMapUpdatedByMeta,
          heatMapUpdatedBy.isAcceptableOrUnknown(
              data['heat_map_updated_by']!, _heatMapUpdatedByMeta));
    }
    if (data.containsKey('heat_map_updated_time')) {
      context.handle(
          _heatMapUpdatedTimeMeta,
          heatMapUpdatedTime.isAcceptableOrUnknown(
              data['heat_map_updated_time']!, _heatMapUpdatedTimeMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {lId};
  @override
  LocationDetailModel map(Map<String, dynamic> data, {String? tablePrefix}) {
    return LocationDetailModel.fromData(data, attachedDatabase,
        prefix: tablePrefix != null ? '$tablePrefix.' : null);
  }

  @override
  $LocationDetailModelsTable createAlias(String alias) {
    return $LocationDetailModelsTable(attachedDatabase, alias);
  }
}

class UserDetailsModel extends DataClass
    implements Insertable<UserDetailsModel> {
  final String? uId;
  final String? uName;
  final String? uEmail;
  final String? uType;
  final String? uMobileNo;
  UserDetailsModel(
      {this.uId, this.uName, this.uEmail, this.uType, this.uMobileNo});
  factory UserDetailsModel.fromData(
      Map<String, dynamic> data, GeneratedDatabase db,
      {String? prefix}) {
    final effectivePrefix = prefix ?? '';
    return UserDetailsModel(
      uId: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}u_id']),
      uName: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}u_name']),
      uEmail: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}u_email']),
      uType: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}u_type']),
      uMobileNo: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}u_mobile_no']),
    );
  }
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || uId != null) {
      map['u_id'] = Variable<String?>(uId);
    }
    if (!nullToAbsent || uName != null) {
      map['u_name'] = Variable<String?>(uName);
    }
    if (!nullToAbsent || uEmail != null) {
      map['u_email'] = Variable<String?>(uEmail);
    }
    if (!nullToAbsent || uType != null) {
      map['u_type'] = Variable<String?>(uType);
    }
    if (!nullToAbsent || uMobileNo != null) {
      map['u_mobile_no'] = Variable<String?>(uMobileNo);
    }
    return map;
  }

  UserDetailsModelsCompanion toCompanion(bool nullToAbsent) {
    return UserDetailsModelsCompanion(
      uId: uId == null && nullToAbsent ? const Value.absent() : Value(uId),
      uName:
          uName == null && nullToAbsent ? const Value.absent() : Value(uName),
      uEmail:
          uEmail == null && nullToAbsent ? const Value.absent() : Value(uEmail),
      uType:
          uType == null && nullToAbsent ? const Value.absent() : Value(uType),
      uMobileNo: uMobileNo == null && nullToAbsent
          ? const Value.absent()
          : Value(uMobileNo),
    );
  }

  factory UserDetailsModel.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= moorRuntimeOptions.defaultSerializer;
    return UserDetailsModel(
      uId: serializer.fromJson<String?>(json['uId']),
      uName: serializer.fromJson<String?>(json['uName']),
      uEmail: serializer.fromJson<String?>(json['uEmail']),
      uType: serializer.fromJson<String?>(json['uType']),
      uMobileNo: serializer.fromJson<String?>(json['uMobileNo']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= moorRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'uId': serializer.toJson<String?>(uId),
      'uName': serializer.toJson<String?>(uName),
      'uEmail': serializer.toJson<String?>(uEmail),
      'uType': serializer.toJson<String?>(uType),
      'uMobileNo': serializer.toJson<String?>(uMobileNo),
    };
  }

  UserDetailsModel copyWith(
          {String? uId,
          String? uName,
          String? uEmail,
          String? uType,
          String? uMobileNo}) =>
      UserDetailsModel(
        uId: uId ?? this.uId,
        uName: uName ?? this.uName,
        uEmail: uEmail ?? this.uEmail,
        uType: uType ?? this.uType,
        uMobileNo: uMobileNo ?? this.uMobileNo,
      );
  @override
  String toString() {
    return (StringBuffer('UserDetailsModel(')
          ..write('uId: $uId, ')
          ..write('uName: $uName, ')
          ..write('uEmail: $uEmail, ')
          ..write('uType: $uType, ')
          ..write('uMobileNo: $uMobileNo')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(uId, uName, uEmail, uType, uMobileNo);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserDetailsModel &&
          other.uId == this.uId &&
          other.uName == this.uName &&
          other.uEmail == this.uEmail &&
          other.uType == this.uType &&
          other.uMobileNo == this.uMobileNo);
}

class UserDetailsModelsCompanion extends UpdateCompanion<UserDetailsModel> {
  final Value<String?> uId;
  final Value<String?> uName;
  final Value<String?> uEmail;
  final Value<String?> uType;
  final Value<String?> uMobileNo;
  const UserDetailsModelsCompanion({
    this.uId = const Value.absent(),
    this.uName = const Value.absent(),
    this.uEmail = const Value.absent(),
    this.uType = const Value.absent(),
    this.uMobileNo = const Value.absent(),
  });
  UserDetailsModelsCompanion.insert({
    this.uId = const Value.absent(),
    this.uName = const Value.absent(),
    this.uEmail = const Value.absent(),
    this.uType = const Value.absent(),
    this.uMobileNo = const Value.absent(),
  });
  static Insertable<UserDetailsModel> custom({
    Expression<String?>? uId,
    Expression<String?>? uName,
    Expression<String?>? uEmail,
    Expression<String?>? uType,
    Expression<String?>? uMobileNo,
  }) {
    return RawValuesInsertable({
      if (uId != null) 'u_id': uId,
      if (uName != null) 'u_name': uName,
      if (uEmail != null) 'u_email': uEmail,
      if (uType != null) 'u_type': uType,
      if (uMobileNo != null) 'u_mobile_no': uMobileNo,
    });
  }

  UserDetailsModelsCompanion copyWith(
      {Value<String?>? uId,
      Value<String?>? uName,
      Value<String?>? uEmail,
      Value<String?>? uType,
      Value<String?>? uMobileNo}) {
    return UserDetailsModelsCompanion(
      uId: uId ?? this.uId,
      uName: uName ?? this.uName,
      uEmail: uEmail ?? this.uEmail,
      uType: uType ?? this.uType,
      uMobileNo: uMobileNo ?? this.uMobileNo,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (uId.present) {
      map['u_id'] = Variable<String?>(uId.value);
    }
    if (uName.present) {
      map['u_name'] = Variable<String?>(uName.value);
    }
    if (uEmail.present) {
      map['u_email'] = Variable<String?>(uEmail.value);
    }
    if (uType.present) {
      map['u_type'] = Variable<String?>(uType.value);
    }
    if (uMobileNo.present) {
      map['u_mobile_no'] = Variable<String?>(uMobileNo.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserDetailsModelsCompanion(')
          ..write('uId: $uId, ')
          ..write('uName: $uName, ')
          ..write('uEmail: $uEmail, ')
          ..write('uType: $uType, ')
          ..write('uMobileNo: $uMobileNo')
          ..write(')'))
        .toString();
  }
}

class $UserDetailsModelsTable extends UserDetailsModels
    with TableInfo<$UserDetailsModelsTable, UserDetailsModel> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserDetailsModelsTable(this.attachedDatabase, [this._alias]);
  final VerificationMeta _uIdMeta = const VerificationMeta('uId');
  @override
  late final GeneratedColumn<String?> uId = GeneratedColumn<String?>(
      'u_id', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _uNameMeta = const VerificationMeta('uName');
  @override
  late final GeneratedColumn<String?> uName = GeneratedColumn<String?>(
      'u_name', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _uEmailMeta = const VerificationMeta('uEmail');
  @override
  late final GeneratedColumn<String?> uEmail = GeneratedColumn<String?>(
      'u_email', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _uTypeMeta = const VerificationMeta('uType');
  @override
  late final GeneratedColumn<String?> uType = GeneratedColumn<String?>(
      'u_type', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _uMobileNoMeta = const VerificationMeta('uMobileNo');
  @override
  late final GeneratedColumn<String?> uMobileNo = GeneratedColumn<String?>(
      'u_mobile_no', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [uId, uName, uEmail, uType, uMobileNo];
  @override
  String get aliasedName => _alias ?? 'user_details_models';
  @override
  String get actualTableName => 'user_details_models';
  @override
  VerificationContext validateIntegrity(Insertable<UserDetailsModel> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('u_id')) {
      context.handle(
          _uIdMeta, uId.isAcceptableOrUnknown(data['u_id']!, _uIdMeta));
    }
    if (data.containsKey('u_name')) {
      context.handle(
          _uNameMeta, uName.isAcceptableOrUnknown(data['u_name']!, _uNameMeta));
    }
    if (data.containsKey('u_email')) {
      context.handle(_uEmailMeta,
          uEmail.isAcceptableOrUnknown(data['u_email']!, _uEmailMeta));
    }
    if (data.containsKey('u_type')) {
      context.handle(
          _uTypeMeta, uType.isAcceptableOrUnknown(data['u_type']!, _uTypeMeta));
    }
    if (data.containsKey('u_mobile_no')) {
      context.handle(
          _uMobileNoMeta,
          uMobileNo.isAcceptableOrUnknown(
              data['u_mobile_no']!, _uMobileNoMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {uId};
  @override
  UserDetailsModel map(Map<String, dynamic> data, {String? tablePrefix}) {
    return UserDetailsModel.fromData(data, attachedDatabase,
        prefix: tablePrefix != null ? '$tablePrefix.' : null);
  }

  @override
  $UserDetailsModelsTable createAlias(String alias) {
    return $UserDetailsModelsTable(attachedDatabase, alias);
  }
}

class LocationForm1ResponseModel extends DataClass
    implements Insertable<LocationForm1ResponseModel> {
  final String? id;
  final String? locationId;
  final String? form1QuestionId;
  final String? responseJson;
  final String? locationDetailId;
  final String? userId;
  final String? createdAt;
  LocationForm1ResponseModel(
      {this.id,
      this.locationId,
      this.form1QuestionId,
      this.responseJson,
      this.locationDetailId,
      this.userId,
      this.createdAt});
  factory LocationForm1ResponseModel.fromData(
      Map<String, dynamic> data, GeneratedDatabase db,
      {String? prefix}) {
    final effectivePrefix = prefix ?? '';
    return LocationForm1ResponseModel(
      id: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}id']),
      locationId: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}location_id']),
      form1QuestionId: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}form1_question_id']),
      responseJson: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}response_json']),
      locationDetailId: const StringType().mapFromDatabaseResponse(
          data['${effectivePrefix}location_detail_id']),
      userId: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}user_id']),
      createdAt: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}created_at']),
    );
  }
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || id != null) {
      map['id'] = Variable<String?>(id);
    }
    if (!nullToAbsent || locationId != null) {
      map['location_id'] = Variable<String?>(locationId);
    }
    if (!nullToAbsent || form1QuestionId != null) {
      map['form1_question_id'] = Variable<String?>(form1QuestionId);
    }
    if (!nullToAbsent || responseJson != null) {
      map['response_json'] = Variable<String?>(responseJson);
    }
    if (!nullToAbsent || locationDetailId != null) {
      map['location_detail_id'] = Variable<String?>(locationDetailId);
    }
    if (!nullToAbsent || userId != null) {
      map['user_id'] = Variable<String?>(userId);
    }
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<String?>(createdAt);
    }
    return map;
  }

  LocationForm1ResponseModelsCompanion toCompanion(bool nullToAbsent) {
    return LocationForm1ResponseModelsCompanion(
      id: id == null && nullToAbsent ? const Value.absent() : Value(id),
      locationId: locationId == null && nullToAbsent
          ? const Value.absent()
          : Value(locationId),
      form1QuestionId: form1QuestionId == null && nullToAbsent
          ? const Value.absent()
          : Value(form1QuestionId),
      responseJson: responseJson == null && nullToAbsent
          ? const Value.absent()
          : Value(responseJson),
      locationDetailId: locationDetailId == null && nullToAbsent
          ? const Value.absent()
          : Value(locationDetailId),
      userId:
          userId == null && nullToAbsent ? const Value.absent() : Value(userId),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
    );
  }

  factory LocationForm1ResponseModel.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= moorRuntimeOptions.defaultSerializer;
    return LocationForm1ResponseModel(
      id: serializer.fromJson<String?>(json['id']),
      locationId: serializer.fromJson<String?>(json['locationId']),
      form1QuestionId: serializer.fromJson<String?>(json['form1QuestionId']),
      responseJson: serializer.fromJson<String?>(json['responseJson']),
      locationDetailId: serializer.fromJson<String?>(json['locationDetailId']),
      userId: serializer.fromJson<String?>(json['userId']),
      createdAt: serializer.fromJson<String?>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= moorRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String?>(id),
      'locationId': serializer.toJson<String?>(locationId),
      'form1QuestionId': serializer.toJson<String?>(form1QuestionId),
      'responseJson': serializer.toJson<String?>(responseJson),
      'locationDetailId': serializer.toJson<String?>(locationDetailId),
      'userId': serializer.toJson<String?>(userId),
      'createdAt': serializer.toJson<String?>(createdAt),
    };
  }

  LocationForm1ResponseModel copyWith(
          {String? id,
          String? locationId,
          String? form1QuestionId,
          String? responseJson,
          String? locationDetailId,
          String? userId,
          String? createdAt}) =>
      LocationForm1ResponseModel(
        id: id ?? this.id,
        locationId: locationId ?? this.locationId,
        form1QuestionId: form1QuestionId ?? this.form1QuestionId,
        responseJson: responseJson ?? this.responseJson,
        locationDetailId: locationDetailId ?? this.locationDetailId,
        userId: userId ?? this.userId,
        createdAt: createdAt ?? this.createdAt,
      );
  @override
  String toString() {
    return (StringBuffer('LocationForm1ResponseModel(')
          ..write('id: $id, ')
          ..write('locationId: $locationId, ')
          ..write('form1QuestionId: $form1QuestionId, ')
          ..write('responseJson: $responseJson, ')
          ..write('locationDetailId: $locationDetailId, ')
          ..write('userId: $userId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, locationId, form1QuestionId, responseJson,
      locationDetailId, userId, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocationForm1ResponseModel &&
          other.id == this.id &&
          other.locationId == this.locationId &&
          other.form1QuestionId == this.form1QuestionId &&
          other.responseJson == this.responseJson &&
          other.locationDetailId == this.locationDetailId &&
          other.userId == this.userId &&
          other.createdAt == this.createdAt);
}

class LocationForm1ResponseModelsCompanion
    extends UpdateCompanion<LocationForm1ResponseModel> {
  final Value<String?> id;
  final Value<String?> locationId;
  final Value<String?> form1QuestionId;
  final Value<String?> responseJson;
  final Value<String?> locationDetailId;
  final Value<String?> userId;
  final Value<String?> createdAt;
  const LocationForm1ResponseModelsCompanion({
    this.id = const Value.absent(),
    this.locationId = const Value.absent(),
    this.form1QuestionId = const Value.absent(),
    this.responseJson = const Value.absent(),
    this.locationDetailId = const Value.absent(),
    this.userId = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  LocationForm1ResponseModelsCompanion.insert({
    this.id = const Value.absent(),
    this.locationId = const Value.absent(),
    this.form1QuestionId = const Value.absent(),
    this.responseJson = const Value.absent(),
    this.locationDetailId = const Value.absent(),
    this.userId = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  static Insertable<LocationForm1ResponseModel> custom({
    Expression<String?>? id,
    Expression<String?>? locationId,
    Expression<String?>? form1QuestionId,
    Expression<String?>? responseJson,
    Expression<String?>? locationDetailId,
    Expression<String?>? userId,
    Expression<String?>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (locationId != null) 'location_id': locationId,
      if (form1QuestionId != null) 'form1_question_id': form1QuestionId,
      if (responseJson != null) 'response_json': responseJson,
      if (locationDetailId != null) 'location_detail_id': locationDetailId,
      if (userId != null) 'user_id': userId,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  LocationForm1ResponseModelsCompanion copyWith(
      {Value<String?>? id,
      Value<String?>? locationId,
      Value<String?>? form1QuestionId,
      Value<String?>? responseJson,
      Value<String?>? locationDetailId,
      Value<String?>? userId,
      Value<String?>? createdAt}) {
    return LocationForm1ResponseModelsCompanion(
      id: id ?? this.id,
      locationId: locationId ?? this.locationId,
      form1QuestionId: form1QuestionId ?? this.form1QuestionId,
      responseJson: responseJson ?? this.responseJson,
      locationDetailId: locationDetailId ?? this.locationDetailId,
      userId: userId ?? this.userId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String?>(id.value);
    }
    if (locationId.present) {
      map['location_id'] = Variable<String?>(locationId.value);
    }
    if (form1QuestionId.present) {
      map['form1_question_id'] = Variable<String?>(form1QuestionId.value);
    }
    if (responseJson.present) {
      map['response_json'] = Variable<String?>(responseJson.value);
    }
    if (locationDetailId.present) {
      map['location_detail_id'] = Variable<String?>(locationDetailId.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String?>(userId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String?>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocationForm1ResponseModelsCompanion(')
          ..write('id: $id, ')
          ..write('locationId: $locationId, ')
          ..write('form1QuestionId: $form1QuestionId, ')
          ..write('responseJson: $responseJson, ')
          ..write('locationDetailId: $locationDetailId, ')
          ..write('userId: $userId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $LocationForm1ResponseModelsTable extends LocationForm1ResponseModels
    with
        TableInfo<$LocationForm1ResponseModelsTable,
            LocationForm1ResponseModel> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocationForm1ResponseModelsTable(this.attachedDatabase, [this._alias]);
  final VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String?> id = GeneratedColumn<String?>(
      'id', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _locationIdMeta = const VerificationMeta('locationId');
  @override
  late final GeneratedColumn<String?> locationId = GeneratedColumn<String?>(
      'location_id', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _form1QuestionIdMeta =
      const VerificationMeta('form1QuestionId');
  @override
  late final GeneratedColumn<String?> form1QuestionId =
      GeneratedColumn<String?>('form1_question_id', aliasedName, true,
          type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _responseJsonMeta =
      const VerificationMeta('responseJson');
  @override
  late final GeneratedColumn<String?> responseJson = GeneratedColumn<String?>(
      'response_json', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _locationDetailIdMeta =
      const VerificationMeta('locationDetailId');
  @override
  late final GeneratedColumn<String?> locationDetailId =
      GeneratedColumn<String?>('location_detail_id', aliasedName, true,
          type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String?> userId = GeneratedColumn<String?>(
      'user_id', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _createdAtMeta = const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<String?> createdAt = GeneratedColumn<String?>(
      'created_at', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        locationId,
        form1QuestionId,
        responseJson,
        locationDetailId,
        userId,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? 'location_form1_response_models';
  @override
  String get actualTableName => 'location_form1_response_models';
  @override
  VerificationContext validateIntegrity(
      Insertable<LocationForm1ResponseModel> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('location_id')) {
      context.handle(
          _locationIdMeta,
          locationId.isAcceptableOrUnknown(
              data['location_id']!, _locationIdMeta));
    }
    if (data.containsKey('form1_question_id')) {
      context.handle(
          _form1QuestionIdMeta,
          form1QuestionId.isAcceptableOrUnknown(
              data['form1_question_id']!, _form1QuestionIdMeta));
    }
    if (data.containsKey('response_json')) {
      context.handle(
          _responseJsonMeta,
          responseJson.isAcceptableOrUnknown(
              data['response_json']!, _responseJsonMeta));
    }
    if (data.containsKey('location_detail_id')) {
      context.handle(
          _locationDetailIdMeta,
          locationDetailId.isAcceptableOrUnknown(
              data['location_detail_id']!, _locationDetailIdMeta));
    }
    if (data.containsKey('user_id')) {
      context.handle(_userIdMeta,
          userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocationForm1ResponseModel map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    return LocationForm1ResponseModel.fromData(data, attachedDatabase,
        prefix: tablePrefix != null ? '$tablePrefix.' : null);
  }

  @override
  $LocationForm1ResponseModelsTable createAlias(String alias) {
    return $LocationForm1ResponseModelsTable(attachedDatabase, alias);
  }
}

class LocationForm2ResponseModel extends DataClass
    implements Insertable<LocationForm2ResponseModel> {
  final String? id;
  final String? locationId;
  final String? sAnalysisJson;
  final String? wAnalysisJson;
  final String? oAnalysisJson;
  final String? tAnalysisJson;
  final String? rAnalysisJson;
  final String? userId;
  final String? createdAt;
  LocationForm2ResponseModel(
      {this.id,
      this.locationId,
      this.sAnalysisJson,
      this.wAnalysisJson,
      this.oAnalysisJson,
      this.tAnalysisJson,
      this.rAnalysisJson,
      this.userId,
      this.createdAt});
  factory LocationForm2ResponseModel.fromData(
      Map<String, dynamic> data, GeneratedDatabase db,
      {String? prefix}) {
    final effectivePrefix = prefix ?? '';
    return LocationForm2ResponseModel(
      id: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}id']),
      locationId: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}location_id']),
      sAnalysisJson: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}s_analysis_json']),
      wAnalysisJson: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}w_analysis_json']),
      oAnalysisJson: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}o_analysis_json']),
      tAnalysisJson: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}t_analysis_json']),
      rAnalysisJson: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}r_analysis_json']),
      userId: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}user_id']),
      createdAt: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}created_at']),
    );
  }
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || id != null) {
      map['id'] = Variable<String?>(id);
    }
    if (!nullToAbsent || locationId != null) {
      map['location_id'] = Variable<String?>(locationId);
    }
    if (!nullToAbsent || sAnalysisJson != null) {
      map['s_analysis_json'] = Variable<String?>(sAnalysisJson);
    }
    if (!nullToAbsent || wAnalysisJson != null) {
      map['w_analysis_json'] = Variable<String?>(wAnalysisJson);
    }
    if (!nullToAbsent || oAnalysisJson != null) {
      map['o_analysis_json'] = Variable<String?>(oAnalysisJson);
    }
    if (!nullToAbsent || tAnalysisJson != null) {
      map['t_analysis_json'] = Variable<String?>(tAnalysisJson);
    }
    if (!nullToAbsent || rAnalysisJson != null) {
      map['r_analysis_json'] = Variable<String?>(rAnalysisJson);
    }
    if (!nullToAbsent || userId != null) {
      map['user_id'] = Variable<String?>(userId);
    }
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<String?>(createdAt);
    }
    return map;
  }

  LocationForm2ResponseModelsCompanion toCompanion(bool nullToAbsent) {
    return LocationForm2ResponseModelsCompanion(
      id: id == null && nullToAbsent ? const Value.absent() : Value(id),
      locationId: locationId == null && nullToAbsent
          ? const Value.absent()
          : Value(locationId),
      sAnalysisJson: sAnalysisJson == null && nullToAbsent
          ? const Value.absent()
          : Value(sAnalysisJson),
      wAnalysisJson: wAnalysisJson == null && nullToAbsent
          ? const Value.absent()
          : Value(wAnalysisJson),
      oAnalysisJson: oAnalysisJson == null && nullToAbsent
          ? const Value.absent()
          : Value(oAnalysisJson),
      tAnalysisJson: tAnalysisJson == null && nullToAbsent
          ? const Value.absent()
          : Value(tAnalysisJson),
      rAnalysisJson: rAnalysisJson == null && nullToAbsent
          ? const Value.absent()
          : Value(rAnalysisJson),
      userId:
          userId == null && nullToAbsent ? const Value.absent() : Value(userId),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
    );
  }

  factory LocationForm2ResponseModel.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= moorRuntimeOptions.defaultSerializer;
    return LocationForm2ResponseModel(
      id: serializer.fromJson<String?>(json['id']),
      locationId: serializer.fromJson<String?>(json['locationId']),
      sAnalysisJson: serializer.fromJson<String?>(json['sAnalysisJson']),
      wAnalysisJson: serializer.fromJson<String?>(json['wAnalysisJson']),
      oAnalysisJson: serializer.fromJson<String?>(json['oAnalysisJson']),
      tAnalysisJson: serializer.fromJson<String?>(json['tAnalysisJson']),
      rAnalysisJson: serializer.fromJson<String?>(json['rAnalysisJson']),
      userId: serializer.fromJson<String?>(json['userId']),
      createdAt: serializer.fromJson<String?>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= moorRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String?>(id),
      'locationId': serializer.toJson<String?>(locationId),
      'sAnalysisJson': serializer.toJson<String?>(sAnalysisJson),
      'wAnalysisJson': serializer.toJson<String?>(wAnalysisJson),
      'oAnalysisJson': serializer.toJson<String?>(oAnalysisJson),
      'tAnalysisJson': serializer.toJson<String?>(tAnalysisJson),
      'rAnalysisJson': serializer.toJson<String?>(rAnalysisJson),
      'userId': serializer.toJson<String?>(userId),
      'createdAt': serializer.toJson<String?>(createdAt),
    };
  }

  LocationForm2ResponseModel copyWith(
          {String? id,
          String? locationId,
          String? sAnalysisJson,
          String? wAnalysisJson,
          String? oAnalysisJson,
          String? tAnalysisJson,
          String? rAnalysisJson,
          String? userId,
          String? createdAt}) =>
      LocationForm2ResponseModel(
        id: id ?? this.id,
        locationId: locationId ?? this.locationId,
        sAnalysisJson: sAnalysisJson ?? this.sAnalysisJson,
        wAnalysisJson: wAnalysisJson ?? this.wAnalysisJson,
        oAnalysisJson: oAnalysisJson ?? this.oAnalysisJson,
        tAnalysisJson: tAnalysisJson ?? this.tAnalysisJson,
        rAnalysisJson: rAnalysisJson ?? this.rAnalysisJson,
        userId: userId ?? this.userId,
        createdAt: createdAt ?? this.createdAt,
      );
  @override
  String toString() {
    return (StringBuffer('LocationForm2ResponseModel(')
          ..write('id: $id, ')
          ..write('locationId: $locationId, ')
          ..write('sAnalysisJson: $sAnalysisJson, ')
          ..write('wAnalysisJson: $wAnalysisJson, ')
          ..write('oAnalysisJson: $oAnalysisJson, ')
          ..write('tAnalysisJson: $tAnalysisJson, ')
          ..write('rAnalysisJson: $rAnalysisJson, ')
          ..write('userId: $userId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, locationId, sAnalysisJson, wAnalysisJson,
      oAnalysisJson, tAnalysisJson, rAnalysisJson, userId, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocationForm2ResponseModel &&
          other.id == this.id &&
          other.locationId == this.locationId &&
          other.sAnalysisJson == this.sAnalysisJson &&
          other.wAnalysisJson == this.wAnalysisJson &&
          other.oAnalysisJson == this.oAnalysisJson &&
          other.tAnalysisJson == this.tAnalysisJson &&
          other.rAnalysisJson == this.rAnalysisJson &&
          other.userId == this.userId &&
          other.createdAt == this.createdAt);
}

class LocationForm2ResponseModelsCompanion
    extends UpdateCompanion<LocationForm2ResponseModel> {
  final Value<String?> id;
  final Value<String?> locationId;
  final Value<String?> sAnalysisJson;
  final Value<String?> wAnalysisJson;
  final Value<String?> oAnalysisJson;
  final Value<String?> tAnalysisJson;
  final Value<String?> rAnalysisJson;
  final Value<String?> userId;
  final Value<String?> createdAt;
  const LocationForm2ResponseModelsCompanion({
    this.id = const Value.absent(),
    this.locationId = const Value.absent(),
    this.sAnalysisJson = const Value.absent(),
    this.wAnalysisJson = const Value.absent(),
    this.oAnalysisJson = const Value.absent(),
    this.tAnalysisJson = const Value.absent(),
    this.rAnalysisJson = const Value.absent(),
    this.userId = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  LocationForm2ResponseModelsCompanion.insert({
    this.id = const Value.absent(),
    this.locationId = const Value.absent(),
    this.sAnalysisJson = const Value.absent(),
    this.wAnalysisJson = const Value.absent(),
    this.oAnalysisJson = const Value.absent(),
    this.tAnalysisJson = const Value.absent(),
    this.rAnalysisJson = const Value.absent(),
    this.userId = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  static Insertable<LocationForm2ResponseModel> custom({
    Expression<String?>? id,
    Expression<String?>? locationId,
    Expression<String?>? sAnalysisJson,
    Expression<String?>? wAnalysisJson,
    Expression<String?>? oAnalysisJson,
    Expression<String?>? tAnalysisJson,
    Expression<String?>? rAnalysisJson,
    Expression<String?>? userId,
    Expression<String?>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (locationId != null) 'location_id': locationId,
      if (sAnalysisJson != null) 's_analysis_json': sAnalysisJson,
      if (wAnalysisJson != null) 'w_analysis_json': wAnalysisJson,
      if (oAnalysisJson != null) 'o_analysis_json': oAnalysisJson,
      if (tAnalysisJson != null) 't_analysis_json': tAnalysisJson,
      if (rAnalysisJson != null) 'r_analysis_json': rAnalysisJson,
      if (userId != null) 'user_id': userId,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  LocationForm2ResponseModelsCompanion copyWith(
      {Value<String?>? id,
      Value<String?>? locationId,
      Value<String?>? sAnalysisJson,
      Value<String?>? wAnalysisJson,
      Value<String?>? oAnalysisJson,
      Value<String?>? tAnalysisJson,
      Value<String?>? rAnalysisJson,
      Value<String?>? userId,
      Value<String?>? createdAt}) {
    return LocationForm2ResponseModelsCompanion(
      id: id ?? this.id,
      locationId: locationId ?? this.locationId,
      sAnalysisJson: sAnalysisJson ?? this.sAnalysisJson,
      wAnalysisJson: wAnalysisJson ?? this.wAnalysisJson,
      oAnalysisJson: oAnalysisJson ?? this.oAnalysisJson,
      tAnalysisJson: tAnalysisJson ?? this.tAnalysisJson,
      rAnalysisJson: rAnalysisJson ?? this.rAnalysisJson,
      userId: userId ?? this.userId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String?>(id.value);
    }
    if (locationId.present) {
      map['location_id'] = Variable<String?>(locationId.value);
    }
    if (sAnalysisJson.present) {
      map['s_analysis_json'] = Variable<String?>(sAnalysisJson.value);
    }
    if (wAnalysisJson.present) {
      map['w_analysis_json'] = Variable<String?>(wAnalysisJson.value);
    }
    if (oAnalysisJson.present) {
      map['o_analysis_json'] = Variable<String?>(oAnalysisJson.value);
    }
    if (tAnalysisJson.present) {
      map['t_analysis_json'] = Variable<String?>(tAnalysisJson.value);
    }
    if (rAnalysisJson.present) {
      map['r_analysis_json'] = Variable<String?>(rAnalysisJson.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String?>(userId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String?>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocationForm2ResponseModelsCompanion(')
          ..write('id: $id, ')
          ..write('locationId: $locationId, ')
          ..write('sAnalysisJson: $sAnalysisJson, ')
          ..write('wAnalysisJson: $wAnalysisJson, ')
          ..write('oAnalysisJson: $oAnalysisJson, ')
          ..write('tAnalysisJson: $tAnalysisJson, ')
          ..write('rAnalysisJson: $rAnalysisJson, ')
          ..write('userId: $userId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $LocationForm2ResponseModelsTable extends LocationForm2ResponseModels
    with
        TableInfo<$LocationForm2ResponseModelsTable,
            LocationForm2ResponseModel> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocationForm2ResponseModelsTable(this.attachedDatabase, [this._alias]);
  final VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String?> id = GeneratedColumn<String?>(
      'id', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _locationIdMeta = const VerificationMeta('locationId');
  @override
  late final GeneratedColumn<String?> locationId = GeneratedColumn<String?>(
      'location_id', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _sAnalysisJsonMeta =
      const VerificationMeta('sAnalysisJson');
  @override
  late final GeneratedColumn<String?> sAnalysisJson = GeneratedColumn<String?>(
      's_analysis_json', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _wAnalysisJsonMeta =
      const VerificationMeta('wAnalysisJson');
  @override
  late final GeneratedColumn<String?> wAnalysisJson = GeneratedColumn<String?>(
      'w_analysis_json', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _oAnalysisJsonMeta =
      const VerificationMeta('oAnalysisJson');
  @override
  late final GeneratedColumn<String?> oAnalysisJson = GeneratedColumn<String?>(
      'o_analysis_json', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _tAnalysisJsonMeta =
      const VerificationMeta('tAnalysisJson');
  @override
  late final GeneratedColumn<String?> tAnalysisJson = GeneratedColumn<String?>(
      't_analysis_json', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _rAnalysisJsonMeta =
      const VerificationMeta('rAnalysisJson');
  @override
  late final GeneratedColumn<String?> rAnalysisJson = GeneratedColumn<String?>(
      'r_analysis_json', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String?> userId = GeneratedColumn<String?>(
      'user_id', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _createdAtMeta = const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<String?> createdAt = GeneratedColumn<String?>(
      'created_at', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        locationId,
        sAnalysisJson,
        wAnalysisJson,
        oAnalysisJson,
        tAnalysisJson,
        rAnalysisJson,
        userId,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? 'location_form2_response_models';
  @override
  String get actualTableName => 'location_form2_response_models';
  @override
  VerificationContext validateIntegrity(
      Insertable<LocationForm2ResponseModel> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('location_id')) {
      context.handle(
          _locationIdMeta,
          locationId.isAcceptableOrUnknown(
              data['location_id']!, _locationIdMeta));
    }
    if (data.containsKey('s_analysis_json')) {
      context.handle(
          _sAnalysisJsonMeta,
          sAnalysisJson.isAcceptableOrUnknown(
              data['s_analysis_json']!, _sAnalysisJsonMeta));
    }
    if (data.containsKey('w_analysis_json')) {
      context.handle(
          _wAnalysisJsonMeta,
          wAnalysisJson.isAcceptableOrUnknown(
              data['w_analysis_json']!, _wAnalysisJsonMeta));
    }
    if (data.containsKey('o_analysis_json')) {
      context.handle(
          _oAnalysisJsonMeta,
          oAnalysisJson.isAcceptableOrUnknown(
              data['o_analysis_json']!, _oAnalysisJsonMeta));
    }
    if (data.containsKey('t_analysis_json')) {
      context.handle(
          _tAnalysisJsonMeta,
          tAnalysisJson.isAcceptableOrUnknown(
              data['t_analysis_json']!, _tAnalysisJsonMeta));
    }
    if (data.containsKey('r_analysis_json')) {
      context.handle(
          _rAnalysisJsonMeta,
          rAnalysisJson.isAcceptableOrUnknown(
              data['r_analysis_json']!, _rAnalysisJsonMeta));
    }
    if (data.containsKey('user_id')) {
      context.handle(_userIdMeta,
          userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {locationId};
  @override
  LocationForm2ResponseModel map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    return LocationForm2ResponseModel.fromData(data, attachedDatabase,
        prefix: tablePrefix != null ? '$tablePrefix.' : null);
  }

  @override
  $LocationForm2ResponseModelsTable createAlias(String alias) {
    return $LocationForm2ResponseModelsTable(attachedDatabase, alias);
  }
}

class VerifierResponseModel extends DataClass
    implements Insertable<VerifierResponseModel> {
  final String? payback_month;
  final String? margin;
  final String? no_of_staff;
  final String? capex;
  final String? business_projection_1;
  final String? business_projection_6;
  final String? business_projection_12;
  final String? business_projection_60;
  final String? rating_brand_communication;
  final String? rating_business_potential;
  final String? comments;
  final String? l_id;
  final String? created_at;
  final String? created_by;
  VerifierResponseModel(
      {this.payback_month,
      this.margin,
      this.no_of_staff,
      this.capex,
      this.business_projection_1,
      this.business_projection_6,
      this.business_projection_12,
      this.business_projection_60,
      this.rating_brand_communication,
      this.rating_business_potential,
      this.comments,
      this.l_id,
      this.created_at,
      this.created_by});
  factory VerifierResponseModel.fromData(
      Map<String, dynamic> data, GeneratedDatabase db,
      {String? prefix}) {
    final effectivePrefix = prefix ?? '';
    return VerifierResponseModel(
      payback_month: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}payback_month']),
      margin: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}margin']),
      no_of_staff: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}no_of_staff']),
      capex: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}capex']),
      business_projection_1: const StringType().mapFromDatabaseResponse(
          data['${effectivePrefix}business_projection_1']),
      business_projection_6: const StringType().mapFromDatabaseResponse(
          data['${effectivePrefix}business_projection_6']),
      business_projection_12: const StringType().mapFromDatabaseResponse(
          data['${effectivePrefix}business_projection_12']),
      business_projection_60: const StringType().mapFromDatabaseResponse(
          data['${effectivePrefix}business_projection_60']),
      rating_brand_communication: const StringType().mapFromDatabaseResponse(
          data['${effectivePrefix}rating_brand_communication']),
      rating_business_potential: const StringType().mapFromDatabaseResponse(
          data['${effectivePrefix}rating_business_potential']),
      comments: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}comments']),
      l_id: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}l_id']),
      created_at: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}created_at']),
      created_by: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}created_by']),
    );
  }
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || payback_month != null) {
      map['payback_month'] = Variable<String?>(payback_month);
    }
    if (!nullToAbsent || margin != null) {
      map['margin'] = Variable<String?>(margin);
    }
    if (!nullToAbsent || no_of_staff != null) {
      map['no_of_staff'] = Variable<String?>(no_of_staff);
    }
    if (!nullToAbsent || capex != null) {
      map['capex'] = Variable<String?>(capex);
    }
    if (!nullToAbsent || business_projection_1 != null) {
      map['business_projection_1'] = Variable<String?>(business_projection_1);
    }
    if (!nullToAbsent || business_projection_6 != null) {
      map['business_projection_6'] = Variable<String?>(business_projection_6);
    }
    if (!nullToAbsent || business_projection_12 != null) {
      map['business_projection_12'] = Variable<String?>(business_projection_12);
    }
    if (!nullToAbsent || business_projection_60 != null) {
      map['business_projection_60'] = Variable<String?>(business_projection_60);
    }
    if (!nullToAbsent || rating_brand_communication != null) {
      map['rating_brand_communication'] =
          Variable<String?>(rating_brand_communication);
    }
    if (!nullToAbsent || rating_business_potential != null) {
      map['rating_business_potential'] =
          Variable<String?>(rating_business_potential);
    }
    if (!nullToAbsent || comments != null) {
      map['comments'] = Variable<String?>(comments);
    }
    if (!nullToAbsent || l_id != null) {
      map['l_id'] = Variable<String?>(l_id);
    }
    if (!nullToAbsent || created_at != null) {
      map['created_at'] = Variable<String?>(created_at);
    }
    if (!nullToAbsent || created_by != null) {
      map['created_by'] = Variable<String?>(created_by);
    }
    return map;
  }

  VerifierResponseModelsCompanion toCompanion(bool nullToAbsent) {
    return VerifierResponseModelsCompanion(
      payback_month: payback_month == null && nullToAbsent
          ? const Value.absent()
          : Value(payback_month),
      margin:
          margin == null && nullToAbsent ? const Value.absent() : Value(margin),
      no_of_staff: no_of_staff == null && nullToAbsent
          ? const Value.absent()
          : Value(no_of_staff),
      capex:
          capex == null && nullToAbsent ? const Value.absent() : Value(capex),
      business_projection_1: business_projection_1 == null && nullToAbsent
          ? const Value.absent()
          : Value(business_projection_1),
      business_projection_6: business_projection_6 == null && nullToAbsent
          ? const Value.absent()
          : Value(business_projection_6),
      business_projection_12: business_projection_12 == null && nullToAbsent
          ? const Value.absent()
          : Value(business_projection_12),
      business_projection_60: business_projection_60 == null && nullToAbsent
          ? const Value.absent()
          : Value(business_projection_60),
      rating_brand_communication:
          rating_brand_communication == null && nullToAbsent
              ? const Value.absent()
              : Value(rating_brand_communication),
      rating_business_potential:
          rating_business_potential == null && nullToAbsent
              ? const Value.absent()
              : Value(rating_business_potential),
      comments: comments == null && nullToAbsent
          ? const Value.absent()
          : Value(comments),
      l_id: l_id == null && nullToAbsent ? const Value.absent() : Value(l_id),
      created_at: created_at == null && nullToAbsent
          ? const Value.absent()
          : Value(created_at),
      created_by: created_by == null && nullToAbsent
          ? const Value.absent()
          : Value(created_by),
    );
  }

  factory VerifierResponseModel.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= moorRuntimeOptions.defaultSerializer;
    return VerifierResponseModel(
      payback_month: serializer.fromJson<String?>(json['payback_month']),
      margin: serializer.fromJson<String?>(json['margin']),
      no_of_staff: serializer.fromJson<String?>(json['no_of_staff']),
      capex: serializer.fromJson<String?>(json['capex']),
      business_projection_1:
          serializer.fromJson<String?>(json['business_projection_1']),
      business_projection_6:
          serializer.fromJson<String?>(json['business_projection_6']),
      business_projection_12:
          serializer.fromJson<String?>(json['business_projection_12']),
      business_projection_60:
          serializer.fromJson<String?>(json['business_projection_60']),
      rating_brand_communication:
          serializer.fromJson<String?>(json['rating_brand_communication']),
      rating_business_potential:
          serializer.fromJson<String?>(json['rating_business_potential']),
      comments: serializer.fromJson<String?>(json['comments']),
      l_id: serializer.fromJson<String?>(json['l_id']),
      created_at: serializer.fromJson<String?>(json['created_at']),
      created_by: serializer.fromJson<String?>(json['created_by']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= moorRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'payback_month': serializer.toJson<String?>(payback_month),
      'margin': serializer.toJson<String?>(margin),
      'no_of_staff': serializer.toJson<String?>(no_of_staff),
      'capex': serializer.toJson<String?>(capex),
      'business_projection_1':
          serializer.toJson<String?>(business_projection_1),
      'business_projection_6':
          serializer.toJson<String?>(business_projection_6),
      'business_projection_12':
          serializer.toJson<String?>(business_projection_12),
      'business_projection_60':
          serializer.toJson<String?>(business_projection_60),
      'rating_brand_communication':
          serializer.toJson<String?>(rating_brand_communication),
      'rating_business_potential':
          serializer.toJson<String?>(rating_business_potential),
      'comments': serializer.toJson<String?>(comments),
      'l_id': serializer.toJson<String?>(l_id),
      'created_at': serializer.toJson<String?>(created_at),
      'created_by': serializer.toJson<String?>(created_by),
    };
  }

  VerifierResponseModel copyWith(
          {String? payback_month,
          String? margin,
          String? no_of_staff,
          String? capex,
          String? business_projection_1,
          String? business_projection_6,
          String? business_projection_12,
          String? business_projection_60,
          String? rating_brand_communication,
          String? rating_business_potential,
          String? comments,
          String? l_id,
          String? created_at,
          String? created_by}) =>
      VerifierResponseModel(
        payback_month: payback_month ?? this.payback_month,
        margin: margin ?? this.margin,
        no_of_staff: no_of_staff ?? this.no_of_staff,
        capex: capex ?? this.capex,
        business_projection_1:
            business_projection_1 ?? this.business_projection_1,
        business_projection_6:
            business_projection_6 ?? this.business_projection_6,
        business_projection_12:
            business_projection_12 ?? this.business_projection_12,
        business_projection_60:
            business_projection_60 ?? this.business_projection_60,
        rating_brand_communication:
            rating_brand_communication ?? this.rating_brand_communication,
        rating_business_potential:
            rating_business_potential ?? this.rating_business_potential,
        comments: comments ?? this.comments,
        l_id: l_id ?? this.l_id,
        created_at: created_at ?? this.created_at,
        created_by: created_by ?? this.created_by,
      );
  @override
  String toString() {
    return (StringBuffer('VerifierResponseModel(')
          ..write('payback_month: $payback_month, ')
          ..write('margin: $margin, ')
          ..write('no_of_staff: $no_of_staff, ')
          ..write('capex: $capex, ')
          ..write('business_projection_1: $business_projection_1, ')
          ..write('business_projection_6: $business_projection_6, ')
          ..write('business_projection_12: $business_projection_12, ')
          ..write('business_projection_60: $business_projection_60, ')
          ..write('rating_brand_communication: $rating_brand_communication, ')
          ..write('rating_business_potential: $rating_business_potential, ')
          ..write('comments: $comments, ')
          ..write('l_id: $l_id, ')
          ..write('created_at: $created_at, ')
          ..write('created_by: $created_by')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      payback_month,
      margin,
      no_of_staff,
      capex,
      business_projection_1,
      business_projection_6,
      business_projection_12,
      business_projection_60,
      rating_brand_communication,
      rating_business_potential,
      comments,
      l_id,
      created_at,
      created_by);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VerifierResponseModel &&
          other.payback_month == this.payback_month &&
          other.margin == this.margin &&
          other.no_of_staff == this.no_of_staff &&
          other.capex == this.capex &&
          other.business_projection_1 == this.business_projection_1 &&
          other.business_projection_6 == this.business_projection_6 &&
          other.business_projection_12 == this.business_projection_12 &&
          other.business_projection_60 == this.business_projection_60 &&
          other.rating_brand_communication == this.rating_brand_communication &&
          other.rating_business_potential == this.rating_business_potential &&
          other.comments == this.comments &&
          other.l_id == this.l_id &&
          other.created_at == this.created_at &&
          other.created_by == this.created_by);
}

class VerifierResponseModelsCompanion
    extends UpdateCompanion<VerifierResponseModel> {
  final Value<String?> payback_month;
  final Value<String?> margin;
  final Value<String?> no_of_staff;
  final Value<String?> capex;
  final Value<String?> business_projection_1;
  final Value<String?> business_projection_6;
  final Value<String?> business_projection_12;
  final Value<String?> business_projection_60;
  final Value<String?> rating_brand_communication;
  final Value<String?> rating_business_potential;
  final Value<String?> comments;
  final Value<String?> l_id;
  final Value<String?> created_at;
  final Value<String?> created_by;
  const VerifierResponseModelsCompanion({
    this.payback_month = const Value.absent(),
    this.margin = const Value.absent(),
    this.no_of_staff = const Value.absent(),
    this.capex = const Value.absent(),
    this.business_projection_1 = const Value.absent(),
    this.business_projection_6 = const Value.absent(),
    this.business_projection_12 = const Value.absent(),
    this.business_projection_60 = const Value.absent(),
    this.rating_brand_communication = const Value.absent(),
    this.rating_business_potential = const Value.absent(),
    this.comments = const Value.absent(),
    this.l_id = const Value.absent(),
    this.created_at = const Value.absent(),
    this.created_by = const Value.absent(),
  });
  VerifierResponseModelsCompanion.insert({
    this.payback_month = const Value.absent(),
    this.margin = const Value.absent(),
    this.no_of_staff = const Value.absent(),
    this.capex = const Value.absent(),
    this.business_projection_1 = const Value.absent(),
    this.business_projection_6 = const Value.absent(),
    this.business_projection_12 = const Value.absent(),
    this.business_projection_60 = const Value.absent(),
    this.rating_brand_communication = const Value.absent(),
    this.rating_business_potential = const Value.absent(),
    this.comments = const Value.absent(),
    this.l_id = const Value.absent(),
    this.created_at = const Value.absent(),
    this.created_by = const Value.absent(),
  });
  static Insertable<VerifierResponseModel> custom({
    Expression<String?>? payback_month,
    Expression<String?>? margin,
    Expression<String?>? no_of_staff,
    Expression<String?>? capex,
    Expression<String?>? business_projection_1,
    Expression<String?>? business_projection_6,
    Expression<String?>? business_projection_12,
    Expression<String?>? business_projection_60,
    Expression<String?>? rating_brand_communication,
    Expression<String?>? rating_business_potential,
    Expression<String?>? comments,
    Expression<String?>? l_id,
    Expression<String?>? created_at,
    Expression<String?>? created_by,
  }) {
    return RawValuesInsertable({
      if (payback_month != null) 'payback_month': payback_month,
      if (margin != null) 'margin': margin,
      if (no_of_staff != null) 'no_of_staff': no_of_staff,
      if (capex != null) 'capex': capex,
      if (business_projection_1 != null)
        'business_projection_1': business_projection_1,
      if (business_projection_6 != null)
        'business_projection_6': business_projection_6,
      if (business_projection_12 != null)
        'business_projection_12': business_projection_12,
      if (business_projection_60 != null)
        'business_projection_60': business_projection_60,
      if (rating_brand_communication != null)
        'rating_brand_communication': rating_brand_communication,
      if (rating_business_potential != null)
        'rating_business_potential': rating_business_potential,
      if (comments != null) 'comments': comments,
      if (l_id != null) 'l_id': l_id,
      if (created_at != null) 'created_at': created_at,
      if (created_by != null) 'created_by': created_by,
    });
  }

  VerifierResponseModelsCompanion copyWith(
      {Value<String?>? payback_month,
      Value<String?>? margin,
      Value<String?>? no_of_staff,
      Value<String?>? capex,
      Value<String?>? business_projection_1,
      Value<String?>? business_projection_6,
      Value<String?>? business_projection_12,
      Value<String?>? business_projection_60,
      Value<String?>? rating_brand_communication,
      Value<String?>? rating_business_potential,
      Value<String?>? comments,
      Value<String?>? l_id,
      Value<String?>? created_at,
      Value<String?>? created_by}) {
    return VerifierResponseModelsCompanion(
      payback_month: payback_month ?? this.payback_month,
      margin: margin ?? this.margin,
      no_of_staff: no_of_staff ?? this.no_of_staff,
      capex: capex ?? this.capex,
      business_projection_1:
          business_projection_1 ?? this.business_projection_1,
      business_projection_6:
          business_projection_6 ?? this.business_projection_6,
      business_projection_12:
          business_projection_12 ?? this.business_projection_12,
      business_projection_60:
          business_projection_60 ?? this.business_projection_60,
      rating_brand_communication:
          rating_brand_communication ?? this.rating_brand_communication,
      rating_business_potential:
          rating_business_potential ?? this.rating_business_potential,
      comments: comments ?? this.comments,
      l_id: l_id ?? this.l_id,
      created_at: created_at ?? this.created_at,
      created_by: created_by ?? this.created_by,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (payback_month.present) {
      map['payback_month'] = Variable<String?>(payback_month.value);
    }
    if (margin.present) {
      map['margin'] = Variable<String?>(margin.value);
    }
    if (no_of_staff.present) {
      map['no_of_staff'] = Variable<String?>(no_of_staff.value);
    }
    if (capex.present) {
      map['capex'] = Variable<String?>(capex.value);
    }
    if (business_projection_1.present) {
      map['business_projection_1'] =
          Variable<String?>(business_projection_1.value);
    }
    if (business_projection_6.present) {
      map['business_projection_6'] =
          Variable<String?>(business_projection_6.value);
    }
    if (business_projection_12.present) {
      map['business_projection_12'] =
          Variable<String?>(business_projection_12.value);
    }
    if (business_projection_60.present) {
      map['business_projection_60'] =
          Variable<String?>(business_projection_60.value);
    }
    if (rating_brand_communication.present) {
      map['rating_brand_communication'] =
          Variable<String?>(rating_brand_communication.value);
    }
    if (rating_business_potential.present) {
      map['rating_business_potential'] =
          Variable<String?>(rating_business_potential.value);
    }
    if (comments.present) {
      map['comments'] = Variable<String?>(comments.value);
    }
    if (l_id.present) {
      map['l_id'] = Variable<String?>(l_id.value);
    }
    if (created_at.present) {
      map['created_at'] = Variable<String?>(created_at.value);
    }
    if (created_by.present) {
      map['created_by'] = Variable<String?>(created_by.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VerifierResponseModelsCompanion(')
          ..write('payback_month: $payback_month, ')
          ..write('margin: $margin, ')
          ..write('no_of_staff: $no_of_staff, ')
          ..write('capex: $capex, ')
          ..write('business_projection_1: $business_projection_1, ')
          ..write('business_projection_6: $business_projection_6, ')
          ..write('business_projection_12: $business_projection_12, ')
          ..write('business_projection_60: $business_projection_60, ')
          ..write('rating_brand_communication: $rating_brand_communication, ')
          ..write('rating_business_potential: $rating_business_potential, ')
          ..write('comments: $comments, ')
          ..write('l_id: $l_id, ')
          ..write('created_at: $created_at, ')
          ..write('created_by: $created_by')
          ..write(')'))
        .toString();
  }
}

class $VerifierResponseModelsTable extends VerifierResponseModels
    with TableInfo<$VerifierResponseModelsTable, VerifierResponseModel> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VerifierResponseModelsTable(this.attachedDatabase, [this._alias]);
  final VerificationMeta _payback_monthMeta =
      const VerificationMeta('payback_month');
  @override
  late final GeneratedColumn<String?> paybackMonth = GeneratedColumn<String?>(
      'payback_month', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _marginMeta = const VerificationMeta('margin');
  @override
  late final GeneratedColumn<String?> margin = GeneratedColumn<String?>(
      'margin', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _no_of_staffMeta =
      const VerificationMeta('no_of_staff');
  @override
  late final GeneratedColumn<String?> noOfStaff = GeneratedColumn<String?>(
      'no_of_staff', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _capexMeta = const VerificationMeta('capex');
  @override
  late final GeneratedColumn<String?> capex = GeneratedColumn<String?>(
      'capex', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _business_projection_1Meta =
      const VerificationMeta('business_projection_1');
  @override
  late final GeneratedColumn<String?> businessProjection1 =
      GeneratedColumn<String?>('business_projection_1', aliasedName, true,
          type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _business_projection_6Meta =
      const VerificationMeta('business_projection_6');
  @override
  late final GeneratedColumn<String?> businessProjection6 =
      GeneratedColumn<String?>('business_projection_6', aliasedName, true,
          type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _business_projection_12Meta =
      const VerificationMeta('business_projection_12');
  @override
  late final GeneratedColumn<String?> businessProjection12 =
      GeneratedColumn<String?>('business_projection_12', aliasedName, true,
          type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _business_projection_60Meta =
      const VerificationMeta('business_projection_60');
  @override
  late final GeneratedColumn<String?> businessProjection60 =
      GeneratedColumn<String?>('business_projection_60', aliasedName, true,
          type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _rating_brand_communicationMeta =
      const VerificationMeta('rating_brand_communication');
  @override
  late final GeneratedColumn<String?> ratingBrandCommunication =
      GeneratedColumn<String?>('rating_brand_communication', aliasedName, true,
          type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _rating_business_potentialMeta =
      const VerificationMeta('rating_business_potential');
  @override
  late final GeneratedColumn<String?> ratingBusinessPotential =
      GeneratedColumn<String?>('rating_business_potential', aliasedName, true,
          type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _commentsMeta = const VerificationMeta('comments');
  @override
  late final GeneratedColumn<String?> comments = GeneratedColumn<String?>(
      'comments', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _l_idMeta = const VerificationMeta('l_id');
  @override
  late final GeneratedColumn<String?> lId = GeneratedColumn<String?>(
      'l_id', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _created_atMeta = const VerificationMeta('created_at');
  @override
  late final GeneratedColumn<String?> createdAt = GeneratedColumn<String?>(
      'created_at', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _created_byMeta = const VerificationMeta('created_by');
  @override
  late final GeneratedColumn<String?> createdBy = GeneratedColumn<String?>(
      'created_by', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        paybackMonth,
        margin,
        noOfStaff,
        capex,
        businessProjection1,
        businessProjection6,
        businessProjection12,
        businessProjection60,
        ratingBrandCommunication,
        ratingBusinessPotential,
        comments,
        lId,
        createdAt,
        createdBy
      ];
  @override
  String get aliasedName => _alias ?? 'verifier_response_models';
  @override
  String get actualTableName => 'verifier_response_models';
  @override
  VerificationContext validateIntegrity(
      Insertable<VerifierResponseModel> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('payback_month')) {
      context.handle(
          _payback_monthMeta,
          paybackMonth.isAcceptableOrUnknown(
              data['payback_month']!, _payback_monthMeta));
    }
    if (data.containsKey('margin')) {
      context.handle(_marginMeta,
          margin.isAcceptableOrUnknown(data['margin']!, _marginMeta));
    }
    if (data.containsKey('no_of_staff')) {
      context.handle(
          _no_of_staffMeta,
          noOfStaff.isAcceptableOrUnknown(
              data['no_of_staff']!, _no_of_staffMeta));
    }
    if (data.containsKey('capex')) {
      context.handle(
          _capexMeta, capex.isAcceptableOrUnknown(data['capex']!, _capexMeta));
    }
    if (data.containsKey('business_projection_1')) {
      context.handle(
          _business_projection_1Meta,
          businessProjection1.isAcceptableOrUnknown(
              data['business_projection_1']!, _business_projection_1Meta));
    }
    if (data.containsKey('business_projection_6')) {
      context.handle(
          _business_projection_6Meta,
          businessProjection6.isAcceptableOrUnknown(
              data['business_projection_6']!, _business_projection_6Meta));
    }
    if (data.containsKey('business_projection_12')) {
      context.handle(
          _business_projection_12Meta,
          businessProjection12.isAcceptableOrUnknown(
              data['business_projection_12']!, _business_projection_12Meta));
    }
    if (data.containsKey('business_projection_60')) {
      context.handle(
          _business_projection_60Meta,
          businessProjection60.isAcceptableOrUnknown(
              data['business_projection_60']!, _business_projection_60Meta));
    }
    if (data.containsKey('rating_brand_communication')) {
      context.handle(
          _rating_brand_communicationMeta,
          ratingBrandCommunication.isAcceptableOrUnknown(
              data['rating_brand_communication']!,
              _rating_brand_communicationMeta));
    }
    if (data.containsKey('rating_business_potential')) {
      context.handle(
          _rating_business_potentialMeta,
          ratingBusinessPotential.isAcceptableOrUnknown(
              data['rating_business_potential']!,
              _rating_business_potentialMeta));
    }
    if (data.containsKey('comments')) {
      context.handle(_commentsMeta,
          comments.isAcceptableOrUnknown(data['comments']!, _commentsMeta));
    }
    if (data.containsKey('l_id')) {
      context.handle(
          _l_idMeta, lId.isAcceptableOrUnknown(data['l_id']!, _l_idMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(
          _created_atMeta,
          createdAt.isAcceptableOrUnknown(
              data['created_at']!, _created_atMeta));
    }
    if (data.containsKey('created_by')) {
      context.handle(
          _created_byMeta,
          createdBy.isAcceptableOrUnknown(
              data['created_by']!, _created_byMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {lId};
  @override
  VerifierResponseModel map(Map<String, dynamic> data, {String? tablePrefix}) {
    return VerifierResponseModel.fromData(data, attachedDatabase,
        prefix: tablePrefix != null ? '$tablePrefix.' : null);
  }

  @override
  $VerifierResponseModelsTable createAlias(String alias) {
    return $VerifierResponseModelsTable(attachedDatabase, alias);
  }
}

class ScheduleMeetingModel extends DataClass
    implements Insertable<ScheduleMeetingModel> {
  final String? sm_id;
  final String? ls_id;
  final String? sm_by;
  final String? l_id;
  final String? sm_to;
  final String? sm_time;
  final String? sm_date;
  final String? sm_status;
  ScheduleMeetingModel(
      {this.sm_id,
      this.ls_id,
      this.sm_by,
      this.l_id,
      this.sm_to,
      this.sm_time,
      this.sm_date,
      this.sm_status});
  factory ScheduleMeetingModel.fromData(
      Map<String, dynamic> data, GeneratedDatabase db,
      {String? prefix}) {
    final effectivePrefix = prefix ?? '';
    return ScheduleMeetingModel(
      sm_id: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}sm_id']),
      ls_id: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}ls_id']),
      sm_by: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}sm_by']),
      l_id: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}l_id']),
      sm_to: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}sm_to']),
      sm_time: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}sm_time']),
      sm_date: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}sm_date']),
      sm_status: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}sm_status']),
    );
  }
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || sm_id != null) {
      map['sm_id'] = Variable<String?>(sm_id);
    }
    if (!nullToAbsent || ls_id != null) {
      map['ls_id'] = Variable<String?>(ls_id);
    }
    if (!nullToAbsent || sm_by != null) {
      map['sm_by'] = Variable<String?>(sm_by);
    }
    if (!nullToAbsent || l_id != null) {
      map['l_id'] = Variable<String?>(l_id);
    }
    if (!nullToAbsent || sm_to != null) {
      map['sm_to'] = Variable<String?>(sm_to);
    }
    if (!nullToAbsent || sm_time != null) {
      map['sm_time'] = Variable<String?>(sm_time);
    }
    if (!nullToAbsent || sm_date != null) {
      map['sm_date'] = Variable<String?>(sm_date);
    }
    if (!nullToAbsent || sm_status != null) {
      map['sm_status'] = Variable<String?>(sm_status);
    }
    return map;
  }

  ScheduleMeetingModelsCompanion toCompanion(bool nullToAbsent) {
    return ScheduleMeetingModelsCompanion(
      sm_id:
          sm_id == null && nullToAbsent ? const Value.absent() : Value(sm_id),
      ls_id:
          ls_id == null && nullToAbsent ? const Value.absent() : Value(ls_id),
      sm_by:
          sm_by == null && nullToAbsent ? const Value.absent() : Value(sm_by),
      l_id: l_id == null && nullToAbsent ? const Value.absent() : Value(l_id),
      sm_to:
          sm_to == null && nullToAbsent ? const Value.absent() : Value(sm_to),
      sm_time: sm_time == null && nullToAbsent
          ? const Value.absent()
          : Value(sm_time),
      sm_date: sm_date == null && nullToAbsent
          ? const Value.absent()
          : Value(sm_date),
      sm_status: sm_status == null && nullToAbsent
          ? const Value.absent()
          : Value(sm_status),
    );
  }

  factory ScheduleMeetingModel.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= moorRuntimeOptions.defaultSerializer;
    return ScheduleMeetingModel(
      sm_id: serializer.fromJson<String?>(json['sm_id']),
      ls_id: serializer.fromJson<String?>(json['ls_id']),
      sm_by: serializer.fromJson<String?>(json['sm_by']),
      l_id: serializer.fromJson<String?>(json['l_id']),
      sm_to: serializer.fromJson<String?>(json['sm_to']),
      sm_time: serializer.fromJson<String?>(json['sm_time']),
      sm_date: serializer.fromJson<String?>(json['sm_date']),
      sm_status: serializer.fromJson<String?>(json['sm_status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= moorRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'sm_id': serializer.toJson<String?>(sm_id),
      'ls_id': serializer.toJson<String?>(ls_id),
      'sm_by': serializer.toJson<String?>(sm_by),
      'l_id': serializer.toJson<String?>(l_id),
      'sm_to': serializer.toJson<String?>(sm_to),
      'sm_time': serializer.toJson<String?>(sm_time),
      'sm_date': serializer.toJson<String?>(sm_date),
      'sm_status': serializer.toJson<String?>(sm_status),
    };
  }

  ScheduleMeetingModel copyWith(
          {String? sm_id,
          String? ls_id,
          String? sm_by,
          String? l_id,
          String? sm_to,
          String? sm_time,
          String? sm_date,
          String? sm_status}) =>
      ScheduleMeetingModel(
        sm_id: sm_id ?? this.sm_id,
        ls_id: ls_id ?? this.ls_id,
        sm_by: sm_by ?? this.sm_by,
        l_id: l_id ?? this.l_id,
        sm_to: sm_to ?? this.sm_to,
        sm_time: sm_time ?? this.sm_time,
        sm_date: sm_date ?? this.sm_date,
        sm_status: sm_status ?? this.sm_status,
      );
  @override
  String toString() {
    return (StringBuffer('ScheduleMeetingModel(')
          ..write('sm_id: $sm_id, ')
          ..write('ls_id: $ls_id, ')
          ..write('sm_by: $sm_by, ')
          ..write('l_id: $l_id, ')
          ..write('sm_to: $sm_to, ')
          ..write('sm_time: $sm_time, ')
          ..write('sm_date: $sm_date, ')
          ..write('sm_status: $sm_status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      sm_id, ls_id, sm_by, l_id, sm_to, sm_time, sm_date, sm_status);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ScheduleMeetingModel &&
          other.sm_id == this.sm_id &&
          other.ls_id == this.ls_id &&
          other.sm_by == this.sm_by &&
          other.l_id == this.l_id &&
          other.sm_to == this.sm_to &&
          other.sm_time == this.sm_time &&
          other.sm_date == this.sm_date &&
          other.sm_status == this.sm_status);
}

class ScheduleMeetingModelsCompanion
    extends UpdateCompanion<ScheduleMeetingModel> {
  final Value<String?> sm_id;
  final Value<String?> ls_id;
  final Value<String?> sm_by;
  final Value<String?> l_id;
  final Value<String?> sm_to;
  final Value<String?> sm_time;
  final Value<String?> sm_date;
  final Value<String?> sm_status;
  const ScheduleMeetingModelsCompanion({
    this.sm_id = const Value.absent(),
    this.ls_id = const Value.absent(),
    this.sm_by = const Value.absent(),
    this.l_id = const Value.absent(),
    this.sm_to = const Value.absent(),
    this.sm_time = const Value.absent(),
    this.sm_date = const Value.absent(),
    this.sm_status = const Value.absent(),
  });
  ScheduleMeetingModelsCompanion.insert({
    this.sm_id = const Value.absent(),
    this.ls_id = const Value.absent(),
    this.sm_by = const Value.absent(),
    this.l_id = const Value.absent(),
    this.sm_to = const Value.absent(),
    this.sm_time = const Value.absent(),
    this.sm_date = const Value.absent(),
    this.sm_status = const Value.absent(),
  });
  static Insertable<ScheduleMeetingModel> custom({
    Expression<String?>? sm_id,
    Expression<String?>? ls_id,
    Expression<String?>? sm_by,
    Expression<String?>? l_id,
    Expression<String?>? sm_to,
    Expression<String?>? sm_time,
    Expression<String?>? sm_date,
    Expression<String?>? sm_status,
  }) {
    return RawValuesInsertable({
      if (sm_id != null) 'sm_id': sm_id,
      if (ls_id != null) 'ls_id': ls_id,
      if (sm_by != null) 'sm_by': sm_by,
      if (l_id != null) 'l_id': l_id,
      if (sm_to != null) 'sm_to': sm_to,
      if (sm_time != null) 'sm_time': sm_time,
      if (sm_date != null) 'sm_date': sm_date,
      if (sm_status != null) 'sm_status': sm_status,
    });
  }

  ScheduleMeetingModelsCompanion copyWith(
      {Value<String?>? sm_id,
      Value<String?>? ls_id,
      Value<String?>? sm_by,
      Value<String?>? l_id,
      Value<String?>? sm_to,
      Value<String?>? sm_time,
      Value<String?>? sm_date,
      Value<String?>? sm_status}) {
    return ScheduleMeetingModelsCompanion(
      sm_id: sm_id ?? this.sm_id,
      ls_id: ls_id ?? this.ls_id,
      sm_by: sm_by ?? this.sm_by,
      l_id: l_id ?? this.l_id,
      sm_to: sm_to ?? this.sm_to,
      sm_time: sm_time ?? this.sm_time,
      sm_date: sm_date ?? this.sm_date,
      sm_status: sm_status ?? this.sm_status,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (sm_id.present) {
      map['sm_id'] = Variable<String?>(sm_id.value);
    }
    if (ls_id.present) {
      map['ls_id'] = Variable<String?>(ls_id.value);
    }
    if (sm_by.present) {
      map['sm_by'] = Variable<String?>(sm_by.value);
    }
    if (l_id.present) {
      map['l_id'] = Variable<String?>(l_id.value);
    }
    if (sm_to.present) {
      map['sm_to'] = Variable<String?>(sm_to.value);
    }
    if (sm_time.present) {
      map['sm_time'] = Variable<String?>(sm_time.value);
    }
    if (sm_date.present) {
      map['sm_date'] = Variable<String?>(sm_date.value);
    }
    if (sm_status.present) {
      map['sm_status'] = Variable<String?>(sm_status.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ScheduleMeetingModelsCompanion(')
          ..write('sm_id: $sm_id, ')
          ..write('ls_id: $ls_id, ')
          ..write('sm_by: $sm_by, ')
          ..write('l_id: $l_id, ')
          ..write('sm_to: $sm_to, ')
          ..write('sm_time: $sm_time, ')
          ..write('sm_date: $sm_date, ')
          ..write('sm_status: $sm_status')
          ..write(')'))
        .toString();
  }
}

class $ScheduleMeetingModelsTable extends ScheduleMeetingModels
    with TableInfo<$ScheduleMeetingModelsTable, ScheduleMeetingModel> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ScheduleMeetingModelsTable(this.attachedDatabase, [this._alias]);
  final VerificationMeta _sm_idMeta = const VerificationMeta('sm_id');
  @override
  late final GeneratedColumn<String?> smId = GeneratedColumn<String?>(
      'sm_id', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _ls_idMeta = const VerificationMeta('ls_id');
  @override
  late final GeneratedColumn<String?> lsId = GeneratedColumn<String?>(
      'ls_id', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _sm_byMeta = const VerificationMeta('sm_by');
  @override
  late final GeneratedColumn<String?> smBy = GeneratedColumn<String?>(
      'sm_by', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _l_idMeta = const VerificationMeta('l_id');
  @override
  late final GeneratedColumn<String?> lId = GeneratedColumn<String?>(
      'l_id', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _sm_toMeta = const VerificationMeta('sm_to');
  @override
  late final GeneratedColumn<String?> smTo = GeneratedColumn<String?>(
      'sm_to', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _sm_timeMeta = const VerificationMeta('sm_time');
  @override
  late final GeneratedColumn<String?> smTime = GeneratedColumn<String?>(
      'sm_time', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _sm_dateMeta = const VerificationMeta('sm_date');
  @override
  late final GeneratedColumn<String?> smDate = GeneratedColumn<String?>(
      'sm_date', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  final VerificationMeta _sm_statusMeta = const VerificationMeta('sm_status');
  @override
  late final GeneratedColumn<String?> smStatus = GeneratedColumn<String?>(
      'sm_status', aliasedName, true,
      type: const StringType(), requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [smId, lsId, smBy, lId, smTo, smTime, smDate, smStatus];
  @override
  String get aliasedName => _alias ?? 'schedule_meeting_models';
  @override
  String get actualTableName => 'schedule_meeting_models';
  @override
  VerificationContext validateIntegrity(
      Insertable<ScheduleMeetingModel> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('sm_id')) {
      context.handle(
          _sm_idMeta, smId.isAcceptableOrUnknown(data['sm_id']!, _sm_idMeta));
    }
    if (data.containsKey('ls_id')) {
      context.handle(
          _ls_idMeta, lsId.isAcceptableOrUnknown(data['ls_id']!, _ls_idMeta));
    }
    if (data.containsKey('sm_by')) {
      context.handle(
          _sm_byMeta, smBy.isAcceptableOrUnknown(data['sm_by']!, _sm_byMeta));
    }
    if (data.containsKey('l_id')) {
      context.handle(
          _l_idMeta, lId.isAcceptableOrUnknown(data['l_id']!, _l_idMeta));
    }
    if (data.containsKey('sm_to')) {
      context.handle(
          _sm_toMeta, smTo.isAcceptableOrUnknown(data['sm_to']!, _sm_toMeta));
    }
    if (data.containsKey('sm_time')) {
      context.handle(_sm_timeMeta,
          smTime.isAcceptableOrUnknown(data['sm_time']!, _sm_timeMeta));
    }
    if (data.containsKey('sm_date')) {
      context.handle(_sm_dateMeta,
          smDate.isAcceptableOrUnknown(data['sm_date']!, _sm_dateMeta));
    }
    if (data.containsKey('sm_status')) {
      context.handle(_sm_statusMeta,
          smStatus.isAcceptableOrUnknown(data['sm_status']!, _sm_statusMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {lId};
  @override
  ScheduleMeetingModel map(Map<String, dynamic> data, {String? tablePrefix}) {
    return ScheduleMeetingModel.fromData(data, attachedDatabase,
        prefix: tablePrefix != null ? '$tablePrefix.' : null);
  }

  @override
  $ScheduleMeetingModelsTable createAlias(String alias) {
    return $ScheduleMeetingModelsTable(attachedDatabase, alias);
  }
}

class BrokerSurveyModel extends DataClass
    implements Insertable<BrokerSurveyModel> {
  final String lsbId;
  final String lId;
  final String bqId;
  final String lsbAnswer;
  final String lsbAnswerWithMarks;
  final String lsbScore;
  final String lsbBy;
  final String lsbTime;
  BrokerSurveyModel(
      {required this.lsbId,
      required this.lId,
      required this.bqId,
      required this.lsbAnswer,
      required this.lsbAnswerWithMarks,
      required this.lsbScore,
      required this.lsbBy,
      required this.lsbTime});
  factory BrokerSurveyModel.fromData(
      Map<String, dynamic> data, GeneratedDatabase db,
      {String? prefix}) {
    final effectivePrefix = prefix ?? '';
    return BrokerSurveyModel(
      lsbId: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}lsb_id'])!,
      lId: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}l_id'])!,
      bqId: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}bq_id'])!,
      lsbAnswer: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}lsb_answer'])!,
      lsbAnswerWithMarks: const StringType().mapFromDatabaseResponse(
          data['${effectivePrefix}lsb_answer_with_marks'])!,
      lsbScore: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}lsb_score'])!,
      lsbBy: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}lsb_by'])!,
      lsbTime: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}lsb_time'])!,
    );
  }
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['lsb_id'] = Variable<String>(lsbId);
    map['l_id'] = Variable<String>(lId);
    map['bq_id'] = Variable<String>(bqId);
    map['lsb_answer'] = Variable<String>(lsbAnswer);
    map['lsb_answer_with_marks'] = Variable<String>(lsbAnswerWithMarks);
    map['lsb_score'] = Variable<String>(lsbScore);
    map['lsb_by'] = Variable<String>(lsbBy);
    map['lsb_time'] = Variable<String>(lsbTime);
    return map;
  }

  BrokerSurveyModelsCompanion toCompanion(bool nullToAbsent) {
    return BrokerSurveyModelsCompanion(
      lsbId: Value(lsbId),
      lId: Value(lId),
      bqId: Value(bqId),
      lsbAnswer: Value(lsbAnswer),
      lsbAnswerWithMarks: Value(lsbAnswerWithMarks),
      lsbScore: Value(lsbScore),
      lsbBy: Value(lsbBy),
      lsbTime: Value(lsbTime),
    );
  }

  factory BrokerSurveyModel.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= moorRuntimeOptions.defaultSerializer;
    return BrokerSurveyModel(
      lsbId: serializer.fromJson<String>(json['lsbId']),
      lId: serializer.fromJson<String>(json['lId']),
      bqId: serializer.fromJson<String>(json['bqId']),
      lsbAnswer: serializer.fromJson<String>(json['lsbAnswer']),
      lsbAnswerWithMarks:
          serializer.fromJson<String>(json['lsbAnswerWithMarks']),
      lsbScore: serializer.fromJson<String>(json['lsbScore']),
      lsbBy: serializer.fromJson<String>(json['lsbBy']),
      lsbTime: serializer.fromJson<String>(json['lsbTime']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= moorRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'lsbId': serializer.toJson<String>(lsbId),
      'lId': serializer.toJson<String>(lId),
      'bqId': serializer.toJson<String>(bqId),
      'lsbAnswer': serializer.toJson<String>(lsbAnswer),
      'lsbAnswerWithMarks': serializer.toJson<String>(lsbAnswerWithMarks),
      'lsbScore': serializer.toJson<String>(lsbScore),
      'lsbBy': serializer.toJson<String>(lsbBy),
      'lsbTime': serializer.toJson<String>(lsbTime),
    };
  }

  BrokerSurveyModel copyWith(
          {String? lsbId,
          String? lId,
          String? bqId,
          String? lsbAnswer,
          String? lsbAnswerWithMarks,
          String? lsbScore,
          String? lsbBy,
          String? lsbTime}) =>
      BrokerSurveyModel(
        lsbId: lsbId ?? this.lsbId,
        lId: lId ?? this.lId,
        bqId: bqId ?? this.bqId,
        lsbAnswer: lsbAnswer ?? this.lsbAnswer,
        lsbAnswerWithMarks: lsbAnswerWithMarks ?? this.lsbAnswerWithMarks,
        lsbScore: lsbScore ?? this.lsbScore,
        lsbBy: lsbBy ?? this.lsbBy,
        lsbTime: lsbTime ?? this.lsbTime,
      );
  @override
  String toString() {
    return (StringBuffer('BrokerSurveyModel(')
          ..write('lsbId: $lsbId, ')
          ..write('lId: $lId, ')
          ..write('bqId: $bqId, ')
          ..write('lsbAnswer: $lsbAnswer, ')
          ..write('lsbAnswerWithMarks: $lsbAnswerWithMarks, ')
          ..write('lsbScore: $lsbScore, ')
          ..write('lsbBy: $lsbBy, ')
          ..write('lsbTime: $lsbTime')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(lsbId, lId, bqId, lsbAnswer,
      lsbAnswerWithMarks, lsbScore, lsbBy, lsbTime);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BrokerSurveyModel &&
          other.lsbId == this.lsbId &&
          other.lId == this.lId &&
          other.bqId == this.bqId &&
          other.lsbAnswer == this.lsbAnswer &&
          other.lsbAnswerWithMarks == this.lsbAnswerWithMarks &&
          other.lsbScore == this.lsbScore &&
          other.lsbBy == this.lsbBy &&
          other.lsbTime == this.lsbTime);
}

class BrokerSurveyModelsCompanion extends UpdateCompanion<BrokerSurveyModel> {
  final Value<String> lsbId;
  final Value<String> lId;
  final Value<String> bqId;
  final Value<String> lsbAnswer;
  final Value<String> lsbAnswerWithMarks;
  final Value<String> lsbScore;
  final Value<String> lsbBy;
  final Value<String> lsbTime;
  const BrokerSurveyModelsCompanion({
    this.lsbId = const Value.absent(),
    this.lId = const Value.absent(),
    this.bqId = const Value.absent(),
    this.lsbAnswer = const Value.absent(),
    this.lsbAnswerWithMarks = const Value.absent(),
    this.lsbScore = const Value.absent(),
    this.lsbBy = const Value.absent(),
    this.lsbTime = const Value.absent(),
  });
  BrokerSurveyModelsCompanion.insert({
    required String lsbId,
    required String lId,
    required String bqId,
    required String lsbAnswer,
    required String lsbAnswerWithMarks,
    required String lsbScore,
    required String lsbBy,
    required String lsbTime,
  })  : lsbId = Value(lsbId),
        lId = Value(lId),
        bqId = Value(bqId),
        lsbAnswer = Value(lsbAnswer),
        lsbAnswerWithMarks = Value(lsbAnswerWithMarks),
        lsbScore = Value(lsbScore),
        lsbBy = Value(lsbBy),
        lsbTime = Value(lsbTime);
  static Insertable<BrokerSurveyModel> custom({
    Expression<String>? lsbId,
    Expression<String>? lId,
    Expression<String>? bqId,
    Expression<String>? lsbAnswer,
    Expression<String>? lsbAnswerWithMarks,
    Expression<String>? lsbScore,
    Expression<String>? lsbBy,
    Expression<String>? lsbTime,
  }) {
    return RawValuesInsertable({
      if (lsbId != null) 'lsb_id': lsbId,
      if (lId != null) 'l_id': lId,
      if (bqId != null) 'bq_id': bqId,
      if (lsbAnswer != null) 'lsb_answer': lsbAnswer,
      if (lsbAnswerWithMarks != null)
        'lsb_answer_with_marks': lsbAnswerWithMarks,
      if (lsbScore != null) 'lsb_score': lsbScore,
      if (lsbBy != null) 'lsb_by': lsbBy,
      if (lsbTime != null) 'lsb_time': lsbTime,
    });
  }

  BrokerSurveyModelsCompanion copyWith(
      {Value<String>? lsbId,
      Value<String>? lId,
      Value<String>? bqId,
      Value<String>? lsbAnswer,
      Value<String>? lsbAnswerWithMarks,
      Value<String>? lsbScore,
      Value<String>? lsbBy,
      Value<String>? lsbTime}) {
    return BrokerSurveyModelsCompanion(
      lsbId: lsbId ?? this.lsbId,
      lId: lId ?? this.lId,
      bqId: bqId ?? this.bqId,
      lsbAnswer: lsbAnswer ?? this.lsbAnswer,
      lsbAnswerWithMarks: lsbAnswerWithMarks ?? this.lsbAnswerWithMarks,
      lsbScore: lsbScore ?? this.lsbScore,
      lsbBy: lsbBy ?? this.lsbBy,
      lsbTime: lsbTime ?? this.lsbTime,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (lsbId.present) {
      map['lsb_id'] = Variable<String>(lsbId.value);
    }
    if (lId.present) {
      map['l_id'] = Variable<String>(lId.value);
    }
    if (bqId.present) {
      map['bq_id'] = Variable<String>(bqId.value);
    }
    if (lsbAnswer.present) {
      map['lsb_answer'] = Variable<String>(lsbAnswer.value);
    }
    if (lsbAnswerWithMarks.present) {
      map['lsb_answer_with_marks'] = Variable<String>(lsbAnswerWithMarks.value);
    }
    if (lsbScore.present) {
      map['lsb_score'] = Variable<String>(lsbScore.value);
    }
    if (lsbBy.present) {
      map['lsb_by'] = Variable<String>(lsbBy.value);
    }
    if (lsbTime.present) {
      map['lsb_time'] = Variable<String>(lsbTime.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BrokerSurveyModelsCompanion(')
          ..write('lsbId: $lsbId, ')
          ..write('lId: $lId, ')
          ..write('bqId: $bqId, ')
          ..write('lsbAnswer: $lsbAnswer, ')
          ..write('lsbAnswerWithMarks: $lsbAnswerWithMarks, ')
          ..write('lsbScore: $lsbScore, ')
          ..write('lsbBy: $lsbBy, ')
          ..write('lsbTime: $lsbTime')
          ..write(')'))
        .toString();
  }
}

class $BrokerSurveyModelsTable extends BrokerSurveyModels
    with TableInfo<$BrokerSurveyModelsTable, BrokerSurveyModel> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BrokerSurveyModelsTable(this.attachedDatabase, [this._alias]);
  final VerificationMeta _lsbIdMeta = const VerificationMeta('lsbId');
  @override
  late final GeneratedColumn<String?> lsbId = GeneratedColumn<String?>(
      'lsb_id', aliasedName, false,
      type: const StringType(), requiredDuringInsert: true);
  final VerificationMeta _lIdMeta = const VerificationMeta('lId');
  @override
  late final GeneratedColumn<String?> lId = GeneratedColumn<String?>(
      'l_id', aliasedName, false,
      type: const StringType(), requiredDuringInsert: true);
  final VerificationMeta _bqIdMeta = const VerificationMeta('bqId');
  @override
  late final GeneratedColumn<String?> bqId = GeneratedColumn<String?>(
      'bq_id', aliasedName, false,
      type: const StringType(), requiredDuringInsert: true);
  final VerificationMeta _lsbAnswerMeta = const VerificationMeta('lsbAnswer');
  @override
  late final GeneratedColumn<String?> lsbAnswer = GeneratedColumn<String?>(
      'lsb_answer', aliasedName, false,
      type: const StringType(), requiredDuringInsert: true);
  final VerificationMeta _lsbAnswerWithMarksMeta =
      const VerificationMeta('lsbAnswerWithMarks');
  @override
  late final GeneratedColumn<String?> lsbAnswerWithMarks =
      GeneratedColumn<String?>('lsb_answer_with_marks', aliasedName, false,
          type: const StringType(), requiredDuringInsert: true);
  final VerificationMeta _lsbScoreMeta = const VerificationMeta('lsbScore');
  @override
  late final GeneratedColumn<String?> lsbScore = GeneratedColumn<String?>(
      'lsb_score', aliasedName, false,
      type: const StringType(), requiredDuringInsert: true);
  final VerificationMeta _lsbByMeta = const VerificationMeta('lsbBy');
  @override
  late final GeneratedColumn<String?> lsbBy = GeneratedColumn<String?>(
      'lsb_by', aliasedName, false,
      type: const StringType(), requiredDuringInsert: true);
  final VerificationMeta _lsbTimeMeta = const VerificationMeta('lsbTime');
  @override
  late final GeneratedColumn<String?> lsbTime = GeneratedColumn<String?>(
      'lsb_time', aliasedName, false,
      type: const StringType(), requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        lsbId,
        lId,
        bqId,
        lsbAnswer,
        lsbAnswerWithMarks,
        lsbScore,
        lsbBy,
        lsbTime
      ];
  @override
  String get aliasedName => _alias ?? 'broker_survey_models';
  @override
  String get actualTableName => 'broker_survey_models';
  @override
  VerificationContext validateIntegrity(Insertable<BrokerSurveyModel> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('lsb_id')) {
      context.handle(
          _lsbIdMeta, lsbId.isAcceptableOrUnknown(data['lsb_id']!, _lsbIdMeta));
    } else if (isInserting) {
      context.missing(_lsbIdMeta);
    }
    if (data.containsKey('l_id')) {
      context.handle(
          _lIdMeta, lId.isAcceptableOrUnknown(data['l_id']!, _lIdMeta));
    } else if (isInserting) {
      context.missing(_lIdMeta);
    }
    if (data.containsKey('bq_id')) {
      context.handle(
          _bqIdMeta, bqId.isAcceptableOrUnknown(data['bq_id']!, _bqIdMeta));
    } else if (isInserting) {
      context.missing(_bqIdMeta);
    }
    if (data.containsKey('lsb_answer')) {
      context.handle(_lsbAnswerMeta,
          lsbAnswer.isAcceptableOrUnknown(data['lsb_answer']!, _lsbAnswerMeta));
    } else if (isInserting) {
      context.missing(_lsbAnswerMeta);
    }
    if (data.containsKey('lsb_answer_with_marks')) {
      context.handle(
          _lsbAnswerWithMarksMeta,
          lsbAnswerWithMarks.isAcceptableOrUnknown(
              data['lsb_answer_with_marks']!, _lsbAnswerWithMarksMeta));
    } else if (isInserting) {
      context.missing(_lsbAnswerWithMarksMeta);
    }
    if (data.containsKey('lsb_score')) {
      context.handle(_lsbScoreMeta,
          lsbScore.isAcceptableOrUnknown(data['lsb_score']!, _lsbScoreMeta));
    } else if (isInserting) {
      context.missing(_lsbScoreMeta);
    }
    if (data.containsKey('lsb_by')) {
      context.handle(
          _lsbByMeta, lsbBy.isAcceptableOrUnknown(data['lsb_by']!, _lsbByMeta));
    } else if (isInserting) {
      context.missing(_lsbByMeta);
    }
    if (data.containsKey('lsb_time')) {
      context.handle(_lsbTimeMeta,
          lsbTime.isAcceptableOrUnknown(data['lsb_time']!, _lsbTimeMeta));
    } else if (isInserting) {
      context.missing(_lsbTimeMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {lId};
  @override
  BrokerSurveyModel map(Map<String, dynamic> data, {String? tablePrefix}) {
    return BrokerSurveyModel.fromData(data, attachedDatabase,
        prefix: tablePrefix != null ? '$tablePrefix.' : null);
  }

  @override
  $BrokerSurveyModelsTable createAlias(String alias) {
    return $BrokerSurveyModelsTable(attachedDatabase, alias);
  }
}

class AnalyserSurveyModel extends DataClass
    implements Insertable<AnalyserSurveyModel> {
  final String lsaId;
  final String lId;
  final String aqId;
  final String lsaAnswer;
  final String lsaAnswerWithMarks;
  final String lsaScore;
  final String lsaBy;
  final String lsaTime;
  final String lsaRemark;
  AnalyserSurveyModel(
      {required this.lsaId,
      required this.lId,
      required this.aqId,
      required this.lsaAnswer,
      required this.lsaAnswerWithMarks,
      required this.lsaScore,
      required this.lsaBy,
      required this.lsaTime,
      required this.lsaRemark});
  factory AnalyserSurveyModel.fromData(
      Map<String, dynamic> data, GeneratedDatabase db,
      {String? prefix}) {
    final effectivePrefix = prefix ?? '';
    return AnalyserSurveyModel(
      lsaId: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}lsa_id'])!,
      lId: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}l_id'])!,
      aqId: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}aq_id'])!,
      lsaAnswer: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}lsa_answer'])!,
      lsaAnswerWithMarks: const StringType().mapFromDatabaseResponse(
          data['${effectivePrefix}lsa_answer_with_marks'])!,
      lsaScore: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}lsa_score'])!,
      lsaBy: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}lsa_by'])!,
      lsaTime: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}lsa_time'])!,
      lsaRemark: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}lsa_remark'])!,
    );
  }
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['lsa_id'] = Variable<String>(lsaId);
    map['l_id'] = Variable<String>(lId);
    map['aq_id'] = Variable<String>(aqId);
    map['lsa_answer'] = Variable<String>(lsaAnswer);
    map['lsa_answer_with_marks'] = Variable<String>(lsaAnswerWithMarks);
    map['lsa_score'] = Variable<String>(lsaScore);
    map['lsa_by'] = Variable<String>(lsaBy);
    map['lsa_time'] = Variable<String>(lsaTime);
    map['lsa_remark'] = Variable<String>(lsaRemark);
    return map;
  }

  AnalyserSurveyModelsCompanion toCompanion(bool nullToAbsent) {
    return AnalyserSurveyModelsCompanion(
      lsaId: Value(lsaId),
      lId: Value(lId),
      aqId: Value(aqId),
      lsaAnswer: Value(lsaAnswer),
      lsaAnswerWithMarks: Value(lsaAnswerWithMarks),
      lsaScore: Value(lsaScore),
      lsaBy: Value(lsaBy),
      lsaTime: Value(lsaTime),
      lsaRemark: Value(lsaRemark),
    );
  }

  factory AnalyserSurveyModel.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= moorRuntimeOptions.defaultSerializer;
    return AnalyserSurveyModel(
      lsaId: serializer.fromJson<String>(json['lsaId']),
      lId: serializer.fromJson<String>(json['lId']),
      aqId: serializer.fromJson<String>(json['aqId']),
      lsaAnswer: serializer.fromJson<String>(json['lsaAnswer']),
      lsaAnswerWithMarks:
          serializer.fromJson<String>(json['lsaAnswerWithMarks']),
      lsaScore: serializer.fromJson<String>(json['lsaScore']),
      lsaBy: serializer.fromJson<String>(json['lsaBy']),
      lsaTime: serializer.fromJson<String>(json['lsaTime']),
      lsaRemark: serializer.fromJson<String>(json['lsaRemark']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= moorRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'lsaId': serializer.toJson<String>(lsaId),
      'lId': serializer.toJson<String>(lId),
      'aqId': serializer.toJson<String>(aqId),
      'lsaAnswer': serializer.toJson<String>(lsaAnswer),
      'lsaAnswerWithMarks': serializer.toJson<String>(lsaAnswerWithMarks),
      'lsaScore': serializer.toJson<String>(lsaScore),
      'lsaBy': serializer.toJson<String>(lsaBy),
      'lsaTime': serializer.toJson<String>(lsaTime),
      'lsaRemark': serializer.toJson<String>(lsaRemark),
    };
  }

  AnalyserSurveyModel copyWith(
          {String? lsaId,
          String? lId,
          String? aqId,
          String? lsaAnswer,
          String? lsaAnswerWithMarks,
          String? lsaScore,
          String? lsaBy,
          String? lsaTime,
          String? lsaRemark}) =>
      AnalyserSurveyModel(
        lsaId: lsaId ?? this.lsaId,
        lId: lId ?? this.lId,
        aqId: aqId ?? this.aqId,
        lsaAnswer: lsaAnswer ?? this.lsaAnswer,
        lsaAnswerWithMarks: lsaAnswerWithMarks ?? this.lsaAnswerWithMarks,
        lsaScore: lsaScore ?? this.lsaScore,
        lsaBy: lsaBy ?? this.lsaBy,
        lsaTime: lsaTime ?? this.lsaTime,
        lsaRemark: lsaRemark ?? this.lsaRemark,
      );
  @override
  String toString() {
    return (StringBuffer('AnalyserSurveyModel(')
          ..write('lsaId: $lsaId, ')
          ..write('lId: $lId, ')
          ..write('aqId: $aqId, ')
          ..write('lsaAnswer: $lsaAnswer, ')
          ..write('lsaAnswerWithMarks: $lsaAnswerWithMarks, ')
          ..write('lsaScore: $lsaScore, ')
          ..write('lsaBy: $lsaBy, ')
          ..write('lsaTime: $lsaTime, ')
          ..write('lsaRemark: $lsaRemark')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(lsaId, lId, aqId, lsaAnswer,
      lsaAnswerWithMarks, lsaScore, lsaBy, lsaTime, lsaRemark);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AnalyserSurveyModel &&
          other.lsaId == this.lsaId &&
          other.lId == this.lId &&
          other.aqId == this.aqId &&
          other.lsaAnswer == this.lsaAnswer &&
          other.lsaAnswerWithMarks == this.lsaAnswerWithMarks &&
          other.lsaScore == this.lsaScore &&
          other.lsaBy == this.lsaBy &&
          other.lsaTime == this.lsaTime &&
          other.lsaRemark == this.lsaRemark);
}

class AnalyserSurveyModelsCompanion
    extends UpdateCompanion<AnalyserSurveyModel> {
  final Value<String> lsaId;
  final Value<String> lId;
  final Value<String> aqId;
  final Value<String> lsaAnswer;
  final Value<String> lsaAnswerWithMarks;
  final Value<String> lsaScore;
  final Value<String> lsaBy;
  final Value<String> lsaTime;
  final Value<String> lsaRemark;
  const AnalyserSurveyModelsCompanion({
    this.lsaId = const Value.absent(),
    this.lId = const Value.absent(),
    this.aqId = const Value.absent(),
    this.lsaAnswer = const Value.absent(),
    this.lsaAnswerWithMarks = const Value.absent(),
    this.lsaScore = const Value.absent(),
    this.lsaBy = const Value.absent(),
    this.lsaTime = const Value.absent(),
    this.lsaRemark = const Value.absent(),
  });
  AnalyserSurveyModelsCompanion.insert({
    required String lsaId,
    required String lId,
    required String aqId,
    required String lsaAnswer,
    required String lsaAnswerWithMarks,
    required String lsaScore,
    required String lsaBy,
    required String lsaTime,
    required String lsaRemark,
  })  : lsaId = Value(lsaId),
        lId = Value(lId),
        aqId = Value(aqId),
        lsaAnswer = Value(lsaAnswer),
        lsaAnswerWithMarks = Value(lsaAnswerWithMarks),
        lsaScore = Value(lsaScore),
        lsaBy = Value(lsaBy),
        lsaTime = Value(lsaTime),
        lsaRemark = Value(lsaRemark);
  static Insertable<AnalyserSurveyModel> custom({
    Expression<String>? lsaId,
    Expression<String>? lId,
    Expression<String>? aqId,
    Expression<String>? lsaAnswer,
    Expression<String>? lsaAnswerWithMarks,
    Expression<String>? lsaScore,
    Expression<String>? lsaBy,
    Expression<String>? lsaTime,
    Expression<String>? lsaRemark,
  }) {
    return RawValuesInsertable({
      if (lsaId != null) 'lsa_id': lsaId,
      if (lId != null) 'l_id': lId,
      if (aqId != null) 'aq_id': aqId,
      if (lsaAnswer != null) 'lsa_answer': lsaAnswer,
      if (lsaAnswerWithMarks != null)
        'lsa_answer_with_marks': lsaAnswerWithMarks,
      if (lsaScore != null) 'lsa_score': lsaScore,
      if (lsaBy != null) 'lsa_by': lsaBy,
      if (lsaTime != null) 'lsa_time': lsaTime,
      if (lsaRemark != null) 'lsa_remark': lsaRemark,
    });
  }

  AnalyserSurveyModelsCompanion copyWith(
      {Value<String>? lsaId,
      Value<String>? lId,
      Value<String>? aqId,
      Value<String>? lsaAnswer,
      Value<String>? lsaAnswerWithMarks,
      Value<String>? lsaScore,
      Value<String>? lsaBy,
      Value<String>? lsaTime,
      Value<String>? lsaRemark}) {
    return AnalyserSurveyModelsCompanion(
      lsaId: lsaId ?? this.lsaId,
      lId: lId ?? this.lId,
      aqId: aqId ?? this.aqId,
      lsaAnswer: lsaAnswer ?? this.lsaAnswer,
      lsaAnswerWithMarks: lsaAnswerWithMarks ?? this.lsaAnswerWithMarks,
      lsaScore: lsaScore ?? this.lsaScore,
      lsaBy: lsaBy ?? this.lsaBy,
      lsaTime: lsaTime ?? this.lsaTime,
      lsaRemark: lsaRemark ?? this.lsaRemark,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (lsaId.present) {
      map['lsa_id'] = Variable<String>(lsaId.value);
    }
    if (lId.present) {
      map['l_id'] = Variable<String>(lId.value);
    }
    if (aqId.present) {
      map['aq_id'] = Variable<String>(aqId.value);
    }
    if (lsaAnswer.present) {
      map['lsa_answer'] = Variable<String>(lsaAnswer.value);
    }
    if (lsaAnswerWithMarks.present) {
      map['lsa_answer_with_marks'] = Variable<String>(lsaAnswerWithMarks.value);
    }
    if (lsaScore.present) {
      map['lsa_score'] = Variable<String>(lsaScore.value);
    }
    if (lsaBy.present) {
      map['lsa_by'] = Variable<String>(lsaBy.value);
    }
    if (lsaTime.present) {
      map['lsa_time'] = Variable<String>(lsaTime.value);
    }
    if (lsaRemark.present) {
      map['lsa_remark'] = Variable<String>(lsaRemark.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AnalyserSurveyModelsCompanion(')
          ..write('lsaId: $lsaId, ')
          ..write('lId: $lId, ')
          ..write('aqId: $aqId, ')
          ..write('lsaAnswer: $lsaAnswer, ')
          ..write('lsaAnswerWithMarks: $lsaAnswerWithMarks, ')
          ..write('lsaScore: $lsaScore, ')
          ..write('lsaBy: $lsaBy, ')
          ..write('lsaTime: $lsaTime, ')
          ..write('lsaRemark: $lsaRemark')
          ..write(')'))
        .toString();
  }
}

class $AnalyserSurveyModelsTable extends AnalyserSurveyModels
    with TableInfo<$AnalyserSurveyModelsTable, AnalyserSurveyModel> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AnalyserSurveyModelsTable(this.attachedDatabase, [this._alias]);
  final VerificationMeta _lsaIdMeta = const VerificationMeta('lsaId');
  @override
  late final GeneratedColumn<String?> lsaId = GeneratedColumn<String?>(
      'lsa_id', aliasedName, false,
      type: const StringType(), requiredDuringInsert: true);
  final VerificationMeta _lIdMeta = const VerificationMeta('lId');
  @override
  late final GeneratedColumn<String?> lId = GeneratedColumn<String?>(
      'l_id', aliasedName, false,
      type: const StringType(), requiredDuringInsert: true);
  final VerificationMeta _aqIdMeta = const VerificationMeta('aqId');
  @override
  late final GeneratedColumn<String?> aqId = GeneratedColumn<String?>(
      'aq_id', aliasedName, false,
      type: const StringType(), requiredDuringInsert: true);
  final VerificationMeta _lsaAnswerMeta = const VerificationMeta('lsaAnswer');
  @override
  late final GeneratedColumn<String?> lsaAnswer = GeneratedColumn<String?>(
      'lsa_answer', aliasedName, false,
      type: const StringType(), requiredDuringInsert: true);
  final VerificationMeta _lsaAnswerWithMarksMeta =
      const VerificationMeta('lsaAnswerWithMarks');
  @override
  late final GeneratedColumn<String?> lsaAnswerWithMarks =
      GeneratedColumn<String?>('lsa_answer_with_marks', aliasedName, false,
          type: const StringType(), requiredDuringInsert: true);
  final VerificationMeta _lsaScoreMeta = const VerificationMeta('lsaScore');
  @override
  late final GeneratedColumn<String?> lsaScore = GeneratedColumn<String?>(
      'lsa_score', aliasedName, false,
      type: const StringType(), requiredDuringInsert: true);
  final VerificationMeta _lsaByMeta = const VerificationMeta('lsaBy');
  @override
  late final GeneratedColumn<String?> lsaBy = GeneratedColumn<String?>(
      'lsa_by', aliasedName, false,
      type: const StringType(), requiredDuringInsert: true);
  final VerificationMeta _lsaTimeMeta = const VerificationMeta('lsaTime');
  @override
  late final GeneratedColumn<String?> lsaTime = GeneratedColumn<String?>(
      'lsa_time', aliasedName, false,
      type: const StringType(), requiredDuringInsert: true);
  final VerificationMeta _lsaRemarkMeta = const VerificationMeta('lsaRemark');
  @override
  late final GeneratedColumn<String?> lsaRemark = GeneratedColumn<String?>(
      'lsa_remark', aliasedName, false,
      type: const StringType(), requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        lsaId,
        lId,
        aqId,
        lsaAnswer,
        lsaAnswerWithMarks,
        lsaScore,
        lsaBy,
        lsaTime,
        lsaRemark
      ];
  @override
  String get aliasedName => _alias ?? 'analyser_survey_models';
  @override
  String get actualTableName => 'analyser_survey_models';
  @override
  VerificationContext validateIntegrity(
      Insertable<AnalyserSurveyModel> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('lsa_id')) {
      context.handle(
          _lsaIdMeta, lsaId.isAcceptableOrUnknown(data['lsa_id']!, _lsaIdMeta));
    } else if (isInserting) {
      context.missing(_lsaIdMeta);
    }
    if (data.containsKey('l_id')) {
      context.handle(
          _lIdMeta, lId.isAcceptableOrUnknown(data['l_id']!, _lIdMeta));
    } else if (isInserting) {
      context.missing(_lIdMeta);
    }
    if (data.containsKey('aq_id')) {
      context.handle(
          _aqIdMeta, aqId.isAcceptableOrUnknown(data['aq_id']!, _aqIdMeta));
    } else if (isInserting) {
      context.missing(_aqIdMeta);
    }
    if (data.containsKey('lsa_answer')) {
      context.handle(_lsaAnswerMeta,
          lsaAnswer.isAcceptableOrUnknown(data['lsa_answer']!, _lsaAnswerMeta));
    } else if (isInserting) {
      context.missing(_lsaAnswerMeta);
    }
    if (data.containsKey('lsa_answer_with_marks')) {
      context.handle(
          _lsaAnswerWithMarksMeta,
          lsaAnswerWithMarks.isAcceptableOrUnknown(
              data['lsa_answer_with_marks']!, _lsaAnswerWithMarksMeta));
    } else if (isInserting) {
      context.missing(_lsaAnswerWithMarksMeta);
    }
    if (data.containsKey('lsa_score')) {
      context.handle(_lsaScoreMeta,
          lsaScore.isAcceptableOrUnknown(data['lsa_score']!, _lsaScoreMeta));
    } else if (isInserting) {
      context.missing(_lsaScoreMeta);
    }
    if (data.containsKey('lsa_by')) {
      context.handle(
          _lsaByMeta, lsaBy.isAcceptableOrUnknown(data['lsa_by']!, _lsaByMeta));
    } else if (isInserting) {
      context.missing(_lsaByMeta);
    }
    if (data.containsKey('lsa_time')) {
      context.handle(_lsaTimeMeta,
          lsaTime.isAcceptableOrUnknown(data['lsa_time']!, _lsaTimeMeta));
    } else if (isInserting) {
      context.missing(_lsaTimeMeta);
    }
    if (data.containsKey('lsa_remark')) {
      context.handle(_lsaRemarkMeta,
          lsaRemark.isAcceptableOrUnknown(data['lsa_remark']!, _lsaRemarkMeta));
    } else if (isInserting) {
      context.missing(_lsaRemarkMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {lId};
  @override
  AnalyserSurveyModel map(Map<String, dynamic> data, {String? tablePrefix}) {
    return AnalyserSurveyModel.fromData(data, attachedDatabase,
        prefix: tablePrefix != null ? '$tablePrefix.' : null);
  }

  @override
  $AnalyserSurveyModelsTable createAlias(String alias) {
    return $AnalyserSurveyModelsTable(attachedDatabase, alias);
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(SqlTypeSystem.defaultInstance, e);
  late final $UserLocationModelsTable userLocationModels =
      $UserLocationModelsTable(this);
  late final $LocationStatusModelsTable locationStatusModels =
      $LocationStatusModelsTable(this);
  late final $LocationDetailModelsTable locationDetailModels =
      $LocationDetailModelsTable(this);
  late final $UserDetailsModelsTable userDetailsModels =
      $UserDetailsModelsTable(this);
  late final $LocationForm1ResponseModelsTable locationForm1ResponseModels =
      $LocationForm1ResponseModelsTable(this);
  late final $LocationForm2ResponseModelsTable locationForm2ResponseModels =
      $LocationForm2ResponseModelsTable(this);
  late final $VerifierResponseModelsTable verifierResponseModels =
      $VerifierResponseModelsTable(this);
  late final $ScheduleMeetingModelsTable scheduleMeetingModels =
      $ScheduleMeetingModelsTable(this);
  late final $BrokerSurveyModelsTable brokerSurveyModels =
      $BrokerSurveyModelsTable(this);
  late final $AnalyserSurveyModelsTable analyserSurveyModels =
      $AnalyserSurveyModelsTable(this);
  late final UserLocationsDao userLocationsDao =
      UserLocationsDao(this as AppDatabase);
  late final LocationStatusDao locationStatusDao =
      LocationStatusDao(this as AppDatabase);
  late final LocationDetailsDao locationDetailsDao =
      LocationDetailsDao(this as AppDatabase);
  late final UserDetailsDao userDetailsDao =
      UserDetailsDao(this as AppDatabase);
  late final LocationForm1ResponseDao locationForm1ResponseDao =
      LocationForm1ResponseDao(this as AppDatabase);
  late final LocationForm2ResponseDao locationForm2ResponseDao =
      LocationForm2ResponseDao(this as AppDatabase);
  late final VerifierResponseDao verifierResponseDao =
      VerifierResponseDao(this as AppDatabase);
  late final ScheduleMeetingDao scheduleMeetingDao =
      ScheduleMeetingDao(this as AppDatabase);
  late final BrokerSurveyDao brokerSurveyDao =
      BrokerSurveyDao(this as AppDatabase);
  late final AnalyserSurveyDao analyserSurveyDao =
      AnalyserSurveyDao(this as AppDatabase);
  @override
  Iterable<TableInfo> get allTables => allSchemaEntities.whereType<TableInfo>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        userLocationModels,
        locationStatusModels,
        locationDetailModels,
        userDetailsModels,
        locationForm1ResponseModels,
        locationForm2ResponseModels,
        verifierResponseModels,
        scheduleMeetingModels,
        brokerSurveyModels,
        analyserSurveyModels
      ];
}
