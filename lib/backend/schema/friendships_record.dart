import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class FriendshipsRecord extends FirestoreRecord {
  FriendshipsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "senderId" field.
  String? _senderId;
  String get senderId => _senderId ?? '';
  bool hasSenderId() => _senderId != null;

  // "senderName" field.
  String? _senderName;
  String get senderName => _senderName ?? '';
  bool hasSenderName() => _senderName != null;

  // "receiverId" field.
  String? _receiverId;
  String get receiverId => _receiverId ?? '';
  bool hasReceiverId() => _receiverId != null;

  // "receiverName" field.
  String? _receiverName;
  String get receiverName => _receiverName ?? '';
  bool hasReceiverName() => _receiverName != null;

  // "status" field.
  String? _status;
  String get status => _status ?? '';
  bool hasStatus() => _status != null;

  // "userIds" field.
  List<String>? _userIds;
  List<String> get userIds => _userIds ?? const [];
  bool hasUserIds() => _userIds != null;

  // "requestedAt" field.
  DateTime? _requestedAt;
  DateTime? get requestedAt => _requestedAt;
  bool hasRequestedAt() => _requestedAt != null;

  // "acceptedAt" field.
  DateTime? _acceptedAt;
  DateTime? get acceptedAt => _acceptedAt;
  bool hasAcceptedAt() => _acceptedAt != null;

  void _initializeFields() {
    _senderId = snapshotData['senderId'] as String?;
    _senderName = snapshotData['senderName'] as String?;
    _receiverId = snapshotData['receiverId'] as String?;
    _receiverName = snapshotData['receiverName'] as String?;
    _status = snapshotData['status'] as String?;
    _userIds = getDataList(snapshotData['userIds']);
    _requestedAt = snapshotData['requestedAt'] as DateTime?;
    _acceptedAt = snapshotData['acceptedAt'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('friendships');

  static Stream<FriendshipsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => FriendshipsRecord.fromSnapshot(s));

  static Future<FriendshipsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => FriendshipsRecord.fromSnapshot(s));

  static FriendshipsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      FriendshipsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static FriendshipsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      FriendshipsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'FriendshipsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is FriendshipsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createFriendshipsRecordData({
  String? senderId,
  String? senderName,
  String? receiverId,
  String? receiverName,
  String? status,
  DateTime? requestedAt,
  DateTime? acceptedAt,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'senderId': senderId,
      'senderName': senderName,
      'receiverId': receiverId,
      'receiverName': receiverName,
      'status': status,
      'requestedAt': requestedAt,
      'acceptedAt': acceptedAt,
    }.withoutNulls,
  );

  return firestoreData;
}

class FriendshipsRecordDocumentEquality implements Equality<FriendshipsRecord> {
  const FriendshipsRecordDocumentEquality();

  @override
  bool equals(FriendshipsRecord? e1, FriendshipsRecord? e2) {
    const listEquality = ListEquality();
    return e1?.senderId == e2?.senderId &&
        e1?.senderName == e2?.senderName &&
        e1?.receiverId == e2?.receiverId &&
        e1?.receiverName == e2?.receiverName &&
        e1?.status == e2?.status &&
        listEquality.equals(e1?.userIds, e2?.userIds) &&
        e1?.requestedAt == e2?.requestedAt &&
        e1?.acceptedAt == e2?.acceptedAt;
  }

  @override
  int hash(FriendshipsRecord? e) => const ListEquality().hash([
        e?.senderId,
        e?.senderName,
        e?.receiverId,
        e?.receiverName,
        e?.status,
        e?.userIds,
        e?.requestedAt,
        e?.acceptedAt
      ]);

  @override
  bool isValidKey(Object? o) => o is FriendshipsRecord;
}
