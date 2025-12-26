import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// percakapan antara AI teacher dan user
class SessionRecord extends FirestoreRecord {
  SessionRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "session_id" field.
  String? _sessionId;

  /// id unik setiap sesi dalam roleplay lesson
  String get sessionId => _sessionId ?? '';
  bool hasSessionId() => _sessionId != null;

  // "talker" field.
  Talker? _talker;
  Talker? get talker => _talker;
  bool hasTalker() => _talker != null;

  // "text" field.
  String? _text;

  /// teks percakapan yang keluar di layar
  String get text => _text ?? '';
  bool hasText() => _text != null;

  // "translation" field.
  String? _translation;
  String get translation => _translation ?? '';
  bool hasTranslation() => _translation != null;

  // "audio" field.
  String? _audio;
  String get audio => _audio ?? '';
  bool hasAudio() => _audio != null;

  // "pronounciation_score" field.
  Performance? _pronounciationScore;
  Performance? get pronounciationScore => _pronounciationScore;
  bool hasPronounciationScore() => _pronounciationScore != null;

  // "time" field.
  DateTime? _time;

  /// waktu di mana setiap sesi terkirim
  DateTime? get time => _time;
  bool hasTime() => _time != null;

  // "xp" field.
  int? _xp;
  int get xp => _xp ?? 0;
  bool hasXp() => _xp != null;

  // "text_script" field.
  String? _textScript;

  /// isi text yang akan keluar di setiap lesson
  String get textScript => _textScript ?? '';
  bool hasTextScript() => _textScript != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _sessionId = snapshotData['session_id'] as String?;
    _talker = snapshotData['talker'] is Talker
        ? snapshotData['talker']
        : deserializeEnum<Talker>(snapshotData['talker']);
    _text = snapshotData['text'] as String?;
    _translation = snapshotData['translation'] as String?;
    _audio = snapshotData['audio'] as String?;
    _pronounciationScore = snapshotData['pronounciation_score'] is Performance
        ? snapshotData['pronounciation_score']
        : deserializeEnum<Performance>(snapshotData['pronounciation_score']);
    _time = snapshotData['time'] as DateTime?;
    _xp = castToType<int>(snapshotData['xp']);
    _textScript = snapshotData['text_script'] as String?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('session')
          : FirebaseFirestore.instanceFor(
                  app: Firebase.app(), databaseId: '(default)')
              .collectionGroup('session');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('session').doc(id);

  static Stream<SessionRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => SessionRecord.fromSnapshot(s));

  static Future<SessionRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => SessionRecord.fromSnapshot(s));

  static SessionRecord fromSnapshot(DocumentSnapshot snapshot) =>
      SessionRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static SessionRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      SessionRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'SessionRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is SessionRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createSessionRecordData({
  String? sessionId,
  Talker? talker,
  String? text,
  String? translation,
  String? audio,
  Performance? pronounciationScore,
  DateTime? time,
  int? xp,
  String? textScript,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'session_id': sessionId,
      'talker': talker,
      'text': text,
      'translation': translation,
      'audio': audio,
      'pronounciation_score': pronounciationScore,
      'time': time,
      'xp': xp,
      'text_script': textScript,
    }.withoutNulls,
  );

  return firestoreData;
}

class SessionRecordDocumentEquality implements Equality<SessionRecord> {
  const SessionRecordDocumentEquality();

  @override
  bool equals(SessionRecord? e1, SessionRecord? e2) {
    return e1?.sessionId == e2?.sessionId &&
        e1?.talker == e2?.talker &&
        e1?.text == e2?.text &&
        e1?.translation == e2?.translation &&
        e1?.audio == e2?.audio &&
        e1?.pronounciationScore == e2?.pronounciationScore &&
        e1?.time == e2?.time &&
        e1?.xp == e2?.xp &&
        e1?.textScript == e2?.textScript;
  }

  @override
  int hash(SessionRecord? e) => const ListEquality().hash([
        e?.sessionId,
        e?.talker,
        e?.text,
        e?.translation,
        e?.audio,
        e?.pronounciationScore,
        e?.time,
        e?.xp,
        e?.textScript
      ]);

  @override
  bool isValidKey(Object? o) => o is SessionRecord;
}
