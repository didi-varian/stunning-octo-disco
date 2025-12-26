import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ChapterRecord extends FirestoreRecord {
  ChapterRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "chapter_title" field.
  String? _chapterTitle;
  String get chapterTitle => _chapterTitle ?? '';
  bool hasChapterTitle() => _chapterTitle != null;

  // "chapter_icon" field.
  String? _chapterIcon;
  String get chapterIcon => _chapterIcon ?? '';
  bool hasChapterIcon() => _chapterIcon != null;

  // "total_lesson" field.
  int? _totalLesson;
  int get totalLesson => _totalLesson ?? 0;
  bool hasTotalLesson() => _totalLesson != null;

  // "chapter_time" field.
  String? _chapterTime;
  String get chapterTime => _chapterTime ?? '';
  bool hasChapterTime() => _chapterTime != null;

  // "xp" field.
  int? _xp;
  int get xp => _xp ?? 0;
  bool hasXp() => _xp != null;

  // "progress" field.
  Progress? _progress;
  Progress? get progress => _progress;
  bool hasProgress() => _progress != null;

  // "order" field.
  int? _order;
  int get order => _order ?? 0;
  bool hasOrder() => _order != null;

  // "difficulty" field.
  Difficulty? _difficulty;
  Difficulty? get difficulty => _difficulty;
  bool hasDifficulty() => _difficulty != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _chapterTitle = snapshotData['chapter_title'] as String?;
    _chapterIcon = snapshotData['chapter_icon'] as String?;
    _totalLesson = castToType<int>(snapshotData['total_lesson']);
    _chapterTime = snapshotData['chapter_time'] as String?;
    _xp = castToType<int>(snapshotData['xp']);
    _progress = snapshotData['progress'] is Progress
        ? snapshotData['progress']
        : deserializeEnum<Progress>(snapshotData['progress']);
    _order = castToType<int>(snapshotData['order']);
    _difficulty = snapshotData['difficulty'] is Difficulty
        ? snapshotData['difficulty']
        : deserializeEnum<Difficulty>(snapshotData['difficulty']);
    _description = snapshotData['description'] as String?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('chapter')
          : FirebaseFirestore.instanceFor(
                  app: Firebase.app(), databaseId: '(default)')
              .collectionGroup('chapter');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('chapter').doc(id);

  static Stream<ChapterRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ChapterRecord.fromSnapshot(s));

  static Future<ChapterRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ChapterRecord.fromSnapshot(s));

  static ChapterRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ChapterRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ChapterRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ChapterRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ChapterRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ChapterRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createChapterRecordData({
  String? chapterTitle,
  String? chapterIcon,
  int? totalLesson,
  String? chapterTime,
  int? xp,
  Progress? progress,
  int? order,
  Difficulty? difficulty,
  String? description,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'chapter_title': chapterTitle,
      'chapter_icon': chapterIcon,
      'total_lesson': totalLesson,
      'chapter_time': chapterTime,
      'xp': xp,
      'progress': progress,
      'order': order,
      'difficulty': difficulty,
      'description': description,
    }.withoutNulls,
  );

  return firestoreData;
}

class ChapterRecordDocumentEquality implements Equality<ChapterRecord> {
  const ChapterRecordDocumentEquality();

  @override
  bool equals(ChapterRecord? e1, ChapterRecord? e2) {
    return e1?.chapterTitle == e2?.chapterTitle &&
        e1?.chapterIcon == e2?.chapterIcon &&
        e1?.totalLesson == e2?.totalLesson &&
        e1?.chapterTime == e2?.chapterTime &&
        e1?.xp == e2?.xp &&
        e1?.progress == e2?.progress &&
        e1?.order == e2?.order &&
        e1?.difficulty == e2?.difficulty &&
        e1?.description == e2?.description;
  }

  @override
  int hash(ChapterRecord? e) => const ListEquality().hash([
        e?.chapterTitle,
        e?.chapterIcon,
        e?.totalLesson,
        e?.chapterTime,
        e?.xp,
        e?.progress,
        e?.order,
        e?.difficulty,
        e?.description
      ]);

  @override
  bool isValidKey(Object? o) => o is ChapterRecord;
}
