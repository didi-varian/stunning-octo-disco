import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class HelpCenterRecord extends FirestoreRecord {
  HelpCenterRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "category_id" field.
  String? _categoryId;
  String get categoryId => _categoryId ?? '';
  bool hasCategoryId() => _categoryId != null;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "order" field.
  int? _order;
  int get order => _order ?? 0;
  bool hasOrder() => _order != null;

  void _initializeFields() {
    _categoryId = snapshotData['category_id'] as String?;
    _name = snapshotData['name'] as String?;
    _order = castToType<int>(snapshotData['order']);
  }

  static CollectionReference get collection => FirebaseFirestore.instanceFor(
          app: Firebase.app(), databaseId: '(default)')
      .collection('help_center');

  static Stream<HelpCenterRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => HelpCenterRecord.fromSnapshot(s));

  static Future<HelpCenterRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => HelpCenterRecord.fromSnapshot(s));

  static HelpCenterRecord fromSnapshot(DocumentSnapshot snapshot) =>
      HelpCenterRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static HelpCenterRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      HelpCenterRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'HelpCenterRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is HelpCenterRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createHelpCenterRecordData({
  String? categoryId,
  String? name,
  int? order,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'category_id': categoryId,
      'name': name,
      'order': order,
    }.withoutNulls,
  );

  return firestoreData;
}

class HelpCenterRecordDocumentEquality implements Equality<HelpCenterRecord> {
  const HelpCenterRecordDocumentEquality();

  @override
  bool equals(HelpCenterRecord? e1, HelpCenterRecord? e2) {
    return e1?.categoryId == e2?.categoryId &&
        e1?.name == e2?.name &&
        e1?.order == e2?.order;
  }

  @override
  int hash(HelpCenterRecord? e) =>
      const ListEquality().hash([e?.categoryId, e?.name, e?.order]);

  @override
  bool isValidKey(Object? o) => o is HelpCenterRecord;
}
