// ignore_for_file: unnecessary_getters_setters
import '/backend/algolia/serialization_util.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class ServiceCardStruct extends FFFirebaseStruct {
  ServiceCardStruct({
    String? name,
    double? price,
    int? durationMin,
    String? locationType,
    String? serviceId,
    bool? isSelected,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _name = name,
        _price = price,
        _durationMin = durationMin,
        _locationType = locationType,
        _serviceId = serviceId,
        _isSelected = isSelected,
        super(firestoreUtilData);

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "price" field.
  double? _price;
  double get price => _price ?? 0.0;
  set price(double? val) => _price = val;

  void incrementPrice(double amount) => price = price + amount;

  bool hasPrice() => _price != null;

  // "durationMin" field.
  int? _durationMin;
  int get durationMin => _durationMin ?? 0;
  set durationMin(int? val) => _durationMin = val;

  void incrementDurationMin(int amount) => durationMin = durationMin + amount;

  bool hasDurationMin() => _durationMin != null;

  // "locationType" field.
  String? _locationType;
  String get locationType => _locationType ?? '';
  set locationType(String? val) => _locationType = val;

  bool hasLocationType() => _locationType != null;

  // "serviceId" field.
  String? _serviceId;
  String get serviceId => _serviceId ?? '';
  set serviceId(String? val) => _serviceId = val;

  bool hasServiceId() => _serviceId != null;

  // "isSelected" field.
  bool? _isSelected;
  bool get isSelected => _isSelected ?? false;
  set isSelected(bool? val) => _isSelected = val;

  bool hasIsSelected() => _isSelected != null;

  static ServiceCardStruct fromMap(Map<String, dynamic> data) =>
      ServiceCardStruct(
        name: data['name'] as String?,
        price: castToType<double>(data['price']),
        durationMin: castToType<int>(data['durationMin']),
        locationType: data['locationType'] as String?,
        serviceId: data['serviceId'] as String?,
        isSelected: data['isSelected'] as bool?,
      );

  static ServiceCardStruct? maybeFromMap(dynamic data) => data is Map
      ? ServiceCardStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'name': _name,
        'price': _price,
        'durationMin': _durationMin,
        'locationType': _locationType,
        'serviceId': _serviceId,
        'isSelected': _isSelected,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'price': serializeParam(
          _price,
          ParamType.double,
        ),
        'durationMin': serializeParam(
          _durationMin,
          ParamType.int,
        ),
        'locationType': serializeParam(
          _locationType,
          ParamType.String,
        ),
        'serviceId': serializeParam(
          _serviceId,
          ParamType.String,
        ),
        'isSelected': serializeParam(
          _isSelected,
          ParamType.bool,
        ),
      }.withoutNulls;

  static ServiceCardStruct fromSerializableMap(Map<String, dynamic> data) =>
      ServiceCardStruct(
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        price: deserializeParam(
          data['price'],
          ParamType.double,
          false,
        ),
        durationMin: deserializeParam(
          data['durationMin'],
          ParamType.int,
          false,
        ),
        locationType: deserializeParam(
          data['locationType'],
          ParamType.String,
          false,
        ),
        serviceId: deserializeParam(
          data['serviceId'],
          ParamType.String,
          false,
        ),
        isSelected: deserializeParam(
          data['isSelected'],
          ParamType.bool,
          false,
        ),
      );

  static ServiceCardStruct fromAlgoliaData(Map<String, dynamic> data) =>
      ServiceCardStruct(
        name: convertAlgoliaParam(
          data['name'],
          ParamType.String,
          false,
        ),
        price: convertAlgoliaParam(
          data['price'],
          ParamType.double,
          false,
        ),
        durationMin: convertAlgoliaParam(
          data['durationMin'],
          ParamType.int,
          false,
        ),
        locationType: convertAlgoliaParam(
          data['locationType'],
          ParamType.String,
          false,
        ),
        serviceId: convertAlgoliaParam(
          data['serviceId'],
          ParamType.String,
          false,
        ),
        isSelected: convertAlgoliaParam(
          data['isSelected'],
          ParamType.bool,
          false,
        ),
        firestoreUtilData: FirestoreUtilData(
          clearUnsetFields: false,
          create: true,
        ),
      );

  @override
  String toString() => 'ServiceCardStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ServiceCardStruct &&
        name == other.name &&
        price == other.price &&
        durationMin == other.durationMin &&
        locationType == other.locationType &&
        serviceId == other.serviceId &&
        isSelected == other.isSelected;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([name, price, durationMin, locationType, serviceId, isSelected]);
}

ServiceCardStruct createServiceCardStruct({
  String? name,
  double? price,
  int? durationMin,
  String? locationType,
  String? serviceId,
  bool? isSelected,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ServiceCardStruct(
      name: name,
      price: price,
      durationMin: durationMin,
      locationType: locationType,
      serviceId: serviceId,
      isSelected: isSelected,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ServiceCardStruct? updateServiceCardStruct(
  ServiceCardStruct? serviceCard, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    serviceCard
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addServiceCardStructData(
  Map<String, dynamic> firestoreData,
  ServiceCardStruct? serviceCard,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (serviceCard == null) {
    return;
  }
  if (serviceCard.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && serviceCard.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final serviceCardData =
      getServiceCardFirestoreData(serviceCard, forFieldValue);
  final nestedData =
      serviceCardData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = serviceCard.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getServiceCardFirestoreData(
  ServiceCardStruct? serviceCard, [
  bool forFieldValue = false,
]) {
  if (serviceCard == null) {
    return {};
  }
  final firestoreData = mapToFirestore(serviceCard.toMap());

  // Add any Firestore field values
  mapToFirestore(serviceCard.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getServiceCardListFirestoreData(
  List<ServiceCardStruct>? serviceCards,
) =>
    serviceCards?.map((e) => getServiceCardFirestoreData(e, true)).toList() ??
    [];
