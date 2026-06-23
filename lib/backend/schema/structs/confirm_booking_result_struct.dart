// ignore_for_file: unnecessary_getters_setters
import '/backend/algolia/serialization_util.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class ConfirmBookingResultStruct extends FFFirebaseStruct {
  ConfirmBookingResultStruct({
    bool? success,
    DocumentReference? bookingRef,
    String? chatRoomId,
    String? errorMessage,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _success = success,
        _bookingRef = bookingRef,
        _chatRoomId = chatRoomId,
        _errorMessage = errorMessage,
        super(firestoreUtilData);

  // "success" field.
  bool? _success;
  bool get success => _success ?? false;
  set success(bool? val) => _success = val;

  bool hasSuccess() => _success != null;

  // "bookingRef" field.
  DocumentReference? _bookingRef;
  DocumentReference? get bookingRef => _bookingRef;
  set bookingRef(DocumentReference? val) => _bookingRef = val;

  bool hasBookingRef() => _bookingRef != null;

  // "chatRoomId" field.
  String? _chatRoomId;
  String get chatRoomId => _chatRoomId ?? '';
  set chatRoomId(String? val) => _chatRoomId = val;

  bool hasChatRoomId() => _chatRoomId != null;

  // "errorMessage" field.
  String? _errorMessage;
  String get errorMessage => _errorMessage ?? '';
  set errorMessage(String? val) => _errorMessage = val;

  bool hasErrorMessage() => _errorMessage != null;

  static ConfirmBookingResultStruct fromMap(Map<String, dynamic> data) =>
      ConfirmBookingResultStruct(
        success: data['success'] as bool?,
        bookingRef: data['bookingRef'] as DocumentReference?,
        chatRoomId: data['chatRoomId'] as String?,
        errorMessage: data['errorMessage'] as String?,
      );

  static ConfirmBookingResultStruct? maybeFromMap(dynamic data) => data is Map
      ? ConfirmBookingResultStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'success': _success,
        'bookingRef': _bookingRef,
        'chatRoomId': _chatRoomId,
        'errorMessage': _errorMessage,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'success': serializeParam(
          _success,
          ParamType.bool,
        ),
        'bookingRef': serializeParam(
          _bookingRef,
          ParamType.DocumentReference,
        ),
        'chatRoomId': serializeParam(
          _chatRoomId,
          ParamType.String,
        ),
        'errorMessage': serializeParam(
          _errorMessage,
          ParamType.String,
        ),
      }.withoutNulls;

  static ConfirmBookingResultStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      ConfirmBookingResultStruct(
        success: deserializeParam(
          data['success'],
          ParamType.bool,
          false,
        ),
        bookingRef: deserializeParam(
          data['bookingRef'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['bookings'],
        ),
        chatRoomId: deserializeParam(
          data['chatRoomId'],
          ParamType.String,
          false,
        ),
        errorMessage: deserializeParam(
          data['errorMessage'],
          ParamType.String,
          false,
        ),
      );

  static ConfirmBookingResultStruct fromAlgoliaData(
          Map<String, dynamic> data) =>
      ConfirmBookingResultStruct(
        success: convertAlgoliaParam(
          data['success'],
          ParamType.bool,
          false,
        ),
        bookingRef: convertAlgoliaParam(
          data['bookingRef'],
          ParamType.DocumentReference,
          false,
        ),
        chatRoomId: convertAlgoliaParam(
          data['chatRoomId'],
          ParamType.String,
          false,
        ),
        errorMessage: convertAlgoliaParam(
          data['errorMessage'],
          ParamType.String,
          false,
        ),
        firestoreUtilData: FirestoreUtilData(
          clearUnsetFields: false,
          create: true,
        ),
      );

  @override
  String toString() => 'ConfirmBookingResultStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ConfirmBookingResultStruct &&
        success == other.success &&
        bookingRef == other.bookingRef &&
        chatRoomId == other.chatRoomId &&
        errorMessage == other.errorMessage;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([success, bookingRef, chatRoomId, errorMessage]);
}

ConfirmBookingResultStruct createConfirmBookingResultStruct({
  bool? success,
  DocumentReference? bookingRef,
  String? chatRoomId,
  String? errorMessage,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ConfirmBookingResultStruct(
      success: success,
      bookingRef: bookingRef,
      chatRoomId: chatRoomId,
      errorMessage: errorMessage,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ConfirmBookingResultStruct? updateConfirmBookingResultStruct(
  ConfirmBookingResultStruct? confirmBookingResult, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    confirmBookingResult
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addConfirmBookingResultStructData(
  Map<String, dynamic> firestoreData,
  ConfirmBookingResultStruct? confirmBookingResult,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (confirmBookingResult == null) {
    return;
  }
  if (confirmBookingResult.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && confirmBookingResult.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final confirmBookingResultData =
      getConfirmBookingResultFirestoreData(confirmBookingResult, forFieldValue);
  final nestedData =
      confirmBookingResultData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields =
      confirmBookingResult.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getConfirmBookingResultFirestoreData(
  ConfirmBookingResultStruct? confirmBookingResult, [
  bool forFieldValue = false,
]) {
  if (confirmBookingResult == null) {
    return {};
  }
  final firestoreData = mapToFirestore(confirmBookingResult.toMap());

  // Add any Firestore field values
  mapToFirestore(confirmBookingResult.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getConfirmBookingResultListFirestoreData(
  List<ConfirmBookingResultStruct>? confirmBookingResults,
) =>
    confirmBookingResults
        ?.map((e) => getConfirmBookingResultFirestoreData(e, true))
        .toList() ??
    [];
