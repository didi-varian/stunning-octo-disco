import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class FeedbackRecord extends FirestoreRecord {
  FeedbackRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "feedback_id" field.
  String? _feedbackId;
  String get feedbackId => _feedbackId ?? '';
  bool hasFeedbackId() => _feedbackId != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "rating" field.
  int? _rating;
  int get rating => _rating ?? 0;
  bool hasRating() => _rating != null;

  // "comment" field.
  String? _comment;
  String get comment => _comment ?? '';
  bool hasComment() => _comment != null;

  // "time_sent" field.
  DateTime? _timeSent;
  DateTime? get timeSent => _timeSent;
  bool hasTimeSent() => _timeSent != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _feedbackId = snapshotData['feedback_id'] as String?;
    _uid = snapshotData['uid'] as String?;
    _rating = castToType<int>(snapshotData['rating']);
    _comment = snapshotData['comment'] as String?;
    _timeSent = snapshotData['time_sent'] as DateTime?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('feedback')
          : FirebaseFirestore.instanceFor(
                  app: Firebase.app(), databaseId: '(default)')
              .collectionGroup('feedback');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('feedback').doc(id);

  static Stream<FeedbackRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => FeedbackRecord.fromSnapshot(s));

  static Future<FeedbackRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => FeedbackRecord.fromSnapshot(s));

  static FeedbackRecord fromSnapshot(DocumentSnapshot snapshot) =>
      FeedbackRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static FeedbackRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      FeedbackRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'FeedbackRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is FeedbackRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createFeedbackRecordData({
  String? feedbackId,
  String? uid,
  int? rating,
  String? comment,
  DateTime? timeSent,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'feedback_id': feedbackId,
      'uid': uid,
      'rating': rating,
      'comment': comment,
      'time_sent': timeSent,
    }.withoutNulls,
  );

  return firestoreData;
}

class FeedbackRecordDocumentEquality implements Equality<FeedbackRecord> {
  const FeedbackRecordDocumentEquality();

  @override
  bool equals(FeedbackRecord? e1, FeedbackRecord? e2) {
    return e1?.feedbackId == e2?.feedbackId &&
        e1?.uid == e2?.uid &&
        e1?.rating == e2?.rating &&
        e1?.comment == e2?.comment &&
        e1?.timeSent == e2?.timeSent;
  }

  @override
  int hash(FeedbackRecord? e) => const ListEquality()
      .hash([e?.feedbackId, e?.uid, e?.rating, e?.comment, e?.timeSent]);

  @override
  bool isValidKey(Object? o) => o is FeedbackRecord;
}
