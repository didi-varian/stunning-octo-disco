import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PersonalizationRulesRecord extends FirestoreRecord {
  PersonalizationRulesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "reason" field.
  String? _reason;
  String get reason => _reason ?? '';
  bool hasReason() => _reason != null;

  // "teacher_style" field.
  String? _teacherStyle;
  String get teacherStyle => _teacherStyle ?? '';
  bool hasTeacherStyle() => _teacherStyle != null;

  // "daily_goal" field.
  String? _dailyGoal;
  String get dailyGoal => _dailyGoal ?? '';
  bool hasDailyGoal() => _dailyGoal != null;

  // "recommended_result" field.
  String? _recommendedResult;
  String get recommendedResult => _recommendedResult ?? '';
  bool hasRecommendedResult() => _recommendedResult != null;

  void _initializeFields() {
    _reason = snapshotData['reason'] as String?;
    _teacherStyle = snapshotData['teacher_style'] as String?;
    _dailyGoal = snapshotData['daily_goal'] as String?;
    _recommendedResult = snapshotData['recommended_result'] as String?;
  }

  static CollectionReference get collection => FirebaseFirestore.instanceFor(
          app: Firebase.app(), databaseId: '(default)')
      .collection('personalization_rules');

  static Stream<PersonalizationRulesRecord> getDocument(
          DocumentReference ref) =>
      ref.snapshots().map((s) => PersonalizationRulesRecord.fromSnapshot(s));

  static Future<PersonalizationRulesRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => PersonalizationRulesRecord.fromSnapshot(s));

  static PersonalizationRulesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      PersonalizationRulesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static PersonalizationRulesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      PersonalizationRulesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'PersonalizationRulesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is PersonalizationRulesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createPersonalizationRulesRecordData({
  String? reason,
  String? teacherStyle,
  String? dailyGoal,
  String? recommendedResult,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'reason': reason,
      'teacher_style': teacherStyle,
      'daily_goal': dailyGoal,
      'recommended_result': recommendedResult,
    }.withoutNulls,
  );

  return firestoreData;
}

class PersonalizationRulesRecordDocumentEquality
    implements Equality<PersonalizationRulesRecord> {
  const PersonalizationRulesRecordDocumentEquality();

  @override
  bool equals(PersonalizationRulesRecord? e1, PersonalizationRulesRecord? e2) {
    return e1?.reason == e2?.reason &&
        e1?.teacherStyle == e2?.teacherStyle &&
        e1?.dailyGoal == e2?.dailyGoal &&
        e1?.recommendedResult == e2?.recommendedResult;
  }

  @override
  int hash(PersonalizationRulesRecord? e) => const ListEquality()
      .hash([e?.reason, e?.teacherStyle, e?.dailyGoal, e?.recommendedResult]);

  @override
  bool isValidKey(Object? o) => o is PersonalizationRulesRecord;
}
