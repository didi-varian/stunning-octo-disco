import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class LessonRecord extends FirestoreRecord {
  LessonRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "lesson_title" field.
  String? _lessonTitle;
  String get lessonTitle => _lessonTitle ?? '';
  bool hasLessonTitle() => _lessonTitle != null;

  // "lesson_order" field.
  int? _lessonOrder;
  int get lessonOrder => _lessonOrder ?? 0;
  bool hasLessonOrder() => _lessonOrder != null;

  // "xp" field.
  int? _xp;
  int get xp => _xp ?? 0;
  bool hasXp() => _xp != null;

  // "category" field.
  Category? _category;
  Category? get category => _category;
  bool hasCategory() => _category != null;

  // "duration" field.
  String? _duration;
  String get duration => _duration ?? '';
  bool hasDuration() => _duration != null;

  // "progress_bar" field.
  int? _progressBar;
  int get progressBar => _progressBar ?? 0;
  bool hasProgressBar() => _progressBar != null;

  // "audio" field.
  List<String>? _audio;

  /// isi  scrip AI setiap lesson
  List<String> get audio => _audio ?? const [];
  bool hasAudio() => _audio != null;

  // "subcollection_chapter" field.
  DocumentReference? _subcollectionChapter;
  DocumentReference? get subcollectionChapter => _subcollectionChapter;
  bool hasSubcollectionChapter() => _subcollectionChapter != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _lessonTitle = snapshotData['lesson_title'] as String?;
    _lessonOrder = castToType<int>(snapshotData['lesson_order']);
    _xp = castToType<int>(snapshotData['xp']);
    _category = snapshotData['category'] is Category
        ? snapshotData['category']
        : deserializeEnum<Category>(snapshotData['category']);
    _duration = snapshotData['duration'] as String?;
    _progressBar = castToType<int>(snapshotData['progress_bar']);
    _audio = getDataList(snapshotData['audio']);
    _subcollectionChapter =
        snapshotData['subcollection_chapter'] as DocumentReference?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('lesson')
          : FirebaseFirestore.instanceFor(
                  app: Firebase.app(), databaseId: '(default)')
              .collectionGroup('lesson');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('lesson').doc(id);

  static Stream<LessonRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => LessonRecord.fromSnapshot(s));

  static Future<LessonRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => LessonRecord.fromSnapshot(s));

  static LessonRecord fromSnapshot(DocumentSnapshot snapshot) => LessonRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static LessonRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      LessonRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'LessonRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is LessonRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createLessonRecordData({
  String? lessonTitle,
  int? lessonOrder,
  int? xp,
  Category? category,
  String? duration,
  int? progressBar,
  DocumentReference? subcollectionChapter,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'lesson_title': lessonTitle,
      'lesson_order': lessonOrder,
      'xp': xp,
      'category': category,
      'duration': duration,
      'progress_bar': progressBar,
      'subcollection_chapter': subcollectionChapter,
    }.withoutNulls,
  );

  return firestoreData;
}

class LessonRecordDocumentEquality implements Equality<LessonRecord> {
  const LessonRecordDocumentEquality();

  @override
  bool equals(LessonRecord? e1, LessonRecord? e2) {
    const listEquality = ListEquality();
    return e1?.lessonTitle == e2?.lessonTitle &&
        e1?.lessonOrder == e2?.lessonOrder &&
        e1?.xp == e2?.xp &&
        e1?.category == e2?.category &&
        e1?.duration == e2?.duration &&
        e1?.progressBar == e2?.progressBar &&
        listEquality.equals(e1?.audio, e2?.audio) &&
        e1?.subcollectionChapter == e2?.subcollectionChapter;
  }

  @override
  int hash(LessonRecord? e) => const ListEquality().hash([
        e?.lessonTitle,
        e?.lessonOrder,
        e?.xp,
        e?.category,
        e?.duration,
        e?.progressBar,
        e?.audio,
        e?.subcollectionChapter
      ]);

  @override
  bool isValidKey(Object? o) => o is LessonRecord;
}
