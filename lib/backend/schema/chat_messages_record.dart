import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ChatMessagesRecord extends FirestoreRecord {
  ChatMessagesRecord._(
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

  // "senderAvatarUrl" field.
  String? _senderAvatarUrl;
  String get senderAvatarUrl => _senderAvatarUrl ?? '';
  bool hasSenderAvatarUrl() => _senderAvatarUrl != null;

  // "type" field.
  String? _type;
  String get type => _type ?? '';
  bool hasType() => _type != null;

  // "text" field.
  String? _text;
  String get text => _text ?? '';
  bool hasText() => _text != null;

  // "isRead" field.
  bool? _isRead;
  bool get isRead => _isRead ?? false;
  bool hasIsRead() => _isRead != null;

  // "bookingStatus" field.
  String? _bookingStatus;
  String get bookingStatus => _bookingStatus ?? '';
  bool hasBookingStatus() => _bookingStatus != null;

  // "paymentAmount" field.
  double? _paymentAmount;
  double get paymentAmount => _paymentAmount ?? 0.0;
  bool hasPaymentAmount() => _paymentAmount != null;

  // "paymentStatus" field.
  String? _paymentStatus;
  String get paymentStatus => _paymentStatus ?? '';
  bool hasPaymentStatus() => _paymentStatus != null;

  // "paymentMethod" field.
  String? _paymentMethod;
  String get paymentMethod => _paymentMethod ?? '';
  bool hasPaymentMethod() => _paymentMethod != null;

  // "createdAt" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "rescheduleDate" field.
  String? _rescheduleDate;
  String get rescheduleDate => _rescheduleDate ?? '';
  bool hasRescheduleDate() => _rescheduleDate != null;

  // "rescheduleTime" field.
  String? _rescheduleTime;
  String get rescheduleTime => _rescheduleTime ?? '';
  bool hasRescheduleTime() => _rescheduleTime != null;

  // "rescheduleStatus" field.
  String? _rescheduleStatus;
  String get rescheduleStatus => _rescheduleStatus ?? '';
  bool hasRescheduleStatus() => _rescheduleStatus != null;

  // "serviceNote" field.
  String? _serviceNote;
  String get serviceNote => _serviceNote ?? '';
  bool hasServiceNote() => _serviceNote != null;

  // "servicePhotoUrl" field.
  String? _servicePhotoUrl;
  String get servicePhotoUrl => _servicePhotoUrl ?? '';
  bool hasServicePhotoUrl() => _servicePhotoUrl != null;

  // "imageUrl" field.
  String? _imageUrl;
  String get imageUrl => _imageUrl ?? '';
  bool hasImageUrl() => _imageUrl != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _senderId = snapshotData['senderId'] as String?;
    _senderName = snapshotData['senderName'] as String?;
    _senderAvatarUrl = snapshotData['senderAvatarUrl'] as String?;
    _type = snapshotData['type'] as String?;
    _text = snapshotData['text'] as String?;
    _isRead = snapshotData['isRead'] as bool?;
    _bookingStatus = snapshotData['bookingStatus'] as String?;
    _paymentAmount = castToType<double>(snapshotData['paymentAmount']);
    _paymentStatus = snapshotData['paymentStatus'] as String?;
    _paymentMethod = snapshotData['paymentMethod'] as String?;
    _createdAt = snapshotData['createdAt'] as DateTime?;
    _rescheduleDate = snapshotData['rescheduleDate'] as String?;
    _rescheduleTime = snapshotData['rescheduleTime'] as String?;
    _rescheduleStatus = snapshotData['rescheduleStatus'] as String?;
    _serviceNote = snapshotData['serviceNote'] as String?;
    _servicePhotoUrl = snapshotData['servicePhotoUrl'] as String?;
    _imageUrl = snapshotData['imageUrl'] as String?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('chatMessages')
          : FirebaseFirestore.instance.collectionGroup('chatMessages');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('chatMessages').doc(id);

  static Stream<ChatMessagesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ChatMessagesRecord.fromSnapshot(s));

  static Future<ChatMessagesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ChatMessagesRecord.fromSnapshot(s));

  static ChatMessagesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ChatMessagesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ChatMessagesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ChatMessagesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ChatMessagesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ChatMessagesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createChatMessagesRecordData({
  String? senderId,
  String? senderName,
  String? senderAvatarUrl,
  String? type,
  String? text,
  bool? isRead,
  String? bookingStatus,
  double? paymentAmount,
  String? paymentStatus,
  String? paymentMethod,
  DateTime? createdAt,
  String? rescheduleDate,
  String? rescheduleTime,
  String? rescheduleStatus,
  String? serviceNote,
  String? servicePhotoUrl,
  String? imageUrl,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'senderId': senderId,
      'senderName': senderName,
      'senderAvatarUrl': senderAvatarUrl,
      'type': type,
      'text': text,
      'isRead': isRead,
      'bookingStatus': bookingStatus,
      'paymentAmount': paymentAmount,
      'paymentStatus': paymentStatus,
      'paymentMethod': paymentMethod,
      'createdAt': createdAt,
      'rescheduleDate': rescheduleDate,
      'rescheduleTime': rescheduleTime,
      'rescheduleStatus': rescheduleStatus,
      'serviceNote': serviceNote,
      'servicePhotoUrl': servicePhotoUrl,
      'imageUrl': imageUrl,
    }.withoutNulls,
  );

  return firestoreData;
}

class ChatMessagesRecordDocumentEquality
    implements Equality<ChatMessagesRecord> {
  const ChatMessagesRecordDocumentEquality();

  @override
  bool equals(ChatMessagesRecord? e1, ChatMessagesRecord? e2) {
    return e1?.senderId == e2?.senderId &&
        e1?.senderName == e2?.senderName &&
        e1?.senderAvatarUrl == e2?.senderAvatarUrl &&
        e1?.type == e2?.type &&
        e1?.text == e2?.text &&
        e1?.isRead == e2?.isRead &&
        e1?.bookingStatus == e2?.bookingStatus &&
        e1?.paymentAmount == e2?.paymentAmount &&
        e1?.paymentStatus == e2?.paymentStatus &&
        e1?.paymentMethod == e2?.paymentMethod &&
        e1?.createdAt == e2?.createdAt &&
        e1?.rescheduleDate == e2?.rescheduleDate &&
        e1?.rescheduleTime == e2?.rescheduleTime &&
        e1?.rescheduleStatus == e2?.rescheduleStatus &&
        e1?.serviceNote == e2?.serviceNote &&
        e1?.servicePhotoUrl == e2?.servicePhotoUrl &&
        e1?.imageUrl == e2?.imageUrl;
  }

  @override
  int hash(ChatMessagesRecord? e) => const ListEquality().hash([
        e?.senderId,
        e?.senderName,
        e?.senderAvatarUrl,
        e?.type,
        e?.text,
        e?.isRead,
        e?.bookingStatus,
        e?.paymentAmount,
        e?.paymentStatus,
        e?.paymentMethod,
        e?.createdAt,
        e?.rescheduleDate,
        e?.rescheduleTime,
        e?.rescheduleStatus,
        e?.serviceNote,
        e?.servicePhotoUrl,
        e?.imageUrl
      ]);

  @override
  bool isValidKey(Object? o) => o is ChatMessagesRecord;
}
