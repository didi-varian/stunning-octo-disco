import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class SupportRecord extends FirestoreRecord {
  SupportRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "support_id" field.
  String? _supportId;
  String get supportId => _supportId ?? '';
  bool hasSupportId() => _supportId != null;

  // "type" field.
  String? _type;

  /// contoh: line, email, google, etc
  String get type => _type ?? '';
  bool hasType() => _type != null;

  // "value" field.
  String? _value;

  /// alamat email, link ke line chat, link ke google chat, etc
  String get value => _value ?? '';
  bool hasValue() => _value != null;

  // "active" field.
  bool? _active;
  bool get active => _active ?? false;
  bool hasActive() => _active != null;

  // "order" field.
  int? _order;

  /// urutan chat yang masuk atau prioritas
  int get order => _order ?? 0;
  bool hasOrder() => _order != null;

  void _initializeFields() {
    _supportId = snapshotData['support_id'] as String?;
    _type = snapshotData['type'] as String?;
    _value = snapshotData['value'] as String?;
    _active = snapshotData['active'] as bool?;
    _order = castToType<int>(snapshotData['order']);
  }

  static CollectionReference get collection => FirebaseFirestore.instanceFor(
          app: Firebase.app(), databaseId: '(default)')
      .collection('support');

  static Stream<SupportRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => SupportRecord.fromSnapshot(s));

  static Future<SupportRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => SupportRecord.fromSnapshot(s));

  static SupportRecord fromSnapshot(DocumentSnapshot snapshot) =>
      SupportRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static SupportRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      SupportRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'SupportRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is SupportRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createSupportRecordData({
  String? supportId,
  String? type,
  String? value,
  bool? active,
  int? order,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'support_id': supportId,
      'type': type,
      'value': value,
      'active': active,
      'order': order,
    }.withoutNulls,
  );

  return firestoreData;
}

class SupportRecordDocumentEquality implements Equality<SupportRecord> {
  const SupportRecordDocumentEquality();

  @override
  bool equals(SupportRecord? e1, SupportRecord? e2) {
    return e1?.supportId == e2?.supportId &&
        e1?.type == e2?.type &&
        e1?.value == e2?.value &&
        e1?.active == e2?.active &&
        e1?.order == e2?.order;
  }

  @override
  int hash(SupportRecord? e) => const ListEquality()
      .hash([e?.supportId, e?.type, e?.value, e?.active, e?.order]);

  @override
  bool isValidKey(Object? o) => o is SupportRecord;
}
