import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class FreetalkLimitRecord extends FirestoreRecord {
  FreetalkLimitRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "uid" field.
  DocumentReference? _uid;
  DocumentReference? get uid => _uid;
  bool hasUid() => _uid != null;

  // "date_time" field.
  DateTime? _dateTime;
  DateTime? get dateTime => _dateTime;
  bool hasDateTime() => _dateTime != null;

  // "limit" field.
  bool? _limit;

  /// sudah mencapai limit atau belum
  bool get limit => _limit ?? false;
  bool hasLimit() => _limit != null;

  // "freetalk_usedtime" field.
  int? _freetalkUsedtime;
  int get freetalkUsedtime => _freetalkUsedtime ?? 0;
  bool hasFreetalkUsedtime() => _freetalkUsedtime != null;

  void _initializeFields() {
    _uid = snapshotData['uid'] as DocumentReference?;
    _dateTime = snapshotData['date_time'] as DateTime?;
    _limit = snapshotData['limit'] as bool?;
    _freetalkUsedtime = castToType<int>(snapshotData['freetalk_usedtime']);
  }

  static CollectionReference get collection => FirebaseFirestore.instanceFor(
          app: Firebase.app(), databaseId: '(default)')
      .collection('freetalk_limit');

  static Stream<FreetalkLimitRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => FreetalkLimitRecord.fromSnapshot(s));

  static Future<FreetalkLimitRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => FreetalkLimitRecord.fromSnapshot(s));

  static FreetalkLimitRecord fromSnapshot(DocumentSnapshot snapshot) =>
      FreetalkLimitRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static FreetalkLimitRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      FreetalkLimitRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'FreetalkLimitRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is FreetalkLimitRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createFreetalkLimitRecordData({
  DocumentReference? uid,
  DateTime? dateTime,
  bool? limit,
  int? freetalkUsedtime,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'uid': uid,
      'date_time': dateTime,
      'limit': limit,
      'freetalk_usedtime': freetalkUsedtime,
    }.withoutNulls,
  );

  return firestoreData;
}

class FreetalkLimitRecordDocumentEquality
    implements Equality<FreetalkLimitRecord> {
  const FreetalkLimitRecordDocumentEquality();

  @override
  bool equals(FreetalkLimitRecord? e1, FreetalkLimitRecord? e2) {
    return e1?.uid == e2?.uid &&
        e1?.dateTime == e2?.dateTime &&
        e1?.limit == e2?.limit &&
        e1?.freetalkUsedtime == e2?.freetalkUsedtime;
  }

  @override
  int hash(FreetalkLimitRecord? e) => const ListEquality()
      .hash([e?.uid, e?.dateTime, e?.limit, e?.freetalkUsedtime]);

  @override
  bool isValidKey(Object? o) => o is FreetalkLimitRecord;
}
