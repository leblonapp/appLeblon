import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PaymentGatewaysRecord extends FirestoreRecord {
  PaymentGatewaysRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "displayName" field.
  String? _displayName;
  String get displayName => _displayName ?? '';
  bool hasDisplayName() => _displayName != null;

  // "logoUrl" field.
  String? _logoUrl;
  String get logoUrl => _logoUrl ?? '';
  bool hasLogoUrl() => _logoUrl != null;

  // "isActive" field.
  bool? _isActive;
  bool get isActive => _isActive ?? false;
  bool hasIsActive() => _isActive != null;

  // "isTestMode" field.
  bool? _isTestMode;
  bool get isTestMode => _isTestMode ?? false;
  bool hasIsTestMode() => _isTestMode != null;

  // "testPublicKey" field.
  String? _testPublicKey;
  String get testPublicKey => _testPublicKey ?? '';
  bool hasTestPublicKey() => _testPublicKey != null;

  // "prodPublicKey" field.
  String? _prodPublicKey;
  String get prodPublicKey => _prodPublicKey ?? '';
  bool hasProdPublicKey() => _prodPublicKey != null;

  // "supportedMethods" field.
  List<String>? _supportedMethods;
  List<String> get supportedMethods => _supportedMethods ?? const [];
  bool hasSupportedMethods() => _supportedMethods != null;

  // "feePct" field.
  double? _feePct;
  double get feePct => _feePct ?? 0.0;
  bool hasFeePct() => _feePct != null;

  // "currency" field.
  String? _currency;
  String get currency => _currency ?? '';
  bool hasCurrency() => _currency != null;

  // "createdAt" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  void _initializeFields() {
    _name = snapshotData['name'] as String?;
    _displayName = snapshotData['displayName'] as String?;
    _logoUrl = snapshotData['logoUrl'] as String?;
    _isActive = snapshotData['isActive'] as bool?;
    _isTestMode = snapshotData['isTestMode'] as bool?;
    _testPublicKey = snapshotData['testPublicKey'] as String?;
    _prodPublicKey = snapshotData['prodPublicKey'] as String?;
    _supportedMethods = getDataList(snapshotData['supportedMethods']);
    _feePct = castToType<double>(snapshotData['feePct']);
    _currency = snapshotData['currency'] as String?;
    _createdAt = snapshotData['createdAt'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('paymentGateways');

  static Stream<PaymentGatewaysRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => PaymentGatewaysRecord.fromSnapshot(s));

  static Future<PaymentGatewaysRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => PaymentGatewaysRecord.fromSnapshot(s));

  static PaymentGatewaysRecord fromSnapshot(DocumentSnapshot snapshot) =>
      PaymentGatewaysRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static PaymentGatewaysRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      PaymentGatewaysRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'PaymentGatewaysRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is PaymentGatewaysRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createPaymentGatewaysRecordData({
  String? name,
  String? displayName,
  String? logoUrl,
  bool? isActive,
  bool? isTestMode,
  String? testPublicKey,
  String? prodPublicKey,
  double? feePct,
  String? currency,
  DateTime? createdAt,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'name': name,
      'displayName': displayName,
      'logoUrl': logoUrl,
      'isActive': isActive,
      'isTestMode': isTestMode,
      'testPublicKey': testPublicKey,
      'prodPublicKey': prodPublicKey,
      'feePct': feePct,
      'currency': currency,
      'createdAt': createdAt,
    }.withoutNulls,
  );

  return firestoreData;
}

class PaymentGatewaysRecordDocumentEquality
    implements Equality<PaymentGatewaysRecord> {
  const PaymentGatewaysRecordDocumentEquality();

  @override
  bool equals(PaymentGatewaysRecord? e1, PaymentGatewaysRecord? e2) {
    const listEquality = ListEquality();
    return e1?.name == e2?.name &&
        e1?.displayName == e2?.displayName &&
        e1?.logoUrl == e2?.logoUrl &&
        e1?.isActive == e2?.isActive &&
        e1?.isTestMode == e2?.isTestMode &&
        e1?.testPublicKey == e2?.testPublicKey &&
        e1?.prodPublicKey == e2?.prodPublicKey &&
        listEquality.equals(e1?.supportedMethods, e2?.supportedMethods) &&
        e1?.feePct == e2?.feePct &&
        e1?.currency == e2?.currency &&
        e1?.createdAt == e2?.createdAt;
  }

  @override
  int hash(PaymentGatewaysRecord? e) => const ListEquality().hash([
        e?.name,
        e?.displayName,
        e?.logoUrl,
        e?.isActive,
        e?.isTestMode,
        e?.testPublicKey,
        e?.prodPublicKey,
        e?.supportedMethods,
        e?.feePct,
        e?.currency,
        e?.createdAt
      ]);

  @override
  bool isValidKey(Object? o) => o is PaymentGatewaysRecord;
}
