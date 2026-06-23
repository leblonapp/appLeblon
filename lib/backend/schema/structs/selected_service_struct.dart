// ignore_for_file: unnecessary_getters_setters
import '/backend/algolia/serialization_util.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class SelectedServiceStruct extends FFFirebaseStruct {
  SelectedServiceStruct({
    String? serviceId,
    String? serviceName,
    double? price,
    int? durationMin,
    String? locationType,
    bool? isSelected,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _serviceId = serviceId,
        _serviceName = serviceName,
        _price = price,
        _durationMin = durationMin,
        _locationType = locationType,
        _isSelected = isSelected,
        super(firestoreUtilData);

  // "serviceId" field.
  String? _serviceId;
  String get serviceId => _serviceId ?? '';
  set serviceId(String? val) => _serviceId = val;

  bool hasServiceId() => _serviceId != null;

  // "serviceName" field.
  String? _serviceName;
  String get serviceName => _serviceName ?? '';
  set serviceName(String? val) => _serviceName = val;

  bool hasServiceName() => _serviceName != null;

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

  // "isSelected" field.
  bool? _isSelected;
  bool get isSelected => _isSelected ?? false;
  set isSelected(bool? val) => _isSelected = val;

  bool hasIsSelected() => _isSelected != null;

  static SelectedServiceStruct fromMap(Map<String, dynamic> data) =>
      SelectedServiceStruct(
        serviceId: data['serviceId'] as String?,
        serviceName: data['serviceName'] as String?,
        price: castToType<double>(data['price']),
        durationMin: castToType<int>(data['durationMin']),
        locationType: data['locationType'] as String?,
        isSelected: data['isSelected'] as bool?,
      );

  static SelectedServiceStruct? maybeFromMap(dynamic data) => data is Map
      ? SelectedServiceStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'serviceId': _serviceId,
        'serviceName': _serviceName,
        'price': _price,
        'durationMin': _durationMin,
        'locationType': _locationType,
        'isSelected': _isSelected,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'serviceId': serializeParam(
          _serviceId,
          ParamType.String,
        ),
        'serviceName': serializeParam(
          _serviceName,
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
        'isSelected': serializeParam(
          _isSelected,
          ParamType.bool,
        ),
      }.withoutNulls;

  static SelectedServiceStruct fromSerializableMap(Map<String, dynamic> data) =>
      SelectedServiceStruct(
        serviceId: deserializeParam(
          data['serviceId'],
          ParamType.String,
          false,
        ),
        serviceName: deserializeParam(
          data['serviceName'],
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
        isSelected: deserializeParam(
          data['isSelected'],
          ParamType.bool,
          false,
        ),
      );

  static SelectedServiceStruct fromAlgoliaData(Map<String, dynamic> data) =>
      SelectedServiceStruct(
        serviceId: convertAlgoliaParam(
          data['serviceId'],
          ParamType.String,
          false,
        ),
        serviceName: convertAlgoliaParam(
          data['serviceName'],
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
  String toString() => 'SelectedServiceStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is SelectedServiceStruct &&
        serviceId == other.serviceId &&
        serviceName == other.serviceName &&
        price == other.price &&
        durationMin == other.durationMin &&
        locationType == other.locationType &&
        isSelected == other.isSelected;
  }

  @override
  int get hashCode => const ListEquality().hash(
      [serviceId, serviceName, price, durationMin, locationType, isSelected]);
}

SelectedServiceStruct createSelectedServiceStruct({
  String? serviceId,
  String? serviceName,
  double? price,
  int? durationMin,
  String? locationType,
  bool? isSelected,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    SelectedServiceStruct(
      serviceId: serviceId,
      serviceName: serviceName,
      price: price,
      durationMin: durationMin,
      locationType: locationType,
      isSelected: isSelected,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

SelectedServiceStruct? updateSelectedServiceStruct(
  SelectedServiceStruct? selectedService, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    selectedService
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addSelectedServiceStructData(
  Map<String, dynamic> firestoreData,
  SelectedServiceStruct? selectedService,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (selectedService == null) {
    return;
  }
  if (selectedService.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && selectedService.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final selectedServiceData =
      getSelectedServiceFirestoreData(selectedService, forFieldValue);
  final nestedData =
      selectedServiceData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = selectedService.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getSelectedServiceFirestoreData(
  SelectedServiceStruct? selectedService, [
  bool forFieldValue = false,
]) {
  if (selectedService == null) {
    return {};
  }
  final firestoreData = mapToFirestore(selectedService.toMap());

  // Add any Firestore field values
  mapToFirestore(selectedService.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getSelectedServiceListFirestoreData(
  List<SelectedServiceStruct>? selectedServices,
) =>
    selectedServices
        ?.map((e) => getSelectedServiceFirestoreData(e, true))
        .toList() ??
    [];
