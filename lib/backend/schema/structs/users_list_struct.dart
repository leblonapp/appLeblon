// ignore_for_file: unnecessary_getters_setters
import '/backend/algolia/serialization_util.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class UsersListStruct extends FFFirebaseStruct {
  UsersListStruct({
    DocumentReference? userA,
    DocumentReference? userB,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _userA = userA,
        _userB = userB,
        super(firestoreUtilData);

  // "userA" field.
  DocumentReference? _userA;
  DocumentReference? get userA => _userA;
  set userA(DocumentReference? val) => _userA = val;

  bool hasUserA() => _userA != null;

  // "userB" field.
  DocumentReference? _userB;
  DocumentReference? get userB => _userB;
  set userB(DocumentReference? val) => _userB = val;

  bool hasUserB() => _userB != null;

  static UsersListStruct fromMap(Map<String, dynamic> data) => UsersListStruct(
        userA: data['userA'] as DocumentReference?,
        userB: data['userB'] as DocumentReference?,
      );

  static UsersListStruct? maybeFromMap(dynamic data) => data is Map
      ? UsersListStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'userA': _userA,
        'userB': _userB,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'userA': serializeParam(
          _userA,
          ParamType.DocumentReference,
        ),
        'userB': serializeParam(
          _userB,
          ParamType.DocumentReference,
        ),
      }.withoutNulls;

  static UsersListStruct fromSerializableMap(Map<String, dynamic> data) =>
      UsersListStruct(
        userA: deserializeParam(
          data['userA'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['users'],
        ),
        userB: deserializeParam(
          data['userB'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['users'],
        ),
      );

  static UsersListStruct fromAlgoliaData(Map<String, dynamic> data) =>
      UsersListStruct(
        userA: convertAlgoliaParam(
          data['userA'],
          ParamType.DocumentReference,
          false,
        ),
        userB: convertAlgoliaParam(
          data['userB'],
          ParamType.DocumentReference,
          false,
        ),
        firestoreUtilData: FirestoreUtilData(
          clearUnsetFields: false,
          create: true,
        ),
      );

  @override
  String toString() => 'UsersListStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is UsersListStruct &&
        userA == other.userA &&
        userB == other.userB;
  }

  @override
  int get hashCode => const ListEquality().hash([userA, userB]);
}

UsersListStruct createUsersListStruct({
  DocumentReference? userA,
  DocumentReference? userB,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    UsersListStruct(
      userA: userA,
      userB: userB,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

UsersListStruct? updateUsersListStruct(
  UsersListStruct? usersList, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    usersList
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addUsersListStructData(
  Map<String, dynamic> firestoreData,
  UsersListStruct? usersList,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (usersList == null) {
    return;
  }
  if (usersList.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && usersList.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final usersListData = getUsersListFirestoreData(usersList, forFieldValue);
  final nestedData = usersListData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = usersList.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getUsersListFirestoreData(
  UsersListStruct? usersList, [
  bool forFieldValue = false,
]) {
  if (usersList == null) {
    return {};
  }
  final firestoreData = mapToFirestore(usersList.toMap());

  // Add any Firestore field values
  mapToFirestore(usersList.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getUsersListListFirestoreData(
  List<UsersListStruct>? usersLists,
) =>
    usersLists?.map((e) => getUsersListFirestoreData(e, true)).toList() ?? [];
