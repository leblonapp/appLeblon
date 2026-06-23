import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class BookingItemsRecord extends FirestoreRecord {
  BookingItemsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "serviceId" field.
  String? _serviceId;
  String get serviceId => _serviceId ?? '';
  bool hasServiceId() => _serviceId != null;

  // "serviceName" field.
  String? _serviceName;
  String get serviceName => _serviceName ?? '';
  bool hasServiceName() => _serviceName != null;

  // "categoryId" field.
  String? _categoryId;
  String get categoryId => _categoryId ?? '';
  bool hasCategoryId() => _categoryId != null;

  // "price" field.
  double? _price;
  double get price => _price ?? 0.0;
  bool hasPrice() => _price != null;

  // "durationMin" field.
  int? _durationMin;
  int get durationMin => _durationMin ?? 0;
  bool hasDurationMin() => _durationMin != null;

  // "locationType" field.
  String? _locationType;
  String get locationType => _locationType ?? '';
  bool hasLocationType() => _locationType != null;

  // "sortOrder" field.
  int? _sortOrder;
  int get sortOrder => _sortOrder ?? 0;
  bool hasSortOrder() => _sortOrder != null;

  // "addedAt" field.
  DateTime? _addedAt;
  DateTime? get addedAt => _addedAt;
  bool hasAddedAt() => _addedAt != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _serviceId = snapshotData['serviceId'] as String?;
    _serviceName = snapshotData['serviceName'] as String?;
    _categoryId = snapshotData['categoryId'] as String?;
    _price = castToType<double>(snapshotData['price']);
    _durationMin = castToType<int>(snapshotData['durationMin']);
    _locationType = snapshotData['locationType'] as String?;
    _sortOrder = castToType<int>(snapshotData['sortOrder']);
    _addedAt = snapshotData['addedAt'] as DateTime?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('bookingItems')
          : FirebaseFirestore.instance.collectionGroup('bookingItems');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('bookingItems').doc(id);

  static Stream<BookingItemsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => BookingItemsRecord.fromSnapshot(s));

  static Future<BookingItemsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => BookingItemsRecord.fromSnapshot(s));

  static BookingItemsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      BookingItemsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static BookingItemsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      BookingItemsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'BookingItemsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is BookingItemsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createBookingItemsRecordData({
  String? serviceId,
  String? serviceName,
  String? categoryId,
  double? price,
  int? durationMin,
  String? locationType,
  int? sortOrder,
  DateTime? addedAt,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'serviceId': serviceId,
      'serviceName': serviceName,
      'categoryId': categoryId,
      'price': price,
      'durationMin': durationMin,
      'locationType': locationType,
      'sortOrder': sortOrder,
      'addedAt': addedAt,
    }.withoutNulls,
  );

  return firestoreData;
}

class BookingItemsRecordDocumentEquality
    implements Equality<BookingItemsRecord> {
  const BookingItemsRecordDocumentEquality();

  @override
  bool equals(BookingItemsRecord? e1, BookingItemsRecord? e2) {
    return e1?.serviceId == e2?.serviceId &&
        e1?.serviceName == e2?.serviceName &&
        e1?.categoryId == e2?.categoryId &&
        e1?.price == e2?.price &&
        e1?.durationMin == e2?.durationMin &&
        e1?.locationType == e2?.locationType &&
        e1?.sortOrder == e2?.sortOrder &&
        e1?.addedAt == e2?.addedAt;
  }

  @override
  int hash(BookingItemsRecord? e) => const ListEquality().hash([
        e?.serviceId,
        e?.serviceName,
        e?.categoryId,
        e?.price,
        e?.durationMin,
        e?.locationType,
        e?.sortOrder,
        e?.addedAt
      ]);

  @override
  bool isValidKey(Object? o) => o is BookingItemsRecord;
}
