import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class BookingsRecord extends FirestoreRecord {
  BookingsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "bookingType" field.
  String? _bookingType;
  String get bookingType => _bookingType ?? '';
  bool hasBookingType() => _bookingType != null;

  // "clientId" field.
  String? _clientId;
  String get clientId => _clientId ?? '';
  bool hasClientId() => _clientId != null;

  // "providerId" field.
  String? _providerId;
  String get providerId => _providerId ?? '';
  bool hasProviderId() => _providerId != null;

  // "serviceId" field.
  String? _serviceId;
  String get serviceId => _serviceId ?? '';
  bool hasServiceId() => _serviceId != null;

  // "clientName" field.
  String? _clientName;
  String get clientName => _clientName ?? '';
  bool hasClientName() => _clientName != null;

  // "providerName" field.
  String? _providerName;
  String get providerName => _providerName ?? '';
  bool hasProviderName() => _providerName != null;

  // "scheduledDate" field.
  String? _scheduledDate;
  String get scheduledDate => _scheduledDate ?? '';
  bool hasScheduledDate() => _scheduledDate != null;

  // "scheduledTime" field.
  String? _scheduledTime;
  String get scheduledTime => _scheduledTime ?? '';
  bool hasScheduledTime() => _scheduledTime != null;

  // "scheduledAt" field.
  DateTime? _scheduledAt;
  DateTime? get scheduledAt => _scheduledAt;
  bool hasScheduledAt() => _scheduledAt != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  // "preferredWindow" field.
  String? _preferredWindow;
  String get preferredWindow => _preferredWindow ?? '';
  bool hasPreferredWindow() => _preferredWindow != null;

  // "preferredDate" field.
  String? _preferredDate;
  String get preferredDate => _preferredDate ?? '';
  bool hasPreferredDate() => _preferredDate != null;

  // "status" field.
  String? _status;
  String get status => _status ?? '';
  bool hasStatus() => _status != null;

  // "cancelledBy" field.
  String? _cancelledBy;
  String get cancelledBy => _cancelledBy ?? '';
  bool hasCancelledBy() => _cancelledBy != null;

  // "cancelReason" field.
  String? _cancelReason;
  String get cancelReason => _cancelReason ?? '';
  bool hasCancelReason() => _cancelReason != null;

  // "paymentMethod" field.
  String? _paymentMethod;
  String get paymentMethod => _paymentMethod ?? '';
  bool hasPaymentMethod() => _paymentMethod != null;

  // "paymentStatus" field.
  String? _paymentStatus;
  String get paymentStatus => _paymentStatus ?? '';
  bool hasPaymentStatus() => _paymentStatus != null;

  // "clientNotes" field.
  String? _clientNotes;
  String get clientNotes => _clientNotes ?? '';
  bool hasClientNotes() => _clientNotes != null;

  // "createdAt" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "confirmedAt" field.
  DateTime? _confirmedAt;
  DateTime? get confirmedAt => _confirmedAt;
  bool hasConfirmedAt() => _confirmedAt != null;

  // "completedAt" field.
  DateTime? _completedAt;
  DateTime? get completedAt => _completedAt;
  bool hasCompletedAt() => _completedAt != null;

  // "totalPrice" field.
  double? _totalPrice;
  double get totalPrice => _totalPrice ?? 0.0;
  bool hasTotalPrice() => _totalPrice != null;

  // "totalDurationMin" field.
  int? _totalDurationMin;
  int get totalDurationMin => _totalDurationMin ?? 0;
  bool hasTotalDurationMin() => _totalDurationMin != null;

  // "itemCount" field.
  int? _itemCount;
  int get itemCount => _itemCount ?? 0;
  bool hasItemCount() => _itemCount != null;

  // "providersRef" field.
  DocumentReference? _providersRef;
  DocumentReference? get providersRef => _providersRef;
  bool hasProvidersRef() => _providersRef != null;

  // "chatRoomId" field.
  String? _chatRoomId;
  String get chatRoomId => _chatRoomId ?? '';
  bool hasChatRoomId() => _chatRoomId != null;

  // "hasChatRoom" field.
  bool? _hasChatRoom;
  bool get hasChatRoom => _hasChatRoom ?? false;
  bool hasHasChatRoom() => _hasChatRoom != null;

  // "hasReview" field.
  bool? _hasReview;
  bool get hasReview => _hasReview ?? false;
  bool hasHasReview() => _hasReview != null;

  void _initializeFields() {
    _bookingType = snapshotData['bookingType'] as String?;
    _clientId = snapshotData['clientId'] as String?;
    _providerId = snapshotData['providerId'] as String?;
    _serviceId = snapshotData['serviceId'] as String?;
    _clientName = snapshotData['clientName'] as String?;
    _providerName = snapshotData['providerName'] as String?;
    _scheduledDate = snapshotData['scheduledDate'] as String?;
    _scheduledTime = snapshotData['scheduledTime'] as String?;
    _scheduledAt = snapshotData['scheduledAt'] as DateTime?;
    _description = snapshotData['description'] as String?;
    _preferredWindow = snapshotData['preferredWindow'] as String?;
    _preferredDate = snapshotData['preferredDate'] as String?;
    _status = snapshotData['status'] as String?;
    _cancelledBy = snapshotData['cancelledBy'] as String?;
    _cancelReason = snapshotData['cancelReason'] as String?;
    _paymentMethod = snapshotData['paymentMethod'] as String?;
    _paymentStatus = snapshotData['paymentStatus'] as String?;
    _clientNotes = snapshotData['clientNotes'] as String?;
    _createdAt = snapshotData['createdAt'] as DateTime?;
    _confirmedAt = snapshotData['confirmedAt'] as DateTime?;
    _completedAt = snapshotData['completedAt'] as DateTime?;
    _totalPrice = castToType<double>(snapshotData['totalPrice']);
    _totalDurationMin = castToType<int>(snapshotData['totalDurationMin']);
    _itemCount = castToType<int>(snapshotData['itemCount']);
    _providersRef = snapshotData['providersRef'] as DocumentReference?;
    _chatRoomId = snapshotData['chatRoomId'] as String?;
    _hasChatRoom = snapshotData['hasChatRoom'] as bool?;
    _hasReview = snapshotData['hasReview'] as bool?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('bookings');

  static Stream<BookingsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => BookingsRecord.fromSnapshot(s));

  static Future<BookingsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => BookingsRecord.fromSnapshot(s));

  static BookingsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      BookingsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static BookingsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      BookingsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'BookingsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is BookingsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createBookingsRecordData({
  String? bookingType,
  String? clientId,
  String? providerId,
  String? serviceId,
  String? clientName,
  String? providerName,
  String? scheduledDate,
  String? scheduledTime,
  DateTime? scheduledAt,
  String? description,
  String? preferredWindow,
  String? preferredDate,
  String? status,
  String? cancelledBy,
  String? cancelReason,
  String? paymentMethod,
  String? paymentStatus,
  String? clientNotes,
  DateTime? createdAt,
  DateTime? confirmedAt,
  DateTime? completedAt,
  double? totalPrice,
  int? totalDurationMin,
  int? itemCount,
  DocumentReference? providersRef,
  String? chatRoomId,
  bool? hasChatRoom,
  bool? hasReview,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'bookingType': bookingType,
      'clientId': clientId,
      'providerId': providerId,
      'serviceId': serviceId,
      'clientName': clientName,
      'providerName': providerName,
      'scheduledDate': scheduledDate,
      'scheduledTime': scheduledTime,
      'scheduledAt': scheduledAt,
      'description': description,
      'preferredWindow': preferredWindow,
      'preferredDate': preferredDate,
      'status': status,
      'cancelledBy': cancelledBy,
      'cancelReason': cancelReason,
      'paymentMethod': paymentMethod,
      'paymentStatus': paymentStatus,
      'clientNotes': clientNotes,
      'createdAt': createdAt,
      'confirmedAt': confirmedAt,
      'completedAt': completedAt,
      'totalPrice': totalPrice,
      'totalDurationMin': totalDurationMin,
      'itemCount': itemCount,
      'providersRef': providersRef,
      'chatRoomId': chatRoomId,
      'hasChatRoom': hasChatRoom,
      'hasReview': hasReview,
    }.withoutNulls,
  );

  return firestoreData;
}

