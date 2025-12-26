import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UsersRecord extends FirestoreRecord {
  UsersRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "display_name" field.
  String? _displayName;
  String get displayName => _displayName ?? '';
  bool hasDisplayName() => _displayName != null;

  // "photo_url" field.
  String? _photoUrl;
  String get photoUrl => _photoUrl ?? '';
  bool hasPhotoUrl() => _photoUrl != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "phone_number" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  bool hasPhoneNumber() => _phoneNumber != null;

  // "username" field.
  String? _username;
  String get username => _username ?? '';
  bool hasUsername() => _username != null;

  // "level_uid" field.
  String? _levelUid;
  String get levelUid => _levelUid ?? '';
  bool hasLevelUid() => _levelUid != null;

  // "xp" field.
  int? _xp;
  int get xp => _xp ?? 0;
  bool hasXp() => _xp != null;

  // "furigana" field.
  String? _furigana;
  String get furigana => _furigana ?? '';
  bool hasFurigana() => _furigana != null;

  // "placement_test" field.
  bool? _placementTest;
  bool get placementTest => _placementTest ?? false;
  bool hasPlacementTest() => _placementTest != null;

  // "level" field.
  Difficulty? _level;
  Difficulty? get level => _level;
  bool hasLevel() => _level != null;

  // "chapter_unlock" field.
  String? _chapterUnlock;
  String get chapterUnlock => _chapterUnlock ?? '';
  bool hasChapterUnlock() => _chapterUnlock != null;

  // "placement_time" field.
  DateTime? _placementTime;
  DateTime? get placementTime => _placementTime;
  bool hasPlacementTime() => _placementTime != null;

  // "placement_score" field.
  int? _placementScore;
  int get placementScore => _placementScore ?? 0;
  bool hasPlacementScore() => _placementScore != null;

  // "recommended_chapter" field.
  String? _recommendedChapter;
  String get recommendedChapter => _recommendedChapter ?? '';
  bool hasRecommendedChapter() => _recommendedChapter != null;

  // "daily_goal" field.
  int? _dailyGoal;
  int get dailyGoal => _dailyGoal ?? 0;
  bool hasDailyGoal() => _dailyGoal != null;

  // "days_streak" field.
  int? _daysStreak;
  int get daysStreak => _daysStreak ?? 0;
  bool hasDaysStreak() => _daysStreak != null;

  // "notifications" field.
  bool? _notifications;
  bool get notifications => _notifications ?? false;
  bool hasNotifications() => _notifications != null;

  // "start_choice" field.
  ChapterChoice? _startChoice;
  ChapterChoice? get startChoice => _startChoice;
  bool hasStartChoice() => _startChoice != null;

  // "personalization_reason" field.
  List<String>? _personalizationReason;
  List<String> get personalizationReason => _personalizationReason ?? const [];
  bool hasPersonalizationReason() => _personalizationReason != null;

  // "personalization_teacher_style" field.
  List<String>? _personalizationTeacherStyle;
  List<String> get personalizationTeacherStyle =>
      _personalizationTeacherStyle ?? const [];
  bool hasPersonalizationTeacherStyle() => _personalizationTeacherStyle != null;

  // "personalization_daily_goal" field.
  List<String>? _personalizationDailyGoal;
  List<String> get personalizationDailyGoal =>
      _personalizationDailyGoal ?? const [];
  bool hasPersonalizationDailyGoal() => _personalizationDailyGoal != null;

  // "update_time" field.
  DateTime? _updateTime;
  DateTime? get updateTime => _updateTime;
  bool hasUpdateTime() => _updateTime != null;

  // "current_chapter_id" field.
  String? _currentChapterId;
  String get currentChapterId => _currentChapterId ?? '';
  bool hasCurrentChapterId() => _currentChapterId != null;

  // "current_lesson_id" field.
  String? _currentLessonId;
  String get currentLessonId => _currentLessonId ?? '';
  bool hasCurrentLessonId() => _currentLessonId != null;

  // "chapter_uid" field.
  DocumentReference? _chapterUid;
  DocumentReference? get chapterUid => _chapterUid;
  bool hasChapterUid() => _chapterUid != null;

  // "google" field.
  String? _google;
  String get google => _google ?? '';
  bool hasGoogle() => _google != null;

  // "line" field.
  String? _line;
  String get line => _line ?? '';
  bool hasLine() => _line != null;

  // "level_user" field.
  DocumentReference? _levelUser;
  DocumentReference? get levelUser => _levelUser;
  bool hasLevelUser() => _levelUser != null;

  // "badges" field.
  int? _badges;
  int get badges => _badges ?? 0;
  bool hasBadges() => _badges != null;

  // "time_spent" field.
  int? _timeSpent;
  int get timeSpent => _timeSpent ?? 0;
  bool hasTimeSpent() => _timeSpent != null;

  // "lessons" field.
  int? _lessons;
  int get lessons => _lessons ?? 0;
  bool hasLessons() => _lessons != null;

  // "updated_time" field.
  DateTime? _updatedTime;
  DateTime? get updatedTime => _updatedTime;
  bool hasUpdatedTime() => _updatedTime != null;

  // "is_google" field.
  bool? _isGoogle;
  bool get isGoogle => _isGoogle ?? false;
  bool hasIsGoogle() => _isGoogle != null;

  // "is_email" field.
  bool? _isEmail;
  bool get isEmail => _isEmail ?? false;
  bool hasIsEmail() => _isEmail != null;

  // "is_apple" field.
  bool? _isApple;
  bool get isApple => _isApple ?? false;
  bool hasIsApple() => _isApple != null;

  void _initializeFields() {
    _email = snapshotData['email'] as String?;
    _displayName = snapshotData['display_name'] as String?;
    _photoUrl = snapshotData['photo_url'] as String?;
    _uid = snapshotData['uid'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
    _phoneNumber = snapshotData['phone_number'] as String?;
    _username = snapshotData['username'] as String?;
    _levelUid = snapshotData['level_uid'] as String?;
    _xp = castToType<int>(snapshotData['xp']);
    _furigana = snapshotData['furigana'] as String?;
    _placementTest = snapshotData['placement_test'] as bool?;
    _level = snapshotData['level'] is Difficulty
        ? snapshotData['level']
        : deserializeEnum<Difficulty>(snapshotData['level']);
    _chapterUnlock = snapshotData['chapter_unlock'] as String?;
    _placementTime = snapshotData['placement_time'] as DateTime?;
    _placementScore = castToType<int>(snapshotData['placement_score']);
    _recommendedChapter = snapshotData['recommended_chapter'] as String?;
    _dailyGoal = castToType<int>(snapshotData['daily_goal']);
    _daysStreak = castToType<int>(snapshotData['days_streak']);
    _notifications = snapshotData['notifications'] as bool?;
    _startChoice = snapshotData['start_choice'] is ChapterChoice
        ? snapshotData['start_choice']
        : deserializeEnum<ChapterChoice>(snapshotData['start_choice']);
    _personalizationReason =
        getDataList(snapshotData['personalization_reason']);
    _personalizationTeacherStyle =
        getDataList(snapshotData['personalization_teacher_style']);
    _personalizationDailyGoal =
        getDataList(snapshotData['personalization_daily_goal']);
    _updateTime = snapshotData['update_time'] as DateTime?;
    _currentChapterId = snapshotData['current_chapter_id'] as String?;
    _currentLessonId = snapshotData['current_lesson_id'] as String?;
    _chapterUid = snapshotData['chapter_uid'] as DocumentReference?;
    _google = snapshotData['google'] as String?;
    _line = snapshotData['line'] as String?;
    _levelUser = snapshotData['level_user'] as DocumentReference?;
    _badges = castToType<int>(snapshotData['badges']);
    _timeSpent = castToType<int>(snapshotData['time_spent']);
    _lessons = castToType<int>(snapshotData['lessons']);
    _updatedTime = snapshotData['updated_time'] as DateTime?;
    _isGoogle = snapshotData['is_google'] as bool?;
    _isEmail = snapshotData['is_email'] as bool?;
    _isApple = snapshotData['is_apple'] as bool?;
  }

  static CollectionReference get collection => FirebaseFirestore.instanceFor(
          app: Firebase.app(), databaseId: '(default)')
      .collection('users');

  static Stream<UsersRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => UsersRecord.fromSnapshot(s));

  static Future<UsersRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => UsersRecord.fromSnapshot(s));

  static UsersRecord fromSnapshot(DocumentSnapshot snapshot) => UsersRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UsersRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UsersRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'UsersRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UsersRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createUsersRecordData({
  String? email,
  String? displayName,
  String? photoUrl,
  String? uid,
  DateTime? createdTime,
  String? phoneNumber,
  String? username,
  String? levelUid,
  int? xp,
  String? furigana,
  bool? placementTest,
  Difficulty? level,
  String? chapterUnlock,
  DateTime? placementTime,
  int? placementScore,
  String? recommendedChapter,
  int? dailyGoal,
  int? daysStreak,
  bool? notifications,
  ChapterChoice? startChoice,
  DateTime? updateTime,
  String? currentChapterId,
  String? currentLessonId,
  DocumentReference? chapterUid,
  String? google,
  String? line,
  DocumentReference? levelUser,
  int? badges,
  int? timeSpent,
  int? lessons,
  DateTime? updatedTime,
  bool? isGoogle,
  bool? isEmail,
  bool? isApple,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'email': email,
      'display_name': displayName,
      'photo_url': photoUrl,
      'uid': uid,
      'created_time': createdTime,
      'phone_number': phoneNumber,
      'username': username,
      'level_uid': levelUid,
      'xp': xp,
      'furigana': furigana,
      'placement_test': placementTest,
      'level': level,
      'chapter_unlock': chapterUnlock,
      'placement_time': placementTime,
      'placement_score': placementScore,
      'recommended_chapter': recommendedChapter,
      'daily_goal': dailyGoal,
      'days_streak': daysStreak,
      'notifications': notifications,
      'start_choice': startChoice,
      'update_time': updateTime,
      'current_chapter_id': currentChapterId,
      'current_lesson_id': currentLessonId,
      'chapter_uid': chapterUid,
      'google': google,
      'line': line,
      'level_user': levelUser,
      'badges': badges,
      'time_spent': timeSpent,
      'lessons': lessons,
      'updated_time': updatedTime,
      'is_google': isGoogle,
      'is_email': isEmail,
      'is_apple': isApple,
    }.withoutNulls,
  );

  return firestoreData;
}

