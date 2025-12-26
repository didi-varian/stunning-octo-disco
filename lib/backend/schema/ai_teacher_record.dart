import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class AiTeacherRecord extends FirestoreRecord {
  AiTeacherRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "name" field.
  String? _name;

  /// nama guru AI
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "category" field.
  String? _category;

  /// daily conversation, business, travel
  String get category => _category ?? '';
  bool hasCategory() => _category != null;

  // "total_chapters" field.
  int? _totalChapters;
  int get totalChapters => _totalChapters ?? 0;
  bool hasTotalChapters() => _totalChapters != null;

  // "total_lessons" field.
  int? _totalLessons;
  int get totalLessons => _totalLessons ?? 0;
  bool hasTotalLessons() => _totalLessons != null;

  // "summary" field.
  String? _summary;

  /// penjelasan singkat tentang AI teacher masing2
  String get summary => _summary ?? '';
  bool hasSummary() => _summary != null;

  // "personality" field.
  String? _personality;
  String get personality => _personality ?? '';
  bool hasPersonality() => _personality != null;

  // "teaching_style" field.
  String? _teachingStyle;
  String get teachingStyle => _teachingStyle ?? '';
  bool hasTeachingStyle() => _teachingStyle != null;

  // "best_for" field.
  String? _bestFor;
  String get bestFor => _bestFor ?? '';
  bool hasBestFor() => _bestFor != null;

  // "voice_style" field.
  String? _voiceStyle;
  String get voiceStyle => _voiceStyle ?? '';
  bool hasVoiceStyle() => _voiceStyle != null;

  // "fun_fact" field.
  String? _funFact;
  String get funFact => _funFact ?? '';
  bool hasFunFact() => _funFact != null;

  // "strengths" field.
  List<String>? _strengths;
  List<String> get strengths => _strengths ?? const [];
  bool hasStrengths() => _strengths != null;

  // "voice" field.
  bool? _voice;
  bool get voice => _voice ?? false;
  bool hasVoice() => _voice != null;

  // "beginner_friendly" field.
  int? _beginnerFriendly;
  int get beginnerFriendly => _beginnerFriendly ?? 0;
  bool hasBeginnerFriendly() => _beginnerFriendly != null;

  // "structure_grammar" field.
  int? _structureGrammar;
  int get structureGrammar => _structureGrammar ?? 0;
  bool hasStructureGrammar() => _structureGrammar != null;

  // "conversation_focus" field.
  int? _conversationFocus;
  int get conversationFocus => _conversationFocus ?? 0;
  bool hasConversationFocus() => _conversationFocus != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _name = snapshotData['name'] as String?;
    _category = snapshotData['category'] as String?;
    _totalChapters = castToType<int>(snapshotData['total_chapters']);
    _totalLessons = castToType<int>(snapshotData['total_lessons']);
    _summary = snapshotData['summary'] as String?;
    _personality = snapshotData['personality'] as String?;
    _teachingStyle = snapshotData['teaching_style'] as String?;
    _bestFor = snapshotData['best_for'] as String?;
    _voiceStyle = snapshotData['voice_style'] as String?;
    _funFact = snapshotData['fun_fact'] as String?;
    _strengths = getDataList(snapshotData['strengths']);
    _voice = snapshotData['voice'] as bool?;
    _beginnerFriendly = castToType<int>(snapshotData['beginner_friendly']);
    _structureGrammar = castToType<int>(snapshotData['structure_grammar']);
    _conversationFocus = castToType<int>(snapshotData['conversation_focus']);
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('ai_teacher')
          : FirebaseFirestore.instanceFor(
                  app: Firebase.app(), databaseId: '(default)')
              .collectionGroup('ai_teacher');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('ai_teacher').doc(id);

  static Stream<AiTeacherRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => AiTeacherRecord.fromSnapshot(s));

  static Future<AiTeacherRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => AiTeacherRecord.fromSnapshot(s));

  static AiTeacherRecord fromSnapshot(DocumentSnapshot snapshot) =>
      AiTeacherRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static AiTeacherRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      AiTeacherRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'AiTeacherRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is AiTeacherRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createAiTeacherRecordData({
  String? name,
  String? category,
  int? totalChapters,
  int? totalLessons,
  String? summary,
  String? personality,
  String? teachingStyle,
  String? bestFor,
  String? voiceStyle,
  String? funFact,
  bool? voice,
  int? beginnerFriendly,
  int? structureGrammar,
  int? conversationFocus,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'name': name,
      'category': category,
      'total_chapters': totalChapters,
      'total_lessons': totalLessons,
      'summary': summary,
      'personality': personality,
      'teaching_style': teachingStyle,
      'best_for': bestFor,
      'voice_style': voiceStyle,
      'fun_fact': funFact,
      'voice': voice,
      'beginner_friendly': beginnerFriendly,
      'structure_grammar': structureGrammar,
      'conversation_focus': conversationFocus,
    }.withoutNulls,
  );

  return firestoreData;
}

class AiTeacherRecordDocumentEquality implements Equality<AiTeacherRecord> {
  const AiTeacherRecordDocumentEquality();

  @override
  bool equals(AiTeacherRecord? e1, AiTeacherRecord? e2) {
    const listEquality = ListEquality();
    return e1?.name == e2?.name &&
        e1?.category == e2?.category &&
        e1?.totalChapters == e2?.totalChapters &&
        e1?.totalLessons == e2?.totalLessons &&
        e1?.summary == e2?.summary &&
        e1?.personality == e2?.personality &&
        e1?.teachingStyle == e2?.teachingStyle &&
        e1?.bestFor == e2?.bestFor &&
        e1?.voiceStyle == e2?.voiceStyle &&
        e1?.funFact == e2?.funFact &&
        listEquality.equals(e1?.strengths, e2?.strengths) &&
        e1?.voice == e2?.voice &&
        e1?.beginnerFriendly == e2?.beginnerFriendly &&
        e1?.structureGrammar == e2?.structureGrammar &&
        e1?.conversationFocus == e2?.conversationFocus;
  }

  @override
  int hash(AiTeacherRecord? e) => const ListEquality().hash([
        e?.name,
        e?.category,
        e?.totalChapters,
        e?.totalLessons,
        e?.summary,
        e?.personality,
        e?.teachingStyle,
        e?.bestFor,
        e?.voiceStyle,
        e?.funFact,
        e?.strengths,
        e?.voice,
        e?.beginnerFriendly,
        e?.structureGrammar,
        e?.conversationFocus
      ]);

  @override
  bool isValidKey(Object? o) => o is AiTeacherRecord;
}
