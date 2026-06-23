import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ChatRoomsRecord extends FirestoreRecord {
  ChatRoomsRecord._(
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

  // "clientName" field.
  String? _clientName;
  String get clientName => _clientName ?? '';
  bool hasClientName() => _clientName != null;

  // "clientAvatarUrl" field.
  String? _clientAvatarUrl;
  String get clientAvatarUrl => _clientAvatarUrl ?? '';
  bool hasClientAvatarUrl() => _clientAvatarUrl != null;

  // "providerId" field.
  String? _providerId;
  String get providerId => _providerId ?? '';
  bool hasProviderId() => _providerId != null;

  // "providerName" field.
  String? _providerName;
  String get providerName => _providerName ?? '';
  bool hasProviderName() => _providerName != null;

  // "providerAvatarUrl" field.
  String? _providerAvatarUrl;
  String get providerAvatarUrl => _providerAvatarUrl ?? '';
  bool hasProviderAvatarUrl() => _providerAvatarUrl != null;

  // "lastMessage" field.
  String? _lastMessage;
  String get lastMessage => _lastMessage ?? '';
  bool hasLastMessage() => _lastMessage != null;

  // "lastMessageType" field.
  String? _lastMessageType;
  String get lastMessageType => _lastMessageType ?? '';
  bool hasLastMessageType() => _lastMessageType != null;

  // "lastSenderId" field.
  String? _lastSenderId;
  String get lastSenderId => _lastSenderId ?? '';
  bool hasLastSenderId() => _lastSenderId != null;

  // "unreadClient" field.
  int? _unreadClient;
  int get unreadClient => _unreadClient ?? 0;
  bool hasUnreadClient() => _unreadClient != null;

  // "unreadProvider" field.
  int? _unreadProvider;
  int get unreadProvider => _unreadProvider ?? 0;
  bool hasUnreadProvider() => _unreadProvider != null;

  // "status" field.
  String? _status;
  String get status => _status ?? '';
  bool hasStatus() => _status != null;

  // "createdAt" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "updatedAt" field.
  DateTime? _updatedAt;
  DateTime? get updatedAt => _updatedAt;
  bool hasUpdatedAt() => _updatedAt != null;

  void _initializeFields() {
    _bookingId = snapshotData['bookingId'] as String?;
    _bookingRef = snapshotData['bookingRef'] as DocumentReference?;
    _clientId = snapshotData['clientId'] as String?;
    _clientName = snapshotData['clientName'] as String?;
    _clientAvatarUrl = snapshotData['clientAvatarUrl'] as String?;
    _providerId = snapshotData['providerId'] as String?;
    _providerName = snapshotData['providerName'] as String?;
    _providerAvatarUrl = snapshotData['providerAvatarUrl'] as String?;
    _lastMessage = snapshotData['lastMessage'] as String?;
    _lastMessageType = snapshotData['lastMessageType'] as String?;
    _lastSenderId = snapshotData['lastSenderId'] as String?;
    _unreadClient = castToType<int>(snapshotData['unreadClient']);
    _unreadProvider = castToType<int>(snapshotData['unreadProvider']);
    _status = snapshotData['status'] as String?;
    _createdAt = snapshotData['createdAt'] as DateTime?;
    _updatedAt = snapshotData['updatedAt'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('chatRooms');

  static Stream<ChatRoomsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ChatRoomsRecord.fromSnapshot(s));

  static Future<ChatRoomsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ChatRoomsRecord.fromSnapshot(s));

  static ChatRoomsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ChatRoomsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ChatRoomsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ChatRoomsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ChatRoomsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ChatRoomsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createChatRoomsRecordData({
  String? bookingId,
  DocumentReference? bookingRef,
  String? clientId,
  String? clientName,
  String? clientAvatarUrl,
  String? providerId,
  String? providerName,
  String? providerAvatarUrl,
  String? lastMessage,
  String? lastMessageType,
  String? lastSenderId,
  int? unreadClient,
  int? unreadProvider,
  String? status,
  DateTime? createdAt,
  DateTime? updatedAt,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'bookingId': bookingId,
      'bookingRef': bookingRef,
      'clientId': clientId,
      'clientName': clientName,
      'clientAvatarUrl': clientAvatarUrl,
      'providerId': providerId,
      'providerName': providerName,
      'providerAvatarUrl': providerAvatarUrl,
      'lastMessage': lastMessage,
      'lastMessageType': lastMessageType,
      'lastSenderId': lastSenderId,
      'unreadClient': unreadClient,
      'unreadProvider': unreadProvider,
      'status': status,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    }.withoutNulls,
  );

  return firestoreData;
}

class ChatRoomsRecordDocumentEquality implements Equality<ChatRoomsRecord> {
  const ChatRoomsRecordDocumentEquality();

  @override
  bool equals(ChatRoomsRecord? e1, ChatRoomsRecord? e2) {
    return e1?.bookingId == e2?.bookingId &&
        e1?.bookingRef == e2?.bookingRef &&
        e1?.clientId == e2?.clientId &&
        e1?.clientName == e2?.clientName &&
        e1?.clientAvatarUrl == e2?.clientAvatarUrl &&
        e1?.providerId == e2?.providerId &&
        e1?.providerName == e2?.providerName &&
        e1?.providerAvatarUrl == e2?.providerAvatarUrl &&
        e1?.lastMessage == e2?.lastMessage &&
        e1?.lastMessageType == e2?.lastMessageType &&
        e1?.lastSenderId == e2?.lastSenderId &&
        e1?.unreadClient == e2?.unreadClient &&
        e1?.unreadProvider == e2?.unreadProvider &&
        e1?.status == e2?.status &&
        e1?.createdAt == e2?.createdAt &&
        e1?.updatedAt == e2?.updatedAt;
  }

  @override
  int hash(ChatRoomsRecord? e) => const ListEquality().hash([
        e?.bookingId,
        e?.bookingRef,
        e?.clientId,
        e?.clientName,
        e?.clientAvatarUrl,
        e?.providerId,
        e?.providerName,
        e?.providerAvatarUrl,
        e?.lastMessage,
        e?.lastMessageType,
        e?.lastSenderId,
        e?.unreadClient,
        e?.unreadProvider,
        e?.status,
        e?.createdAt,
        e?.updatedAt
      ]);

  @override
  bool isValidKey(Object? o) => o is ChatRoomsRecord;
}