class UsersRecordDocumentEquality implements Equality<UsersRecord> {
  const UsersRecordDocumentEquality();

  @override
  bool equals(UsersRecord? e1, UsersRecord? e2) {
    const listEquality = ListEquality();
    return e1?.email == e2?.email &&
        e1?.displayName == e2?.displayName &&
        e1?.photoUrl == e2?.photoUrl &&
        e1?.uid == e2?.uid &&
        e1?.createdTime == e2?.createdTime &&
        e1?.phoneNumber == e2?.phoneNumber &&
        e1?.username == e2?.username &&
        e1?.levelUid == e2?.levelUid &&
        e1?.xp == e2?.xp &&
        e1?.furigana == e2?.furigana &&
        e1?.placementTest == e2?.placementTest &&
        e1?.level == e2?.level &&
        e1?.chapterUnlock == e2?.chapterUnlock &&
        e1?.placementTime == e2?.placementTime &&
        e1?.placementScore == e2?.placementScore &&
        e1?.recommendedChapter == e2?.recommendedChapter &&
        e1?.dailyGoal == e2?.dailyGoal &&
        e1?.daysStreak == e2?.daysStreak &&
        e1?.notifications == e2?.notifications &&
        e1?.startChoice == e2?.startChoice &&
        listEquality.equals(
            e1?.personalizationReason, e2?.personalizationReason) &&
        listEquality.equals(
            e1?.personalizationTeacherStyle, e2?.personalizationTeacherStyle) &&
        listEquality.equals(
            e1?.personalizationDailyGoal, e2?.personalizationDailyGoal) &&
        e1?.updateTime == e2?.updateTime &&
        e1?.currentChapterId == e2?.currentChapterId &&
        e1?.currentLessonId == e2?.currentLessonId &&
        e1?.chapterUid == e2?.chapterUid &&
        e1?.google == e2?.google &&
        e1?.line == e2?.line &&
        e1?.levelUser == e2?.levelUser &&
        e1?.badges == e2?.badges &&
        e1?.timeSpent == e2?.timeSpent &&
        e1?.lessons == e2?.lessons &&
        e1?.updatedTime == e2?.updatedTime &&
        e1?.isGoogle == e2?.isGoogle &&
        e1?.isEmail == e2?.isEmail &&
        e1?.isApple == e2?.isApple;
  }

  @override
  int hash(UsersRecord? e) => const ListEquality().hash([
        e?.email,
        e?.displayName,
        e?.photoUrl,
        e?.uid,
        e?.createdTime,
        e?.phoneNumber,
        e?.username,
        e?.levelUid,
        e?.xp,
        e?.furigana,
        e?.placementTest,
        e?.level,
        e?.chapterUnlock,
        e?.placementTime,
        e?.placementScore,
        e?.recommendedChapter,
        e?.dailyGoal,
        e?.daysStreak,
        e?.notifications,
        e?.startChoice,
        e?.personalizationReason,
        e?.personalizationTeacherStyle,
        e?.personalizationDailyGoal,
        e?.updateTime,
        e?.currentChapterId,
        e?.currentLessonId,
        e?.chapterUid,
        e?.google,
        e?.line,
        e?.levelUser,
        e?.badges,
        e?.timeSpent,
        e?.lessons,
        e?.updatedTime,
        e?.isGoogle,
        e?.isEmail,
        e?.isApple
      ]);

  @override
  bool isValidKey(Object? o) => o is UsersRecord;
}