class BookingsRecordDocumentEquality implements Equality<BookingsRecord> {
  const BookingsRecordDocumentEquality();

  @override
  bool equals(BookingsRecord? e1, BookingsRecord? e2) {
    return e1?.bookingType == e2?.bookingType &&
        e1?.clientId == e2?.clientId &&
        e1?.providerId == e2?.providerId &&
        e1?.serviceId == e2?.serviceId &&
        e1?.clientName == e2?.clientName &&
        e1?.providerName == e2?.providerName &&
        e1?.scheduledDate == e2?.scheduledDate &&
        e1?.scheduledTime == e2?.scheduledTime &&
        e1?.scheduledAt == e2?.scheduledAt &&
        e1?.description == e2?.description &&
        e1?.preferredWindow == e2?.preferredWindow &&
        e1?.preferredDate == e2?.preferredDate &&
        e1?.status == e2?.status &&
        e1?.cancelledBy == e2?.cancelledBy &&
        e1?.cancelReason == e2?.cancelReason &&
        e1?.paymentMethod == e2?.paymentMethod &&
        e1?.paymentStatus == e2?.paymentStatus &&
        e1?.clientNotes == e2?.clientNotes &&
        e1?.createdAt == e2?.createdAt &&
        e1?.confirmedAt == e2?.confirmedAt &&
        e1?.completedAt == e2?.completedAt &&
        e1?.totalPrice == e2?.totalPrice &&
        e1?.totalDurationMin == e2?.totalDurationMin &&
        e1?.itemCount == e2?.itemCount &&
        e1?.providersRef == e2?.providersRef &&
        e1?.chatRoomId == e2?.chatRoomId &&
        e1?.hasChatRoom == e2?.hasChatRoom &&
        e1?.hasReview == e2?.hasReview;
  }

  @override
  int hash(BookingsRecord? e) => const ListEquality().hash([
        e?.bookingType,
        e?.clientId,
        e?.providerId,
        e?.serviceId,
        e?.clientName,
        e?.providerName,
        e?.scheduledDate,
        e?.scheduledTime,
        e?.scheduledAt,
        e?.description,
        e?.preferredWindow,
        e?.preferredDate,
        e?.status,
        e?.cancelledBy,
        e?.cancelReason,
        e?.paymentMethod,
        e?.paymentStatus,
        e?.clientNotes,
        e?.createdAt,
        e?.confirmedAt,
        e?.completedAt,
        e?.totalPrice,
        e?.totalDurationMin,
        e?.itemCount,
        e?.providersRef,
        e?.chatRoomId,
        e?.hasChatRoom,
        e?.hasReview
      ]);

  @override
  bool isValidKey(Object? o) => o is BookingsRecord;
}
