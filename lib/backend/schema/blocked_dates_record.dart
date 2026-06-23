import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class BlockedDatesRecord extends FirestoreRecord {
  BlockedDatesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "date" field.
  String? _date;
  String get date => _date ?? '';
  bool hasDate() => _date != null;

  // "isFullDay" field.
  bool? _isFullDay;
  bool get isFullDay => _isFullDay ?? false;
  bool hasIsFullDay() => _isFullDay != null;

  // "reason" field.
  String? _reason;
  String get reason => _reason ?? '';
  bool hasReason() => _reason != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _date = snapshotData['date'] as String?;
    _isFullDay = snapshotData['isFullDay'] as bool?;
    _reason = snapshotData['reason'] as String?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('blockedDates')
          : FirebaseFirestore.instance.collectionGroup('blockedDates');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('blockedDates').doc(id);

  static Stream<BlockedDatesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => BlockedDatesRecord.fromSnapshot(s));

  static Future<BlockedDatesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => BlockedDatesRecord.fromSnapshot(s));

  static BlockedDatesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      BlockedDatesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static BlockedDatesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      BlockedDatesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'BlockedDatesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is BlockedDatesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createBlockedDatesRecordData({
  String? date,
  bool? isFullDay,
  String? reason,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'date': date,
      'isFullDay': isFullDay,
      'reason': reason,
    }.withoutNulls,
  );

  return firestoreData;
}

class BlockedDatesRecordDocumentEquality
    implements Equality<BlockedDatesRecord> {
  const BlockedDatesRecordDocumentEquality();

  @override
  bool equals(BlockedDatesRecord? e1, BlockedDatesRecord? e2) {
    return e1?.date == e2?.date &&
        e1?.isFullDay == e2?.isFullDay &&
        e1?.reason == e2?.reason;
  }

  @override
  int hash(BlockedDatesRecord? e) =>
      const ListEquality().hash([e?.date, e?.isFullDay, e?.reason]);

  @override
  bool isValidKey(Object? o) => o is BlockedDatesRecord;
}
