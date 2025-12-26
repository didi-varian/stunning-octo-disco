import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class AiteacherUserprogressRecord extends FirestoreRecord {
  AiteacherUserprogressRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "uid" field.
  DocumentReference? _uid;
  DocumentReference? get uid => _uid;
  bool hasUid() => _uid != null;

  // "completed_chapters" field.
  int? _completedChapters;
  int get completedChapters => _completedChapters ?? 0;
  bool hasCompletedChapters() => _completedChapters != null;

  // "completed_lessons" field.
  int? _completedLessons;
  int get completedLessons => _completedLessons ?? 0;
  bool hasCompletedLessons() => _completedLessons != null;

  // "tota_xp" field.
  int? _totaXp;
  int get totaXp => _totaXp ?? 0;
  bool hasTotaXp() => _totaXp != null;

  // "aiteacher" field.
  DocumentReference? _aiteacher;
  DocumentReference? get aiteacher => _aiteacher;
  bool hasAiteacher() => _aiteacher != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _uid = snapshotData['uid'] as DocumentReference?;
    _completedChapters = castToType<int>(snapshotData['completed_chapters']);
    _completedLessons = castToType<int>(snapshotData['completed_lessons']);
    _totaXp = castToType<int>(snapshotData['tota_xp']);
    _aiteacher = snapshotData['aiteacher'] as DocumentReference?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('aiteacher_userprogress')
          : FirebaseFirestore.instanceFor(
                  app: Firebase.app(), databaseId: '(default)')
              .collectionGroup('aiteacher_userprogress');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('aiteacher_userprogress').doc(id);

  static Stream<AiteacherUserprogressRecord> getDocument(
          DocumentReference ref) =>
      ref.snapshots().map((s) => AiteacherUserprogressRecord.fromSnapshot(s));

  static Future<AiteacherUserprogressRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => AiteacherUserprogressRecord.fromSnapshot(s));

  static AiteacherUserprogressRecord fromSnapshot(DocumentSnapshot snapshot) =>
      AiteacherUserprogressRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static AiteacherUserprogressRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      AiteacherUserprogressRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'AiteacherUserprogressRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is AiteacherUserprogressRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createAiteacherUserprogressRecordData({
  DocumentReference? uid,
  int? completedChapters,
  int? completedLessons,
  int? totaXp,
  DocumentReference? aiteacher,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'uid': uid,
      'completed_chapters': completedChapters,
      'completed_lessons': completedLessons,
      'tota_xp': totaXp,
      'aiteacher': aiteacher,
    }.withoutNulls,
  );

  return firestoreData;
}

class AiteacherUserprogressRecordDocumentEquality
    implements Equality<AiteacherUserprogressRecord> {
  const AiteacherUserprogressRecordDocumentEquality();

  @override
  bool equals(
      AiteacherUserprogressRecord? e1, AiteacherUserprogressRecord? e2) {
    return e1?.uid == e2?.uid &&
        e1?.completedChapters == e2?.completedChapters &&
        e1?.completedLessons == e2?.completedLessons &&
        e1?.totaXp == e2?.totaXp &&
        e1?.aiteacher == e2?.aiteacher;
  }

  @override
  int hash(AiteacherUserprogressRecord? e) => const ListEquality().hash([
        e?.uid,
        e?.completedChapters,
        e?.completedLessons,
        e?.totaXp,
        e?.aiteacher
      ]);

  @override
  bool isValidKey(Object? o) => o is AiteacherUserprogressRecord;
}
