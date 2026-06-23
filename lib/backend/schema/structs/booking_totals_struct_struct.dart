// ignore_for_file: unnecessary_getters_setters
import '/backend/algolia/serialization_util.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class BookingTotalsStructStruct extends FFFirebaseStruct {
  BookingTotalsStructStruct({
    double? totalPrice,
    int? totalDurationMin,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _totalPrice = totalPrice,
        _totalDurationMin = totalDurationMin,
        super(firestoreUtilData);

  // "totalPrice" field.
  double? _totalPrice;
  double get totalPrice => _totalPrice ?? 0.0;
  set totalPrice(double? val) => _totalPrice = val;

  void incrementTotalPrice(double amount) => totalPrice = totalPrice + amount;

  bool hasTotalPrice() => _totalPrice != null;

  // "totalDurationMin" field.
  int? _totalDurationMin;
  int get totalDurationMin => _totalDurationMin ?? 0;
  set totalDurationMin(int? val) => _totalDurationMin = val;

  void incrementTotalDurationMin(int amount) =>
      totalDurationMin = totalDurationMin + amount;

  bool hasTotalDurationMin() => _totalDurationMin != null;

  static BookingTotalsStructStruct fromMap(Map<String, dynamic> data) =>
      BookingTotalsStructStruct(
        totalPrice: castToType<double>(data['totalPrice']),
        totalDurationMin: castToType<int>(data['totalDurationMin']),
      );

  static BookingTotalsStructStruct? maybeFromMap(dynamic data) => data is Map
      ? BookingTotalsStructStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'totalPrice': _totalPrice,
        'totalDurationMin': _totalDurationMin,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'totalPrice': serializeParam(
          _totalPrice,
          ParamType.double,
        ),
        'totalDurationMin': serializeParam(
          _totalDurationMin,
          ParamType.int,
        ),
      }.withoutNulls;

  static BookingTotalsStructStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      BookingTotalsStructStruct(
        totalPrice: deserializeParam(
          data['totalPrice'],
          ParamType.double,
          false,
        ),
        totalDurationMin: deserializeParam(
          data['totalDurationMin'],
          ParamType.int,
          false,
        ),
      );

  static BookingTotalsStructStruct fromAlgoliaData(Map<String, dynamic> data) =>
      BookingTotalsStructStruct(
        totalPrice: convertAlgoliaParam(
          data['totalPrice'],
          ParamType.double,
          false,
        ),
        totalDurationMin: convertAlgoliaParam(
          data['totalDurationMin'],
          ParamType.int,
          false,
        ),
        firestoreUtilData: FirestoreUtilData(
          clearUnsetFields: false,
          create: true,
        ),
      );

  @override
  String toString() => 'BookingTotalsStructStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is BookingTotalsStructStruct &&
        totalPrice == other.totalPrice &&
        totalDurationMin == other.totalDurationMin;
  }

  @override
  int get hashCode => const ListEquality().hash([totalPrice, totalDurationMin]);
}

BookingTotalsStructStruct createBookingTotalsStructStruct({
  double? totalPrice,
  int? totalDurationMin,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    BookingTotalsStructStruct(
      totalPrice: totalPrice,
      totalDurationMin: totalDurationMin,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

BookingTotalsStructStruct? updateBookingTotalsStructStruct(
  BookingTotalsStructStruct? bookingTotalsStruct, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    bookingTotalsStruct
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addBookingTotalsStructStructData(
  Map<String, dynamic> firestoreData,
  BookingTotalsStructStruct? bookingTotalsStruct,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (bookingTotalsStruct == null) {
    return;
  }
  if (bookingTotalsStruct.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && bookingTotalsStruct.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final bookingTotalsStructData =
      getBookingTotalsStructFirestoreData(bookingTotalsStruct, forFieldValue);
  final nestedData =
      bookingTotalsStructData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields =
      bookingTotalsStruct.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getBookingTotalsStructFirestoreData(
  BookingTotalsStructStruct? bookingTotalsStruct, [
  bool forFieldValue = false,
]) {
  if (bookingTotalsStruct == null) {
    return {};
  }
  final firestoreData = mapToFirestore(bookingTotalsStruct.toMap());

  // Add any Firestore field values
  mapToFirestore(bookingTotalsStruct.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getBookingTotalsStructListFirestoreData(
  List<BookingTotalsStructStruct>? bookingTotalsStructs,
) =>
    bookingTotalsStructs
        ?.map((e) => getBookingTotalsStructFirestoreData(e, true))
        .toList() ??
    [];
