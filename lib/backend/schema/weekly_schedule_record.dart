import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class WeeklyScheduleRecord extends FirestoreRecord {
  WeeklyScheduleRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "isActive" field.
  bool? _isActive;
  bool get isActive => _isActive ?? false;
  bool hasIsActive() => _isActive != null;

  // "startTime" field.
  String? _startTime;
  String get startTime => _startTime ?? '';
  bool hasStartTime() => _startTime != null;

  // "endTime" field.
  String? _endTime;
  String get endTime => _endTime ?? '';
  bool hasEndTime() => _endTime != null;

  // "lunchStart" field.
  String? _lunchStart;
  String get lunchStart => _lunchStart ?? '';
  bool hasLunchStart() => _lunchStart != null;

  // "lunchEnd" field.
  String? _lunchEnd;
  String get lunchEnd => _lunchEnd ?? '';
  bool hasLunchEnd() => _lunchEnd != null;

  // "hasLunchBreak" field.
  bool? _hasLunchBreak;
  bool get hasLunchBreak => _hasLunchBreak ?? false;
  bool hasHasLunchBreak() => _hasLunchBreak != null;

  // "minNoticeHours" field.
  int? _minNoticeHours;
  int get minNoticeHours => _minNoticeHours ?? 0;
  bool hasMinNoticeHours() => _minNoticeHours != null;

  // "dayName" field.
  String? _dayName;
  String get dayName => _dayName ?? '';
  bool hasDayName() => _dayName != null;

  // "order" field.
  int? _order;
  int get order => _order ?? 0;
  bool hasOrder() => _order != null;

  // "dayId" field.
  String? _dayId;
  String get dayId => _dayId ?? '';
  bool hasDayId() => _dayId != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _isActive = snapshotData['isActive'] as bool?;
    _startTime = snapshotData['startTime'] as String?;
    _endTime = snapshotData['endTime'] as String?;
    _lunchStart = snapshotData['lunchStart'] as String?;
    _lunchEnd = snapshotData['lunchEnd'] as String?;
    _hasLunchBreak = snapshotData['hasLunchBreak'] as bool?;
    _minNoticeHours = castToType<int>(snapshotData['minNoticeHours']);
    _dayName = snapshotData['dayName'] as String?;
    _order = castToType<int>(snapshotData['order']);
    _dayId = snapshotData['dayId'] as String?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('weeklySchedule')
          : FirebaseFirestore.instance.collectionGroup('weeklySchedule');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('weeklySchedule').doc(id);

  static Stream<WeeklyScheduleRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => WeeklyScheduleRecord.fromSnapshot(s));

  static Future<WeeklyScheduleRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => WeeklyScheduleRecord.fromSnapshot(s));

  static WeeklyScheduleRecord fromSnapshot(DocumentSnapshot snapshot) =>
      WeeklyScheduleRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static WeeklyScheduleRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      WeeklyScheduleRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'WeeklyScheduleRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is WeeklyScheduleRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createWeeklyScheduleRecordData({
  bool? isActive,
  String? startTime,
  String? endTime,
  String? lunchStart,
  String? lunchEnd,
  bool? hasLunchBreak,
  int? minNoticeHours,
  String? dayName,
  int? order,
  String? dayId,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'isActive': isActive,
      'startTime': startTime,
      'endTime': endTime,
      'lunchStart': lunchStart,
      'lunchEnd': lunchEnd,
      'hasLunchBreak': hasLunchBreak,
      'minNoticeHours': minNoticeHours,
      'dayName': dayName,
      'order': order,
      'dayId': dayId,
    }.withoutNulls,
  );

  return firestoreData;
}

class WeeklyScheduleRecordDocumentEquality
    implements Equality<WeeklyScheduleRecord> {
  const WeeklyScheduleRecordDocumentEquality();

  @override
  bool equals(WeeklyScheduleRecord? e1, WeeklyScheduleRecord? e2) {
    return e1?.isActive == e2?.isActive &&
        e1?.startTime == e2?.startTime &&
        e1?.endTime == e2?.endTime &&
        e1?.lunchStart == e2?.lunchStart &&
        e1?.lunchEnd == e2?.lunchEnd &&
        e1?.hasLunchBreak == e2?.hasLunchBreak &&
        e1?.minNoticeHours == e2?.minNoticeHours &&
        e1?.dayName == e2?.dayName &&
        e1?.order == e2?.order &&
        e1?.dayId == e2?.dayId;
  }

  @override
  int hash(WeeklyScheduleRecord? e) => const ListEquality().hash([
        e?.isActive,
        e?.startTime,
        e?.endTime,
        e?.lunchStart,
        e?.lunchEnd,
        e?.hasLunchBreak,
        e?.minNoticeHours,
        e?.dayName,
        e?.order,
        e?.dayId
      ]);

  @override
  bool isValidKey(Object? o) => o is WeeklyScheduleRecord;
}
