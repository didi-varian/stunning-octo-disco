import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class LevelUserprogressRecord extends FirestoreRecord {
  LevelUserprogressRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "level_id" field.
  String? _levelId;
  String get levelId => _levelId ?? '';
  bool hasLevelId() => _levelId != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "levelid_uid" field.
  String? _levelidUid;

  /// kombinasi user + level
  String get levelidUid => _levelidUid ?? '';
  bool hasLevelidUid() => _levelidUid != null;

  // "status" field.
  Progress? _status;
  Progress? get status => _status;
  bool hasStatus() => _status != null;

  // "completed_time" field.
  DateTime? _completedTime;
  DateTime? get completedTime => _completedTime;
  bool hasCompletedTime() => _completedTime != null;

  // "time_levelup" field.
  DateTime? _timeLevelup;

  /// menunjukkan kapan terakhir mencapai suatu level
  DateTime? get timeLevelup => _timeLevelup;
  bool hasTimeLevelup() => _timeLevelup != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _levelId = snapshotData['level_id'] as String?;
    _uid = snapshotData['uid'] as String?;
    _levelidUid = snapshotData['levelid_uid'] as String?;
    _status = snapshotData['status'] is Progress
        ? snapshotData['status']
        : deserializeEnum<Progress>(snapshotData['status']);
    _completedTime = snapshotData['completed_time'] as DateTime?;
    _timeLevelup = snapshotData['time_levelup'] as DateTime?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('level_userprogress')
          : FirebaseFirestore.instanceFor(
                  app: Firebase.app(), databaseId: '(default)')
              .collectionGroup('level_userprogress');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('level_userprogress').doc(id);

  static Stream<LevelUserprogressRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => LevelUserprogressRecord.fromSnapshot(s));

  static Future<LevelUserprogressRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => LevelUserprogressRecord.fromSnapshot(s));

  static LevelUserprogressRecord fromSnapshot(DocumentSnapshot snapshot) =>
      LevelUserprogressRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static LevelUserprogressRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      LevelUserprogressRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'LevelUserprogressRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is LevelUserprogressRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createLevelUserprogressRecordData({
  String? levelId,
  String? uid,
  String? levelidUid,
  Progress? status,
  DateTime? completedTime,
  DateTime? timeLevelup,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'level_id': levelId,
      'uid': uid,
      'levelid_uid': levelidUid,
      'status': status,
      'completed_time': completedTime,
      'time_levelup': timeLevelup,
    }.withoutNulls,
  );

  return firestoreData;
}

class LevelUserprogressRecordDocumentEquality
    implements Equality<LevelUserprogressRecord> {
  const LevelUserprogressRecordDocumentEquality();

  @override
  bool equals(LevelUserprogressRecord? e1, LevelUserprogressRecord? e2) {
    return e1?.levelId == e2?.levelId &&
        e1?.uid == e2?.uid &&
        e1?.levelidUid == e2?.levelidUid &&
        e1?.status == e2?.status &&
        e1?.completedTime == e2?.completedTime &&
        e1?.timeLevelup == e2?.timeLevelup;
  }

  @override
  int hash(LevelUserprogressRecord? e) => const ListEquality().hash([
        e?.levelId,
        e?.uid,
        e?.levelidUid,
        e?.status,
        e?.completedTime,
        e?.timeLevelup
      ]);

  @override
  bool isValidKey(Object? o) => o is LevelUserprogressRecord;
}
