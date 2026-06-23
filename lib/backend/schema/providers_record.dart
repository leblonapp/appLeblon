import 'dart:async';

import '/backend/algolia/serialization_util.dart';
import '/backend/algolia/algolia_manager.dart';
import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ProvidersRecord extends FirestoreRecord {
  ProvidersRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "userId" field.
  String? _userId;
  String get userId => _userId ?? '';
  bool hasUserId() => _userId != null;

  // "displayName" field.
  String? _displayName;
  String get displayName => _displayName ?? '';
  bool hasDisplayName() => _displayName != null;

  // "bio" field.
  String? _bio;
  String get bio => _bio ?? '';
  bool hasBio() => _bio != null;

  // "categoryId" field.
  String? _categoryId;
  String get categoryId => _categoryId ?? '';
  bool hasCategoryId() => _categoryId != null;

  // "secondaryCategories" field.
  List<String>? _secondaryCategories;
  List<String> get secondaryCategories => _secondaryCategories ?? const [];
  bool hasSecondaryCategories() => _secondaryCategories != null;

  // "bookingType" field.
  String? _bookingType;
  String get bookingType => _bookingType ?? '';
  bool hasBookingType() => _bookingType != null;

  // "isOnline" field.
  bool? _isOnline;
  bool get isOnline => _isOnline ?? false;
  bool hasIsOnline() => _isOnline != null;

  // "location" field.
  LatLng? _location;
  LatLng? get location => _location;
  bool hasLocation() => _location != null;

  // "serviceRadius" field.
  int? _serviceRadius;
  int get serviceRadius => _serviceRadius ?? 0;
  bool hasServiceRadius() => _serviceRadius != null;

  // "city" field.
  String? _city;
  String get city => _city ?? '';
  bool hasCity() => _city != null;

  // "rating" field.
  double? _rating;
  double get rating => _rating ?? 0.0;
  bool hasRating() => _rating != null;

  // "ratingCount" field.
  int? _ratingCount;
  int get ratingCount => _ratingCount ?? 0;
  bool hasRatingCount() => _ratingCount != null;

  // "ratingSum" field.
  int? _ratingSum;
  int get ratingSum => _ratingSum ?? 0;
  bool hasRatingSum() => _ratingSum != null;

  // "totalBookings" field.
  int? _totalBookings;
  int get totalBookings => _totalBookings ?? 0;
  bool hasTotalBookings() => _totalBookings != null;

  // "acceptanceRate" field.
  double? _acceptanceRate;
  double get acceptanceRate => _acceptanceRate ?? 0.0;
  bool hasAcceptanceRate() => _acceptanceRate != null;

  // "isVerified" field.
  bool? _isVerified;
  bool get isVerified => _isVerified ?? false;
  bool hasIsVerified() => _isVerified != null;

  // "balance" field.
  int? _balance;
  int get balance => _balance ?? 0;
  bool hasBalance() => _balance != null;

  // "createdAt" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "providerId" field.
  String? _providerId;
  String get providerId => _providerId ?? '';
  bool hasProviderId() => _providerId != null;

  void _initializeFields() {
    _userId = snapshotData['userId'] as String?;
    _displayName = snapshotData['displayName'] as String?;
    _bio = snapshotData['bio'] as String?;
    _categoryId = snapshotData['categoryId'] as String?;
    _secondaryCategories = getDataList(snapshotData['secondaryCategories']);
    _bookingType = snapshotData['bookingType'] as String?;
    _isOnline = snapshotData['isOnline'] as bool?;
    _location = snapshotData['location'] as LatLng?;
    _serviceRadius = castToType<int>(snapshotData['serviceRadius']);
    _city = snapshotData['city'] as String?;
    _rating = castToType<double>(snapshotData['rating']);
    _ratingCount = castToType<int>(snapshotData['ratingCount']);
    _ratingSum = castToType<int>(snapshotData['ratingSum']);
    _totalBookings = castToType<int>(snapshotData['totalBookings']);
    _acceptanceRate = castToType<double>(snapshotData['acceptanceRate']);
    _isVerified = snapshotData['isVerified'] as bool?;
    _balance = castToType<int>(snapshotData['balance']);
    _createdAt = snapshotData['createdAt'] as DateTime?;
    _providerId = snapshotData['providerId'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('providers');

  static Stream<ProvidersRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ProvidersRecord.fromSnapshot(s));

  static Future<ProvidersRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ProvidersRecord.fromSnapshot(s));

  static ProvidersRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ProvidersRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ProvidersRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ProvidersRecord._(reference, mapFromFirestore(data));

  static ProvidersRecord fromAlgolia(AlgoliaObjectSnapshot snapshot) =>
      ProvidersRecord.getDocumentFromData(
        {
          'userId': snapshot.data['userId'],
          'displayName': snapshot.data['displayName'],
          'bio': snapshot.data['bio'],
          'categoryId': snapshot.data['categoryId'],
          'secondaryCategories': safeGet(
            () => snapshot.data['secondaryCategories'].toList(),
          ),
          'bookingType': snapshot.data['bookingType'],
          'isOnline': snapshot.data['isOnline'],
          'location': convertAlgoliaParam(
            snapshot.data,
            ParamType.LatLng,
            false,
          ),
          'serviceRadius': convertAlgoliaParam(
            snapshot.data['serviceRadius'],
            ParamType.int,
            false,
          ),
          'city': snapshot.data['city'],
          'rating': convertAlgoliaParam(
            snapshot.data['rating'],
            ParamType.double,
            false,
          ),
          'ratingCount': convertAlgoliaParam(
            snapshot.data['ratingCount'],
            ParamType.int,
            false,
          ),
          'ratingSum': convertAlgoliaParam(
            snapshot.data['ratingSum'],
            ParamType.int,
            false,
          ),
          'totalBookings': convertAlgoliaParam(
            snapshot.data['totalBookings'],
            ParamType.int,
            false,
          ),
          'acceptanceRate': convertAlgoliaParam(
            snapshot.data['acceptanceRate'],
            ParamType.double,
            false,
          ),
          'isVerified': snapshot.data['isVerified'],
          'balance': convertAlgoliaParam(
            snapshot.data['balance'],
            ParamType.int,
            false,
          ),
          'createdAt': convertAlgoliaParam(
            snapshot.data['createdAt'],
            ParamType.DateTime,
            false,
          ),
          'providerId': snapshot.data['providerId'],
        },
        ProvidersRecord.collection.doc(snapshot.objectID),
      );

  static Future<List<ProvidersRecord>> search({
    String? term,
    FutureOr<LatLng>? location,
    int? maxResults,
    double? searchRadiusMeters,
    bool useCache = false,
  }) =>
      FFAlgoliaManager.instance
          .algoliaQuery(
            index: 'providers',
            term: term,
            maxResults: maxResults,
            location: location,
            searchRadiusMeters: searchRadiusMeters,
            useCache: useCache,
          )
          .then((r) => r.map(fromAlgolia).toList());

  @override
  String toString() =>
      'ProvidersRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ProvidersRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createProvidersRecordData({
  String? userId,
  String? displayName,
  String? bio,
  String? categoryId,
  String? bookingType,
  bool? isOnline,
  LatLng? location,
  int? serviceRadius,
  String? city,
  double? rating,
  int? ratingCount,
  int? ratingSum,
  int? totalBookings,
  double? acceptanceRate,
  bool? isVerified,
  int? balance,
  DateTime? createdAt,
  String? providerId,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'userId': userId,
      'displayName': displayName,
      'bio': bio,
      'categoryId': categoryId,
      'bookingType': bookingType,
      'isOnline': isOnline,
      'location': location,
      'serviceRadius': serviceRadius,
      'city': city,
      'rating': rating,
      'ratingCount': ratingCount,
      'ratingSum': ratingSum,
      'totalBookings': totalBookings,
      'acceptanceRate': acceptanceRate,
      'isVerified': isVerified,
      'balance': balance,
      'createdAt': createdAt,
      'providerId': providerId,
    }.withoutNulls,
  );

  return firestoreData;
}

