// ignore_for_file: unnecessary_getters_setters
import '/backend/algolia/serialization_util.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class DayScheduleStructStruct extends FFFirebaseStruct {
  DayScheduleStructStruct({
    String? dayId,
    bool? isActive,
    String? startTime,
    String? endTime,
    String? lunchStart,
    String? lunchEnd,
    bool? hasLunchBreak,
    String? dayName,
    int? order,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _dayId = dayId,
        _isActive = isActive,
        _startTime = startTime,
        _endTime = endTime,
        _lunchStart = lunchStart,
        _lunchEnd = lunchEnd,
        _hasLunchBreak = hasLunchBreak,
        _dayName = dayName,
        _order = order,
        super(firestoreUtilData);

  // "dayId" field.
  String? _dayId;
  String get dayId => _dayId ?? '';
  set dayId(String? val) => _dayId = val;

  bool hasDayId() => _dayId != null;

  // "isActive" field.
  bool? _isActive;
  bool get isActive => _isActive ?? false;
  set isActive(bool? val) => _isActive = val;

  bool hasIsActive() => _isActive != null;

  // "startTime" field.
  String? _startTime;
  String get startTime => _startTime ?? '';
  set startTime(String? val) => _startTime = val;

  bool hasStartTime() => _startTime != null;

  // "endTime" field.
  String? _endTime;
  String get endTime => _endTime ?? '';
  set endTime(String? val) => _endTime = val;

  bool hasEndTime() => _endTime != null;

  // "lunchStart" field.
  String? _lunchStart;
  String get lunchStart => _lunchStart ?? '';
  set lunchStart(String? val) => _lunchStart = val;

  bool hasLunchStart() => _lunchStart != null;

  // "lunchEnd" field.
  String? _lunchEnd;
  String get lunchEnd => _lunchEnd ?? '';
  set lunchEnd(String? val) => _lunchEnd = val;

  bool hasLunchEnd() => _lunchEnd != null;

  // "hasLunchBreak" field.
  bool? _hasLunchBreak;
  bool get hasLunchBreak => _hasLunchBreak ?? false;
  set hasLunchBreak(bool? val) => _hasLunchBreak = val;

  bool hasHasLunchBreak() => _hasLunchBreak != null;

  // "dayName" field.
  String? _dayName;
  String get dayName => _dayName ?? '';
  set dayName(String? val) => _dayName = val;

  bool hasDayName() => _dayName != null;

  // "order" field.
  int? _order;
  int get order => _order ?? 0;
  set order(int? val) => _order = val;

  void incrementOrder(int amount) => order = order + amount;

  bool hasOrder() => _order != null;

  static DayScheduleStructStruct fromMap(Map<String, dynamic> data) =>
      DayScheduleStructStruct(
        dayId: data['dayId'] as String?,
        isActive: data['isActive'] as bool?,
        startTime: data['startTime'] as String?,
        endTime: data['endTime'] as String?,
        lunchStart: data['lunchStart'] as String?,
        lunchEnd: data['lunchEnd'] as String?,
        hasLunchBreak: data['hasLunchBreak'] as bool?,
        dayName: data['dayName'] as String?,
        order: castToType<int>(data['order']),
      );

  static DayScheduleStructStruct? maybeFromMap(dynamic data) => data is Map
      ? DayScheduleStructStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'dayId': _dayId,
        'isActive': _isActive,
        'startTime': _startTime,
        'endTime': _endTime,
        'lunchStart': _lunchStart,
        'lunchEnd': _lunchEnd,
        'hasLunchBreak': _hasLunchBreak,
        'dayName': _dayName,
        'order': _order,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'dayId': serializeParam(
          _dayId,
          ParamType.String,
        ),
        'isActive': serializeParam(
          _isActive,
          ParamType.bool,
        ),
        'startTime': serializeParam(
          _startTime,
          ParamType.String,
        ),
        'endTime': serializeParam(
          _endTime,
          ParamType.String,
        ),
        'lunchStart': serializeParam(
          _lunchStart,
          ParamType.String,
        ),
        'lunchEnd': serializeParam(
          _lunchEnd,
          ParamType.String,
        ),
        'hasLunchBreak': serializeParam(
          _hasLunchBreak,
          ParamType.bool,
        ),
        'dayName': serializeParam(
          _dayName,
          ParamType.String,
        ),
        'order': serializeParam(
          _order,
          ParamType.int,
        ),
      }.withoutNulls;

  static DayScheduleStructStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      DayScheduleStructStruct(
        dayId: deserializeParam(
          data['dayId'],
          ParamType.String,
          false,
        ),
        isActive: deserializeParam(
          data['isActive'],
          ParamType.bool,
          false,
        ),
        startTime: deserializeParam(
          data['startTime'],
          ParamType.String,
          false,
        ),
        endTime: deserializeParam(
          data['endTime'],
          ParamType.String,
          false,
        ),
        lunchStart: deserializeParam(
          data['lunchStart'],
          ParamType.String,
          false,
        ),
        lunchEnd: deserializeParam(
          data['lunchEnd'],
          ParamType.String,
          false,
        ),
        hasLunchBreak: deserializeParam(
          data['hasLunchBreak'],
          ParamType.bool,
          false,
        ),
        dayName: deserializeParam(
          data['dayName'],
          ParamType.String,
          false,
        ),
        order: deserializeParam(
          data['order'],
          ParamType.int,
          false,
        ),
      );

  static DayScheduleStructStruct fromAlgoliaData(Map<String, dynamic> data) =>
      DayScheduleStructStruct(
        dayId: convertAlgoliaParam(
          data['dayId'],
          ParamType.String,
          false,
        ),
        isActive: convertAlgoliaParam(
          data['isActive'],
          ParamType.bool,
          false,
        ),
        startTime: convertAlgoliaParam(
          data['startTime'],
          ParamType.String,
          false,
        ),
        endTime: convertAlgoliaParam(
          data['endTime'],
          ParamType.String,
          false,
        ),
        lunchStart: convertAlgoliaParam(
          data['lunchStart'],
          ParamType.String,
          false,
        ),
        lunchEnd: convertAlgoliaParam(
          data['lunchEnd'],
          ParamType.String,
          false,
        ),
        hasLunchBreak: convertAlgoliaParam(
          data['hasLunchBreak'],
          ParamType.bool,
          false,
        ),
        dayName: convertAlgoliaParam(
          data['dayName'],
          ParamType.String,
          false,
        ),
        order: convertAlgoliaParam(
          data['order'],
          ParamType.int,
          false,
        ),
        firestoreUtilData: FirestoreUtilData(
          clearUnsetFields: false,
          create: true,
        ),
      );

  @override
  String toString() => 'DayScheduleStructStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is DayScheduleStructStruct &&
        dayId == other.dayId &&
        isActive == other.isActive &&
        startTime == other.startTime &&
        endTime == other.endTime &&
        lunchStart == other.lunchStart &&
        lunchEnd == other.lunchEnd &&
        hasLunchBreak == other.hasLunchBreak &&
        dayName == other.dayName &&
        order == other.order;
  }

  @override
  int get hashCode => const ListEquality().hash([
        dayId,
        isActive,
        startTime,
        endTime,
        lunchStart,
        lunchEnd,
        hasLunchBreak,
        dayName,
        order
      ]);
}

