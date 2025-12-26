import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class BadgeRecord extends FirestoreRecord {
  BadgeRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "badge_id" field.
  String? _badgeId;
  String get badgeId => _badgeId ?? '';
  bool hasBadgeId() => _badgeId != null;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  // "icon" field.
  String? _icon;
  String get icon => _icon ?? '';
  bool hasIcon() => _icon != null;

  // "earned_at" field.
  DateTime? _earnedAt;
  DateTime? get earnedAt => _earnedAt;
  bool hasEarnedAt() => _earnedAt != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _badgeId = snapshotData['badge_id'] as String?;
    _name = snapshotData['name'] as String?;
    _description = snapshotData['description'] as String?;
    _icon = snapshotData['icon'] as String?;
    _earnedAt = snapshotData['earned_at'] as DateTime?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('badge')
          : FirebaseFirestore.instanceFor(
                  app: Firebase.app(), databaseId: '(default)')
              .collectionGroup('badge');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('badge').doc(id);

  static Stream<BadgeRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => BadgeRecord.fromSnapshot(s));

  static Future<BadgeRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => BadgeRecord.fromSnapshot(s));

  static BadgeRecord fromSnapshot(DocumentSnapshot snapshot) => BadgeRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static BadgeRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      BadgeRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'BadgeRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is BadgeRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createBadgeRecordData({
  String? badgeId,
  String? name,
  String? description,
  String? icon,
  DateTime? earnedAt,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'badge_id': badgeId,
      'name': name,
      'description': description,
      'icon': icon,
      'earned_at': earnedAt,
    }.withoutNulls,
  );

  return firestoreData;
}

class BadgeRecordDocumentEquality implements Equality<BadgeRecord> {
  const BadgeRecordDocumentEquality();

  @override
  bool equals(BadgeRecord? e1, BadgeRecord? e2) {
    return e1?.badgeId == e2?.badgeId &&
        e1?.name == e2?.name &&
        e1?.description == e2?.description &&
        e1?.icon == e2?.icon &&
        e1?.earnedAt == e2?.earnedAt;
  }

  @override
  int hash(BadgeRecord? e) => const ListEquality()
      .hash([e?.badgeId, e?.name, e?.description, e?.icon, e?.earnedAt]);

  @override
  bool isValidKey(Object? o) => o is BadgeRecord;
}
