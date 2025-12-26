import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PlacementtestRulesRecord extends FirestoreRecord {
  PlacementtestRulesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "level" field.
  Difficulty? _level;
  Difficulty? get level => _level;
  bool hasLevel() => _level != null;

  // "result" field.
  int? _result;
  int get result => _result ?? 0;
  bool hasResult() => _result != null;

  // "chapter_unlock" field.
  String? _chapterUnlock;
  String get chapterUnlock => _chapterUnlock ?? '';
  bool hasChapterUnlock() => _chapterUnlock != null;

  void _initializeFields() {
    _level = snapshotData['level'] is Difficulty
        ? snapshotData['level']
        : deserializeEnum<Difficulty>(snapshotData['level']);
    _result = castToType<int>(snapshotData['result']);
    _chapterUnlock = snapshotData['chapter_unlock'] as String?;
  }

  static CollectionReference get collection => FirebaseFirestore.instanceFor(
          app: Firebase.app(), databaseId: '(default)')
      .collection('placementtest_rules');

  static Stream<PlacementtestRulesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => PlacementtestRulesRecord.fromSnapshot(s));

  static Future<PlacementtestRulesRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => PlacementtestRulesRecord.fromSnapshot(s));

  static PlacementtestRulesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      PlacementtestRulesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static PlacementtestRulesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      PlacementtestRulesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'PlacementtestRulesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is PlacementtestRulesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createPlacementtestRulesRecordData({
  Difficulty? level,
  int? result,
  String? chapterUnlock,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'level': level,
      'result': result,
      'chapter_unlock': chapterUnlock,
    }.withoutNulls,
  );

  return firestoreData;
}

class PlacementtestRulesRecordDocumentEquality
    implements Equality<PlacementtestRulesRecord> {
  const PlacementtestRulesRecordDocumentEquality();

  @override
  bool equals(PlacementtestRulesRecord? e1, PlacementtestRulesRecord? e2) {
    return e1?.level == e2?.level &&
        e1?.result == e2?.result &&
        e1?.chapterUnlock == e2?.chapterUnlock;
  }

  @override
  int hash(PlacementtestRulesRecord? e) =>
      const ListEquality().hash([e?.level, e?.result, e?.chapterUnlock]);

  @override
  bool isValidKey(Object? o) => o is PlacementtestRulesRecord;
}
