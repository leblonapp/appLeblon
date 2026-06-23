import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PaymentsRecord extends FirestoreRecord {
  PaymentsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "bookingId" field.
  String? _bookingId;
  String get bookingId => _bookingId ?? '';
  bool hasBookingId() => _bookingId != null;

  // "bookingRef" field.
  DocumentReference? _bookingRef;
  DocumentReference? get bookingRef => _bookingRef;
  bool hasBookingRef() => _bookingRef != null;

  // "clientId" field.
  String? _clientId;
  String get clientId => _clientId ?? '';
  bool hasClientId() => _clientId != null;

  // "providerId" field.
  String? _providerId;
  String get providerId => _providerId ?? '';
  bool hasProviderId() => _providerId != null;

  // "amount" field.
  double? _amount;
  double get amount => _amount ?? 0.0;
  bool hasAmount() => _amount != null;

  // "platformFee" field.
  double? _platformFee;
  double get platformFee => _platformFee ?? 0.0;
  bool hasPlatformFee() => _platformFee != null;

  // "providerAmount" field.
  double? _providerAmount;
  double get providerAmount => _providerAmount ?? 0.0;
  bool hasProviderAmount() => _providerAmount != null;

  // "currency" field.
  String? _currency;
  String get currency => _currency ?? '';
  bool hasCurrency() => _currency != null;

  // "method" field.
  String? _method;
  String get method => _method ?? '';
  bool hasMethod() => _method != null;

  // "gateway" field.
  String? _gateway;
  String get gateway => _gateway ?? '';
  bool hasGateway() => _gateway != null;

  // "status" field.
  String? _status;
  String get status => _status ?? '';
  bool hasStatus() => _status != null;

  // "gatewayTransactionId" field.
  String? _gatewayTransactionId;
  String get gatewayTransactionId => _gatewayTransactionId ?? '';
  bool hasGatewayTransactionId() => _gatewayTransactionId != null;

  // "isTestMode" field.
  bool? _isTestMode;
  bool get isTestMode => _isTestMode ?? false;
  bool hasIsTestMode() => _isTestMode != null;

  // "createdAt" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "paidAt" field.
  DateTime? _paidAt;
  DateTime? get paidAt => _paidAt;
  bool hasPaidAt() => _paidAt != null;

  // "releasedAt" field.
  DateTime? _releasedAt;
  DateTime? get releasedAt => _releasedAt;
  bool hasReleasedAt() => _releasedAt != null;

  // "failureReason" field.
  String? _failureReason;
  String get failureReason => _failureReason ?? '';
  bool hasFailureReason() => _failureReason != null;

  // "providerName" field.
  String? _providerName;
  String get providerName => _providerName ?? '';
  bool hasProviderName() => _providerName != null;

  void _initializeFields() {
    _bookingId = snapshotData['bookingId'] as String?;
    _bookingRef = snapshotData['bookingRef'] as DocumentReference?;
    _clientId = snapshotData['clientId'] as String?;
    _providerId = snapshotData['providerId'] as String?;
    _amount = castToType<double>(snapshotData['amount']);
    _platformFee = castToType<double>(snapshotData['platformFee']);
    _providerAmount = castToType<double>(snapshotData['providerAmount']);
    _currency = snapshotData['currency'] as String?;
    _method = snapshotData['method'] as String?;
    _gateway = snapshotData['gateway'] as String?;
    _status = snapshotData['status'] as String?;
    _gatewayTransactionId = snapshotData['gatewayTransactionId'] as String?;
    _isTestMode = snapshotData['isTestMode'] as bool?;
    _createdAt = snapshotData['createdAt'] as DateTime?;
    _paidAt = snapshotData['paidAt'] as DateTime?;
    _releasedAt = snapshotData['releasedAt'] as DateTime?;
    _failureReason = snapshotData['failureReason'] as String?;
    _providerName = snapshotData['providerName'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('payments');

  static Stream<PaymentsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => PaymentsRecord.fromSnapshot(s));

  static Future<PaymentsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => PaymentsRecord.fromSnapshot(s));

  static PaymentsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      PaymentsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static PaymentsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      PaymentsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'PaymentsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is PaymentsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createPaymentsRecordData({
  String? bookingId,
  DocumentReference? bookingRef,
  String? clientId,
  String? providerId,
  double? amount,
  double? platformFee,
  double? providerAmount,
  String? currency,
  String? method,
  String? gateway,
  String? status,
  String? gatewayTransactionId,
  bool? isTestMode,
  DateTime? createdAt,
  DateTime? paidAt,
  DateTime? releasedAt,
  String? failureReason,
  String? providerName,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'bookingId': bookingId,
      'bookingRef': bookingRef,
      'clientId': clientId,
      'providerId': providerId,
      'amount': amount,
      'platformFee': platformFee,
      'providerAmount': providerAmount,
      'currency': currency,
      'method': method,
      'gateway': gateway,
      'status': status,
      'gatewayTransactionId': gatewayTransactionId,
      'isTestMode': isTestMode,
      'createdAt': createdAt,
      'paidAt': paidAt,
      'releasedAt': releasedAt,
      'failureReason': failureReason,
      'providerName': providerName,
    }.withoutNulls,
  );

  return firestoreData;
}

class PaymentsRecordDocumentEquality implements Equality<PaymentsRecord> {
  const PaymentsRecordDocumentEquality();

  @override
  bool equals(PaymentsRecord? e1, PaymentsRecord? e2) {
    return e1?.bookingId == e2?.bookingId &&
        e1?.bookingRef == e2?.bookingRef &&
        e1?.clientId == e2?.clientId &&
        e1?.providerId == e2?.providerId &&
        e1?.amount == e2?.amount &&
        e1?.platformFee == e2?.platformFee &&
        e1?.providerAmount == e2?.providerAmount &&
        e1?.currency == e2?.currency &&
        e1?.method == e2?.method &&
        e1?.gateway == e2?.gateway &&
        e1?.status == e2?.status &&
        e1?.gatewayTransactionId == e2?.gatewayTransactionId &&
        e1?.isTestMode == e2?.isTestMode &&
        e1?.createdAt == e2?.createdAt &&
        e1?.paidAt == e2?.paidAt &&
        e1?.releasedAt == e2?.releasedAt &&
        e1?.failureReason == e2?.failureReason &&
        e1?.providerName == e2?.providerName;
  }

  @override
  int hash(PaymentsRecord? e) => const ListEquality().hash([
        e?.bookingId,
        e?.bookingRef,
        e?.clientId,
        e?.providerId,
        e?.amount,
        e?.platformFee,
        e?.providerAmount,
        e?.currency,
        e?.method,
        e?.gateway,
        e?.status,
        e?.gatewayTransactionId,
        e?.isTestMode,
        e?.createdAt,
        e?.paidAt,
        e?.releasedAt,
        e?.failureReason,
        e?.providerName
      ]);

  @override
  bool isValidKey(Object? o) => o is PaymentsRecord;
}