DayScheduleStructStruct createDayScheduleStructStruct({
  String? dayId,
  bool? isActive,
  String? startTime,
  String? endTime,
  String? lunchStart,
  String? lunchEnd,
  bool? hasLunchBreak,
  String? dayName,
  int? order,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    DayScheduleStructStruct(
      dayId: dayId,
      isActive: isActive,
      startTime: startTime,
      endTime: endTime,
      lunchStart: lunchStart,
      lunchEnd: lunchEnd,
      hasLunchBreak: hasLunchBreak,
      dayName: dayName,
      order: order,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

DayScheduleStructStruct? updateDayScheduleStructStruct(
  DayScheduleStructStruct? dayScheduleStruct, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    dayScheduleStruct
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addDayScheduleStructStructData(
  Map<String, dynamic> firestoreData,
  DayScheduleStructStruct? dayScheduleStruct,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (dayScheduleStruct == null) {
    return;
  }
  if (dayScheduleStruct.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && dayScheduleStruct.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final dayScheduleStructData =
      getDayScheduleStructFirestoreData(dayScheduleStruct, forFieldValue);
  final nestedData =
      dayScheduleStructData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = dayScheduleStruct.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getDayScheduleStructFirestoreData(
  DayScheduleStructStruct? dayScheduleStruct, [
  bool forFieldValue = false,
]) {
  if (dayScheduleStruct == null) {
    return {};
  }
  final firestoreData = mapToFirestore(dayScheduleStruct.toMap());

  // Add any Firestore field values
  mapToFirestore(dayScheduleStruct.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getDayScheduleStructListFirestoreData(
  List<DayScheduleStructStruct>? dayScheduleStructs,
) =>
    dayScheduleStructs
        ?.map((e) => getDayScheduleStructFirestoreData(e, true))
        .toList() ??
    [];
