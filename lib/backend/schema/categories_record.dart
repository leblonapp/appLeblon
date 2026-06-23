import 'dart:async';

import '/backend/algolia/serialization_util.dart';
import '/backend/algolia/algolia_manager.dart';
import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CategoriesRecord extends FirestoreRecord {
  CategoriesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "icon" field.
  String? _icon;
  String get icon => _icon ?? '';
  bool hasIcon() => _icon != null;

  // "defaultBookingType" field.
  String? _defaultBookingType;
  String get defaultBookingType => _defaultBookingType ?? '';
  bool hasDefaultBookingType() => _defaultBookingType != null;

  // "allowsInstant" field.
  bool? _allowsInstant;
  bool get allowsInstant => _allowsInstant ?? false;
  bool hasAllowsInstant() => _allowsInstant != null;

  // "sortOrder" field.
  int? _sortOrder;
  int get sortOrder => _sortOrder ?? 0;
  bool hasSortOrder() => _sortOrder != null;

  // "isActive" field.
  bool? _isActive;
  bool get isActive => _isActive ?? false;
  bool hasIsActive() => _isActive != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  void _initializeFields() {
    _name = snapshotData['name'] as String?;
    _icon = snapshotData['icon'] as String?;
    _defaultBookingType = snapshotData['defaultBookingType'] as String?;
    _allowsInstant = snapshotData['allowsInstant'] as bool?;
    _sortOrder = castToType<int>(snapshotData['sortOrder']);
    _isActive = snapshotData['isActive'] as bool?;
    _uid = snapshotData['uid'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('categories');

  static Stream<CategoriesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => CategoriesRecord.fromSnapshot(s));

  static Future<CategoriesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => CategoriesRecord.fromSnapshot(s));

  static CategoriesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      CategoriesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static CategoriesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      CategoriesRecord._(reference, mapFromFirestore(data));

  static CategoriesRecord fromAlgolia(AlgoliaObjectSnapshot snapshot) =>
      CategoriesRecord.getDocumentFromData(
        {
          'name': snapshot.data['name'],
          'icon': snapshot.data['icon'],
          'defaultBookingType': snapshot.data['defaultBookingType'],
          'allowsInstant': snapshot.data['allowsInstant'],
          'sortOrder': convertAlgoliaParam(
            snapshot.data['sortOrder'],
            ParamType.int,
            false,
          ),
          'isActive': snapshot.data['isActive'],
          'uid': snapshot.data['uid'],
        },
        CategoriesRecord.collection.doc(snapshot.objectID),
      );

  static Future<List<CategoriesRecord>> search({
    String? term,
    FutureOr<LatLng>? location,
    int? maxResults,
    double? searchRadiusMeters,
    bool useCache = false,
  }) =>
      FFAlgoliaManager.instance
          .algoliaQuery(
            index: 'categories',
            term: term,
            maxResults: maxResults,
            location: location,
            searchRadiusMeters: searchRadiusMeters,
            useCache: useCache,
          )
          .then((r) => r.map(fromAlgolia).toList());

  @override
  String toString() =>
      'CategoriesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is CategoriesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createCategoriesRecordData({
  String? name,
  String? icon,
  String? defaultBookingType,
  bool? allowsInstant,
  int? sortOrder,
  bool? isActive,
  String? uid,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'name': name,
      'icon': icon,
      'defaultBookingType': defaultBookingType,
      'allowsInstant': allowsInstant,
      'sortOrder': sortOrder,
      'isActive': isActive,
      'uid': uid,
    }.withoutNulls,
  );

  return firestoreData;
}

class CategoriesRecordDocumentEquality implements Equality<CategoriesRecord> {
  const CategoriesRecordDocumentEquality();

  @override
  bool equals(CategoriesRecord? e1, CategoriesRecord? e2) {
    return e1?.name == e2?.name &&
        e1?.icon == e2?.icon &&
        e1?.defaultBookingType == e2?.defaultBookingType &&
        e1?.allowsInstant == e2?.allowsInstant &&
        e1?.sortOrder == e2?.sortOrder &&
        e1?.isActive == e2?.isActive &&
        e1?.uid == e2?.uid;
  }

  @override
  int hash(CategoriesRecord? e) => const ListEquality().hash([
        e?.name,
        e?.icon,
        e?.defaultBookingType,
        e?.allowsInstant,
        e?.sortOrder,
        e?.isActive,
        e?.uid
      ]);

  @override
  bool isValidKey(Object? o) => o is CategoriesRecord;
}
