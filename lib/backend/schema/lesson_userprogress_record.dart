import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class LessonUserprogressRecord extends FirestoreRecord {
  LessonUserprogressRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "status" field.
  Progress? _status;
  Progress? get status => _status;
  bool hasStatus() => _status != null;

  // "completed_time" field.
  DateTime? _completedTime;
  DateTime? get completedTime => _completedTime;
  bool hasCompletedTime() => _completedTime != null;

  // "unlock_time" field.
  DateTime? _unlockTime;
  DateTime? get unlockTime => _unlockTime;
  bool hasUnlockTime() => _unlockTime != null;

  // "xp" field.
  int? _xp;
  int get xp => _xp ?? 0;
  bool hasXp() => _xp != null;

  // "aiteacher_id" field.
  DocumentReference? _aiteacherId;
  DocumentReference? get aiteacherId => _aiteacherId;
  bool hasAiteacherId() => _aiteacherId != null;

  // "recording" field.
  String? _recording;
  String get recording => _recording ?? '';
  bool hasRecording() => _recording != null;

  // "performance" field.
  Performance? _performance;
  Performance? get performance => _performance;
  bool hasPerformance() => _performance != null;

  // "progress_bar" field.
  int? _progressBar;
  int get progressBar => _progressBar ?? 0;
  bool hasProgressBar() => _progressBar != null;

  // "lesson_id" field.
  String? _lessonId;
  String get lessonId => _lessonId ?? '';
  bool hasLessonId() => _lessonId != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _status = snapshotData['status'] is Progress
        ? snapshotData['status']
        : deserializeEnum<Progress>(snapshotData['status']);
    _completedTime = snapshotData['completed_time'] as DateTime?;
    _unlockTime = snapshotData['unlock_time'] as DateTime?;
    _xp = castToType<int>(snapshotData['xp']);
    _aiteacherId = snapshotData['aiteacher_id'] as DocumentReference?;
    _recording = snapshotData['recording'] as String?;
    _performance = snapshotData['performance'] is Performance
        ? snapshotData['performance']
        : deserializeEnum<Performance>(snapshotData['performance']);
    _progressBar = castToType<int>(snapshotData['progress_bar']);
    _lessonId = snapshotData['lesson_id'] as String?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('lesson_userprogress')
          : FirebaseFirestore.instanceFor(
                  app: Firebase.app(), databaseId: '(default)')
              .collectionGroup('lesson_userprogress');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('lesson_userprogress').doc(id);

  static Stream<LessonUserprogressRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => LessonUserprogressRecord.fromSnapshot(s));

  static Future<LessonUserprogressRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => LessonUserprogressRecord.fromSnapshot(s));

  static LessonUserprogressRecord fromSnapshot(DocumentSnapshot snapshot) =>
      LessonUserprogressRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static LessonUserprogressRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      LessonUserprogressRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'LessonUserprogressRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is LessonUserprogressRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createLessonUserprogressRecordData({
  Progress? status,
  DateTime? completedTime,
  DateTime? unlockTime,
  int? xp,
  DocumentReference? aiteacherId,
  String? recording,
  Performance? performance,
  int? progressBar,
  String? lessonId,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'status': status,
      'completed_time': completedTime,
      'unlock_time': unlockTime,
      'xp': xp,
      'aiteacher_id': aiteacherId,
      'recording': recording,
      'performance': performance,
      'progress_bar': progressBar,
      'lesson_id': lessonId,
    }.withoutNulls,
  );

  return firestoreData;
}

class LessonUserprogressRecordDocumentEquality
    implements Equality<LessonUserprogressRecord> {
  const LessonUserprogressRecordDocumentEquality();

  @override
  bool equals(LessonUserprogressRecord? e1, LessonUserprogressRecord? e2) {
    return e1?.status == e2?.status &&
        e1?.completedTime == e2?.completedTime &&
        e1?.unlockTime == e2?.unlockTime &&
        e1?.xp == e2?.xp &&
        e1?.aiteacherId == e2?.aiteacherId &&
        e1?.recording == e2?.recording &&
        e1?.performance == e2?.performance &&
        e1?.progressBar == e2?.progressBar &&
        e1?.lessonId == e2?.lessonId;
  }

  @override
  int hash(LessonUserprogressRecord? e) => const ListEquality().hash([
        e?.status,
        e?.completedTime,
        e?.unlockTime,
        e?.xp,
        e?.aiteacherId,
        e?.recording,
        e?.performance,
        e?.progressBar,
        e?.lessonId
      ]);

  @override
  bool isValidKey(Object? o) => o is LessonUserprogressRecord;
}
