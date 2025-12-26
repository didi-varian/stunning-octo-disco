import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ChapterUserprogressRecord extends FirestoreRecord {
  ChapterUserprogressRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "chapter_id" field.
  String? _chapterId;
  String get chapterId => _chapterId ?? '';
  bool hasChapterId() => _chapterId != null;

  // "progress_bar" field.
  int? _progressBar;
  int get progressBar => _progressBar ?? 0;
  bool hasProgressBar() => _progressBar != null;

  // "unlock_time" field.
  DateTime? _unlockTime;
  DateTime? get unlockTime => _unlockTime;
  bool hasUnlockTime() => _unlockTime != null;

  // "complete_time" field.
  DateTime? _completeTime;
  DateTime? get completeTime => _completeTime;
  bool hasCompleteTime() => _completeTime != null;

  // "xp" field.
  int? _xp;
  int get xp => _xp ?? 0;
  bool hasXp() => _xp != null;

  // "status" field.
  Progress? _status;
  Progress? get status => _status;
  bool hasStatus() => _status != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _chapterId = snapshotData['chapter_id'] as String?;
    _progressBar = castToType<int>(snapshotData['progress_bar']);
    _unlockTime = snapshotData['unlock_time'] as DateTime?;
    _completeTime = snapshotData['complete_time'] as DateTime?;
    _xp = castToType<int>(snapshotData['xp']);
    _status = snapshotData['status'] is Progress
        ? snapshotData['status']
        : deserializeEnum<Progress>(snapshotData['status']);
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('chapter_userprogress')
          : FirebaseFirestore.instanceFor(
                  app: Firebase.app(), databaseId: '(default)')
              .collectionGroup('chapter_userprogress');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('chapter_userprogress').doc(id);

  static Stream<ChapterUserprogressRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ChapterUserprogressRecord.fromSnapshot(s));

  static Future<ChapterUserprogressRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => ChapterUserprogressRecord.fromSnapshot(s));

  static ChapterUserprogressRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ChapterUserprogressRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ChapterUserprogressRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ChapterUserprogressRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ChapterUserprogressRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ChapterUserprogressRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createChapterUserprogressRecordData({
  String? chapterId,
  int? progressBar,
  DateTime? unlockTime,
  DateTime? completeTime,
  int? xp,
  Progress? status,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'chapter_id': chapterId,
      'progress_bar': progressBar,
      'unlock_time': unlockTime,
      'complete_time': completeTime,
      'xp': xp,
      'status': status,
    }.withoutNulls,
  );

  return firestoreData;
}

class ChapterUserprogressRecordDocumentEquality
    implements Equality<ChapterUserprogressRecord> {
  const ChapterUserprogressRecordDocumentEquality();

  @override
  bool equals(ChapterUserprogressRecord? e1, ChapterUserprogressRecord? e2) {
    return e1?.chapterId == e2?.chapterId &&
        e1?.progressBar == e2?.progressBar &&
        e1?.unlockTime == e2?.unlockTime &&
        e1?.completeTime == e2?.completeTime &&
        e1?.xp == e2?.xp &&
        e1?.status == e2?.status;
  }

  @override
  int hash(ChapterUserprogressRecord? e) => const ListEquality().hash([
        e?.chapterId,
        e?.progressBar,
        e?.unlockTime,
        e?.completeTime,
        e?.xp,
        e?.status
      ]);

  @override
  bool isValidKey(Object? o) => o is ChapterUserprogressRecord;
}
