import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ServicesRecord extends FirestoreRecord {
  ServicesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  // "categoryId" field.
  String? _categoryId;
  String get categoryId => _categoryId ?? '';
  bool hasCategoryId() => _categoryId != null;

  // "durationMin" field.
  int? _durationMin;
  int get durationMin => _durationMin ?? 0;
  bool hasDurationMin() => _durationMin != null;

  // "locationType" field.
  String? _locationType;
  String get locationType => _locationType ?? '';
  bool hasLocationType() => _locationType != null;

  // "isActive" field.
  bool? _isActive;
  bool get isActive => _isActive ?? false;
  bool hasIsActive() => _isActive != null;

  // "sortOrder" field.
  int? _sortOrder;
  int get sortOrder => _sortOrder ?? 0;
  bool hasSortOrder() => _sortOrder != null;

  // "createdAt" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "priceType" field.
  double? _priceType;
  double get priceType => _priceType ?? 0.0;
  bool hasPriceType() => _priceType != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _name = snapshotData['name'] as String?;
    _description = snapshotData['description'] as String?;
    _categoryId = snapshotData['categoryId'] as String?;
    _durationMin = castToType<int>(snapshotData['durationMin']);
    _locationType = snapshotData['locationType'] as String?;
    _isActive = snapshotData['isActive'] as bool?;
    _sortOrder = castToType<int>(snapshotData['sortOrder']);
    _createdAt = snapshotData['createdAt'] as DateTime?;
    _priceType = castToType<double>(snapshotData['priceType']);
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('services')
          : FirebaseFirestore.instance.collectionGroup('services');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('services').doc(id);

  static Stream<ServicesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ServicesRecord.fromSnapshot(s));

  static Future<ServicesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ServicesRecord.fromSnapshot(s));

  static ServicesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ServicesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ServicesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ServicesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ServicesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ServicesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createServicesRecordData({
  String? name,
  String? description,
  String? categoryId,
  int? durationMin,
  String? locationType,
  bool? isActive,
  int? sortOrder,
  DateTime? createdAt,
  double? priceType,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'name': name,
      'description': description,
      'categoryId': categoryId,
      'durationMin': durationMin,
      'locationType': locationType,
      'isActive': isActive,
      'sortOrder': sortOrder,
      'createdAt': createdAt,
      'priceType': priceType,
    }.withoutNulls,
  );

  return firestoreData;
}

class ServicesRecordDocumentEquality implements Equality<ServicesRecord> {
  const ServicesRecordDocumentEquality();

  @override
  bool equals(ServicesRecord? e1, ServicesRecord? e2) {
    return e1?.name == e2?.name &&
        e1?.description == e2?.description &&
        e1?.categoryId == e2?.categoryId &&
        e1?.durationMin == e2?.durationMin &&
        e1?.locationType == e2?.locationType &&
        e1?.isActive == e2?.isActive &&
        e1?.sortOrder == e2?.sortOrder &&
        e1?.createdAt == e2?.createdAt &&
        e1?.priceType == e2?.priceType;
  }

  @override
  int hash(ServicesRecord? e) => const ListEquality().hash([
        e?.name,
        e?.description,
        e?.categoryId,
        e?.durationMin,
        e?.locationType,
        e?.isActive,
        e?.sortOrder,
        e?.createdAt,
        e?.priceType
      ]);

  @override
  bool isValidKey(Object? o) => o is ServicesRecord;
}