class ProvidersRecordDocumentEquality implements Equality<ProvidersRecord> {
  const ProvidersRecordDocumentEquality();

  @override
  bool equals(ProvidersRecord? e1, ProvidersRecord? e2) {
    const listEquality = ListEquality();
    return e1?.userId == e2?.userId &&
        e1?.displayName == e2?.displayName &&
        e1?.bio == e2?.bio &&
        e1?.categoryId == e2?.categoryId &&
        listEquality.equals(e1?.secondaryCategories, e2?.secondaryCategories) &&
        e1?.bookingType == e2?.bookingType &&
        e1?.isOnline == e2?.isOnline &&
        e1?.location == e2?.location &&
        e1?.serviceRadius == e2?.serviceRadius &&
        e1?.city == e2?.city &&
        e1?.rating == e2?.rating &&
        e1?.ratingCount == e2?.ratingCount &&
        e1?.ratingSum == e2?.ratingSum &&
        e1?.totalBookings == e2?.totalBookings &&
        e1?.acceptanceRate == e2?.acceptanceRate &&
        e1?.isVerified == e2?.isVerified &&
        e1?.balance == e2?.balance &&
        e1?.createdAt == e2?.createdAt &&
        e1?.providerId == e2?.providerId;
  }

  @override
  int hash(ProvidersRecord? e) => const ListEquality().hash([
        e?.userId,
        e?.displayName,
        e?.bio,
        e?.categoryId,
        e?.secondaryCategories,
        e?.bookingType,
        e?.isOnline,
        e?.location,
        e?.serviceRadius,
        e?.city,
        e?.rating,
        e?.ratingCount,
        e?.ratingSum,
        e?.totalBookings,
        e?.acceptanceRate,
        e?.isVerified,
        e?.balance,
        e?.createdAt,
        e?.providerId
      ]);

  @override
  bool isValidKey(Object? o) => o is ProvidersRecord;
}
