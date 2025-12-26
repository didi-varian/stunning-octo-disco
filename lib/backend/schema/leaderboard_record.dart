import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class LeaderboardRecord extends FirestoreRecord {
  LeaderboardRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "weekly_id" field.
  String? _weeklyId;
  String get weeklyId => _weeklyId ?? '';
  bool hasWeeklyId() => _weeklyId != null;

  // "time" field.
  DateTime? _time;
  DateTime? get time => _time;
  bool hasTime() => _time != null;

  void _initializeFields() {
    _weeklyId = snapshotData['weekly_id'] as String?;
    _time = snapshotData['time'] as DateTime?;
  }

  static CollectionReference get collection => FirebaseFirestore.instanceFor(
          app: Firebase.app(), databaseId: '(default)')
      .collection('leaderboard');

  static Stream<LeaderboardRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => LeaderboardRecord.fromSnapshot(s));

  static Future<LeaderboardRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => LeaderboardRecord.fromSnapshot(s));

  static LeaderboardRecord fromSnapshot(DocumentSnapshot snapshot) =>
      LeaderboardRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static LeaderboardRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      LeaderboardRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'LeaderboardRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is LeaderboardRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createLeaderboardRecordData({
  String? weeklyId,
  DateTime? time,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'weekly_id': weeklyId,
      'time': time,
    }.withoutNulls,
  );

  return firestoreData;
}

class LeaderboardRecordDocumentEquality implements Equality<LeaderboardRecord> {
  const LeaderboardRecordDocumentEquality();

  @override
  bool equals(LeaderboardRecord? e1, LeaderboardRecord? e2) {
    return e1?.weeklyId == e2?.weeklyId && e1?.time == e2?.time;
  }

  @override
  int hash(LeaderboardRecord? e) =>
      const ListEquality().hash([e?.weeklyId, e?.time]);

  @override
  bool isValidKey(Object? o) => o is LeaderboardRecord;
}
