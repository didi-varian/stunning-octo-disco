import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class RoleplayLessonRecord extends FirestoreRecord {
  RoleplayLessonRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "uid" field.
  DocumentReference? _uid;
  DocumentReference? get uid => _uid;
  bool hasUid() => _uid != null;

  // "lesson_id" field.
  String? _lessonId;

  /// id unik untuk menandai setiap sesi lesson
  String get lessonId => _lessonId ?? '';
  bool hasLessonId() => _lessonId != null;

  // "status" field.
  Progress? _status;
  Progress? get status => _status;
  bool hasStatus() => _status != null;

  // "start_time" field.
  DateTime? _startTime;
  DateTime? get startTime => _startTime;
  bool hasStartTime() => _startTime != null;

  // "end_time" field.
  DateTime? _endTime;
  DateTime? get endTime => _endTime;
  bool hasEndTime() => _endTime != null;

  // "conversation_result" field.
  Performance? _conversationResult;
  Performance? get conversationResult => _conversationResult;
  bool hasConversationResult() => _conversationResult != null;

  // "pronounciation_result" field.
  String? _pronounciationResult;
  String get pronounciationResult => _pronounciationResult ?? '';
  bool hasPronounciationResult() => _pronounciationResult != null;

  // "intonation_result" field.
  String? _intonationResult;
  String get intonationResult => _intonationResult ?? '';
  bool hasIntonationResult() => _intonationResult != null;

  // "pacing_result" field.
  String? _pacingResult;
  String get pacingResult => _pacingResult ?? '';
  bool hasPacingResult() => _pacingResult != null;

  // "xp" field.
  int? _xp;
  int get xp => _xp ?? 0;
  bool hasXp() => _xp != null;

  // "recording_audio" field.
  String? _recordingAudio;
  String get recordingAudio => _recordingAudio ?? '';
  bool hasRecordingAudio() => _recordingAudio != null;

  // "what_to_improve" field.
  String? _whatToImprove;
  String get whatToImprove => _whatToImprove ?? '';
  bool hasWhatToImprove() => _whatToImprove != null;

  // "vocabularies" field.
  List<String>? _vocabularies;
  List<String> get vocabularies => _vocabularies ?? const [];
  bool hasVocabularies() => _vocabularies != null;

  // "aiteacher_id" field.
  DocumentReference? _aiteacherId;
  DocumentReference? get aiteacherId => _aiteacherId;
  bool hasAiteacherId() => _aiteacherId != null;

  // "chapter_id" field.
  DocumentReference? _chapterId;
  DocumentReference? get chapterId => _chapterId;
  bool hasChapterId() => _chapterId != null;

  // "lesson_uid" field.
  DocumentReference? _lessonUid;
  DocumentReference? get lessonUid => _lessonUid;
  bool hasLessonUid() => _lessonUid != null;

  void _initializeFields() {
    _uid = snapshotData['uid'] as DocumentReference?;
    _lessonId = snapshotData['lesson_id'] as String?;
    _status = snapshotData['status'] is Progress
        ? snapshotData['status']
        : deserializeEnum<Progress>(snapshotData['status']);
    _startTime = snapshotData['start_time'] as DateTime?;
    _endTime = snapshotData['end_time'] as DateTime?;
    _conversationResult = snapshotData['conversation_result'] is Performance
        ? snapshotData['conversation_result']
        : deserializeEnum<Performance>(snapshotData['conversation_result']);
    _pronounciationResult = snapshotData['pronounciation_result'] as String?;
    _intonationResult = snapshotData['intonation_result'] as String?;
    _pacingResult = snapshotData['pacing_result'] as String?;
    _xp = castToType<int>(snapshotData['xp']);
    _recordingAudio = snapshotData['recording_audio'] as String?;
    _whatToImprove = snapshotData['what_to_improve'] as String?;
    _vocabularies = getDataList(snapshotData['vocabularies']);
    _aiteacherId = snapshotData['aiteacher_id'] as DocumentReference?;
    _chapterId = snapshotData['chapter_id'] as DocumentReference?;
    _lessonUid = snapshotData['lesson_uid'] as DocumentReference?;
  }

  static CollectionReference get collection => FirebaseFirestore.instanceFor(
          app: Firebase.app(), databaseId: '(default)')
      .collection('roleplay_lesson');

  static Stream<RoleplayLessonRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => RoleplayLessonRecord.fromSnapshot(s));

  static Future<RoleplayLessonRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => RoleplayLessonRecord.fromSnapshot(s));

  static RoleplayLessonRecord fromSnapshot(DocumentSnapshot snapshot) =>
      RoleplayLessonRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static RoleplayLessonRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      RoleplayLessonRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'RoleplayLessonRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is RoleplayLessonRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createRoleplayLessonRecordData({
  DocumentReference? uid,
  String? lessonId,
  Progress? status,
  DateTime? startTime,
  DateTime? endTime,
  Performance? conversationResult,
  String? pronounciationResult,
  String? intonationResult,
  String? pacingResult,
  int? xp,
  String? recordingAudio,
  String? whatToImprove,
  DocumentReference? aiteacherId,
  DocumentReference? chapterId,
  DocumentReference? lessonUid,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'uid': uid,
      'lesson_id': lessonId,
      'status': status,
      'start_time': startTime,
      'end_time': endTime,
      'conversation_result': conversationResult,
      'pronounciation_result': pronounciationResult,
      'intonation_result': intonationResult,
      'pacing_result': pacingResult,
      'xp': xp,
      'recording_audio': recordingAudio,
      'what_to_improve': whatToImprove,
      'aiteacher_id': aiteacherId,
      'chapter_id': chapterId,
      'lesson_uid': lessonUid,
    }.withoutNulls,
  );

  return firestoreData;
}

class RoleplayLessonRecordDocumentEquality
    implements Equality<RoleplayLessonRecord> {
  const RoleplayLessonRecordDocumentEquality();

  @override
  bool equals(RoleplayLessonRecord? e1, RoleplayLessonRecord? e2) {
    const listEquality = ListEquality();
    return e1?.uid == e2?.uid &&
        e1?.lessonId == e2?.lessonId &&
        e1?.status == e2?.status &&
        e1?.startTime == e2?.startTime &&
        e1?.endTime == e2?.endTime &&
        e1?.conversationResult == e2?.conversationResult &&
        e1?.pronounciationResult == e2?.pronounciationResult &&
        e1?.intonationResult == e2?.intonationResult &&
        e1?.pacingResult == e2?.pacingResult &&
        e1?.xp == e2?.xp &&
        e1?.recordingAudio == e2?.recordingAudio &&
        e1?.whatToImprove == e2?.whatToImprove &&
        listEquality.equals(e1?.vocabularies, e2?.vocabularies) &&
        e1?.aiteacherId == e2?.aiteacherId &&
        e1?.chapterId == e2?.chapterId &&
        e1?.lessonUid == e2?.lessonUid;
  }

  @override
  int hash(RoleplayLessonRecord? e) => const ListEquality().hash([
        e?.uid,
        e?.lessonId,
        e?.status,
        e?.startTime,
        e?.endTime,
        e?.conversationResult,
        e?.pronounciationResult,
        e?.intonationResult,
        e?.pacingResult,
        e?.xp,
        e?.recordingAudio,
        e?.whatToImprove,
        e?.vocabularies,
        e?.aiteacherId,
        e?.chapterId,
        e?.lessonUid
      ]);

  @override
  bool isValidKey(Object? o) => o is RoleplayLessonRecord;
}
