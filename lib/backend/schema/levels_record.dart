import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class LevelsRecord extends FirestoreRecord {
  LevelsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "level_id" field.
  String? _levelId;
  String get levelId => _levelId ?? '';
  bool hasLevelId() => _levelId != null;

  // "order" field.
  int? _order;
  int get order => _order ?? 0;
  bool hasOrder() => _order != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  // "level_name" field.
  String? _levelName;
  String get levelName => _levelName ?? '';
  bool hasLevelName() => _levelName != null;

  void _initializeFields() {
    _levelId = snapshotData['level_id'] as String?;
    _order = castToType<int>(snapshotData['order']);
    _description = snapshotData['description'] as String?;
    _levelName = snapshotData['level_name'] as String?;
  }

  static CollectionReference get collection => FirebaseFirestore.instanceFor(
          app: Firebase.app(), databaseId: '(default)')
      .collection('levels');

  static Stream<LevelsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => LevelsRecord.fromSnapshot(s));

  static Future<LevelsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => LevelsRecord.fromSnapshot(s));

  static LevelsRecord fromSnapshot(DocumentSnapshot snapshot) => LevelsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static LevelsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      LevelsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'LevelsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is LevelsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createLevelsRecordData({
  String? levelId,
  int? order,
  String? description,
  String? levelName,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'level_id': levelId,
      'order': order,
      'description': description,
      'level_name': levelName,
    }.withoutNulls,
  );

  return firestoreData;
}

class LevelsRecordDocumentEquality implements Equality<LevelsRecord> {
  const LevelsRecordDocumentEquality();

  @override
  bool equals(LevelsRecord? e1, LevelsRecord? e2) {
    return e1?.levelId == e2?.levelId &&
        e1?.order == e2?.order &&
        e1?.description == e2?.description &&
        e1?.levelName == e2?.levelName;
  }

  @override
  int hash(LevelsRecord? e) => const ListEquality()
      .hash([e?.levelId, e?.order, e?.description, e?.levelName]);

  @override
  bool isValidKey(Object? o) => o is LevelsRecord;
}
