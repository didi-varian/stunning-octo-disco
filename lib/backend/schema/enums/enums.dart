import 'package:collection/collection.dart';

enum Progress {
  Not_Started,
  In_Progress,
  Completed,
}

enum Performance {
  Excellent,
  Good,
  Okay,
}

enum Category {
  Casual,
  Business,
  Travel,
}

enum Difficulty {
  A1_Beginner,
  A2_Elementary,
  B1_Intermediate,
  B2_Upper_Intermediate,
  C1_Advanced,
  C2_Proficient,
}

enum ChapterChoice {
  Chapter1,
  Apply_Recommended,
}

enum NotificationCategory {
  All,
  Learning_Progress,
  Reminders,
  Achievements,
  System_Notices,
}

enum NotificationsStatus {
  All,
  Unread,
  Read,
}

enum NotificationSortby {
  Newest_First,
  Oldest_First,
}

/// yang berbicara di dalam lesson
enum Talker {
  AI,
  User,
}

enum PersonalizationMainReason {
  DailyConversation,
  WorkOrBusiness,
  TravelAbroad,
  JustForFun,
}

enum PersonalizationTeacherStyle {
  FriendlyAndCasual,
  ProfessionalAndFocused,
  FunAndSpontaneous,
}

enum PersonalizationDailyGoal {
  FiveMinsPerDay,
  TenMinsPerDay,
  FifteenMinsPerDay,
  TwentyMinsPerDay,
}

extension FFEnumExtensions<T extends Enum> on T {
  String serialize() => name;
}

extension FFEnumListExtensions<T extends Enum> on Iterable<T> {
  T? deserialize(String? value) =>
      firstWhereOrNull((e) => e.serialize() == value);
}

T? deserializeEnum<T>(String? value) {
  switch (T) {
    case (Progress):
      return Progress.values.deserialize(value) as T?;
    case (Performance):
      return Performance.values.deserialize(value) as T?;
    case (Category):
      return Category.values.deserialize(value) as T?;
    case (Difficulty):
      return Difficulty.values.deserialize(value) as T?;
    case (ChapterChoice):
      return ChapterChoice.values.deserialize(value) as T?;
    case (NotificationCategory):
      return NotificationCategory.values.deserialize(value) as T?;
    case (NotificationsStatus):
      return NotificationsStatus.values.deserialize(value) as T?;
    case (NotificationSortby):
      return NotificationSortby.values.deserialize(value) as T?;
    case (Talker):
      return Talker.values.deserialize(value) as T?;
    case (PersonalizationMainReason):
      return PersonalizationMainReason.values.deserialize(value) as T?;
    case (PersonalizationTeacherStyle):
      return PersonalizationTeacherStyle.values.deserialize(value) as T?;
    case (PersonalizationDailyGoal):
      return PersonalizationDailyGoal.values.deserialize(value) as T?;
    default:
      return null;
  }
}
