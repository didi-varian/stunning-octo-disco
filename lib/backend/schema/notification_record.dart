import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class NotificationRecord extends FirestoreRecord {
  NotificationRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "title" field.
  String? _title;

  /// judul notifikasi
  String get title => _title ?? '';
  bool hasTitle() => _title != null;

  // "message" field.
  String? _message;

  /// tampilan singkat isi notifikasi
  String get message => _message ?? '';
  bool hasMessage() => _message != null;

  // "category" field.
  NotificationCategory? _category;

  /// filter kategori
  NotificationCategory? get category => _category;
  bool hasCategory() => _category != null;

  // "sorty_by" field.
  NotificationSortby? _sortyBy;

  /// filter urutan tampilan notifikasi yang terbaru atau yang lama duluan
  NotificationSortby? get sortyBy => _sortyBy;
  bool hasSortyBy() => _sortyBy != null;

  // "status" field.
  NotificationsStatus? _status;

  /// menandai sudah dibaca atau belum
  NotificationsStatus? get status => _status;
  bool hasStatus() => _status != null;

  // "deleted" field.
  bool? _deleted;

  /// untuk undo penghapusan notifikasi
  bool get deleted => _deleted ?? false;
  bool hasDeleted() => _deleted != null;

  // "created_at" field.
  DateTime? _createdAt;

  /// waktu yang menunjukkan kapan notifikasi keluar
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _title = snapshotData['title'] as String?;
    _message = snapshotData['message'] as String?;
    _category = snapshotData['category'] is NotificationCategory
        ? snapshotData['category']
        : deserializeEnum<NotificationCategory>(snapshotData['category']);
    _sortyBy = snapshotData['sorty_by'] is NotificationSortby
        ? snapshotData['sorty_by']
        : deserializeEnum<NotificationSortby>(snapshotData['sorty_by']);
    _status = snapshotData['status'] is NotificationsStatus
        ? snapshotData['status']
        : deserializeEnum<NotificationsStatus>(snapshotData['status']);
    _deleted = snapshotData['deleted'] as bool?;
    _createdAt = snapshotData['created_at'] as DateTime?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('notification')
          : FirebaseFirestore.instanceFor(
                  app: Firebase.app(), databaseId: '(default)')
              .collectionGroup('notification');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('notification').doc(id);

  static Stream<NotificationRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => NotificationRecord.fromSnapshot(s));

  static Future<NotificationRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => NotificationRecord.fromSnapshot(s));

  static NotificationRecord fromSnapshot(DocumentSnapshot snapshot) =>
      NotificationRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static NotificationRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      NotificationRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'NotificationRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is NotificationRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createNotificationRecordData({
  String? title,
  String? message,
  NotificationCategory? category,
  NotificationSortby? sortyBy,
  NotificationsStatus? status,
  bool? deleted,
  DateTime? createdAt,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'title': title,
      'message': message,
      'category': category,
      'sorty_by': sortyBy,
      'status': status,
      'deleted': deleted,
      'created_at': createdAt,
    }.withoutNulls,
  );

  return firestoreData;
}

class NotificationRecordDocumentEquality
    implements Equality<NotificationRecord> {
  const NotificationRecordDocumentEquality();

  @override
  bool equals(NotificationRecord? e1, NotificationRecord? e2) {
    return e1?.title == e2?.title &&
        e1?.message == e2?.message &&
        e1?.category == e2?.category &&
        e1?.sortyBy == e2?.sortyBy &&
        e1?.status == e2?.status &&
        e1?.deleted == e2?.deleted &&
        e1?.createdAt == e2?.createdAt;
  }

  @override
  int hash(NotificationRecord? e) => const ListEquality().hash([
        e?.title,
        e?.message,
        e?.category,
        e?.sortyBy,
        e?.status,
        e?.deleted,
        e?.createdAt
      ]);

  @override
  bool isValidKey(Object? o) => o is NotificationRecord;
}
