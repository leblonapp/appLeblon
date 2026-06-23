import 'dart:async';

import '/backend/algolia/serialization_util.dart';
import '/backend/algolia/algolia_manager.dart';
import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ReviewsRecord extends FirestoreRecord {
  ReviewsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "bookingId" field.
  String? _bookingId;
  String get bookingId => _bookingId ?? '';
  bool hasBookingId() => _bookingId != null;

  // "clientId" field.
  String? _clientId;
  String get clientId => _clientId ?? '';
  bool hasClientId() => _clientId != null;

  // "providerId" field.
  String? _providerId;
  String get providerId => _providerId ?? '';
  bool hasProviderId() => _providerId != null;

  // "rating" field.
  int? _rating;
  int get rating => _rating ?? 0;
  bool hasRating() => _rating != null;

  // "comment" field.
  String? _comment;
  String get comment => _comment ?? '';
  bool hasComment() => _comment != null;

  // "serviceName" field.
  String? _serviceName;
  String get serviceName => _serviceName ?? '';
  bool hasServiceName() => _serviceName != null;

  // "clientName" field.
  String? _clientName;
  String get clientName => _clientName ?? '';
  bool hasClientName() => _clientName != null;

  // "isVisible" field.
  String? _isVisible;
  String get isVisible => _isVisible ?? '';
  bool hasIsVisible() => _isVisible != null;

  // "providerReply" field.
  String? _providerReply;
  String get providerReply => _providerReply ?? '';
  bool hasProviderReply() => _providerReply != null;

  // "createdAt" field.
  String? _createdAt;
  String get createdAt => _createdAt ?? '';
  bool hasCreatedAt() => _createdAt != null;

  void _initializeFields() {
    _bookingId = snapshotData['bookingId'] as String?;
    _clientId = snapshotData['clientId'] as String?;
    _providerId = snapshotData['providerId'] as String?;
    _rating = castToType<int>(snapshotData['rating']);
    _comment = snapshotData['comment'] as String?;
    _serviceName = snapshotData['serviceName'] as String?;
    _clientName = snapshotData['clientName'] as String?;
    _isVisible = snapshotData['isVisible'] as String?;
    _providerReply = snapshotData['providerReply'] as String?;
    _createdAt = snapshotData['createdAt'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('reviews');

  static Stream<ReviewsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ReviewsRecord.fromSnapshot(s));

  static Future<ReviewsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ReviewsRecord.fromSnapshot(s));

  static ReviewsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ReviewsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ReviewsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ReviewsRecord._(reference, mapFromFirestore(data));

  static ReviewsRecord fromAlgolia(AlgoliaObjectSnapshot snapshot) =>
      ReviewsRecord.getDocumentFromData(
        {
          'bookingId': snapshot.data['bookingId'],
          'clientId': snapshot.data['clientId'],
          'providerId': snapshot.data['providerId'],
          'rating': convertAlgoliaParam(
            snapshot.data['rating'],
            ParamType.int,
            false,
          ),
          'comment': snapshot.data['comment'],
          'serviceName': snapshot.data['serviceName'],
          'clientName': snapshot.data['clientName'],
          'isVisible': snapshot.data['isVisible'],
          'providerReply': snapshot.data['providerReply'],
          'createdAt': snapshot.data['createdAt'],
        },
        ReviewsRecord.collection.doc(snapshot.objectID),
      );

  static Future<List<ReviewsRecord>> search({
    String? term,
    FutureOr<LatLng>? location,
    int? maxResults,
    double? searchRadiusMeters,
    bool useCache = false,
  }) =>
      FFAlgoliaManager.instance
          .algoliaQuery(
            index: 'reviews',
            term: term,
            maxResults: maxResults,
            location: location,
            searchRadiusMeters: searchRadiusMeters,
            useCache: useCache,
          )
          .then((r) => r.map(fromAlgolia).toList());

  @override
  String toString() =>
      'ReviewsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ReviewsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createReviewsRecordData({
  String? bookingId,
  String? clientId,
  String? providerId,
  int? rating,
  String? comment,
  String? serviceName,
  String? clientName,
  String? isVisible,
  String? providerReply,
  String? createdAt,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'bookingId': bookingId,
      'clientId': clientId,
      'providerId': providerId,
      'rating': rating,
      'comment': comment,
      'serviceName': serviceName,
      'clientName': clientName,
      'isVisible': isVisible,
      'providerReply': providerReply,
      'createdAt': createdAt,
    }.withoutNulls,
  );

  return firestoreData;
}

class ReviewsRecordDocumentEquality implements Equality<ReviewsRecord> {
  const ReviewsRecordDocumentEquality();

  @override
  bool equals(ReviewsRecord? e1, ReviewsRecord? e2) {
    return e1?.bookingId == e2?.bookingId &&
        e1?.clientId == e2?.clientId &&
        e1?.providerId == e2?.providerId &&
        e1?.rating == e2?.rating &&
        e1?.comment == e2?.comment &&
        e1?.serviceName == e2?.serviceName &&
        e1?.clientName == e2?.clientName &&
        e1?.isVisible == e2?.isVisible &&
        e1?.providerReply == e2?.providerReply &&
        e1?.createdAt == e2?.createdAt;
  }

  @override
  int hash(ReviewsRecord? e) => const ListEquality().hash([
        e?.bookingId,
        e?.clientId,
        e?.providerId,
        e?.rating,
        e?.comment,
        e?.serviceName,
        e?.clientName,
        e?.isVisible,
        e?.providerReply,
        e?.createdAt
      ]);

  @override
  bool isValidKey(Object? o) => o is ReviewsRecord;
}
