import '/flutter_flow/flutter_flow_util.dart';
import '/settings/notification/learning_notif/learning_notif_widget.dart';
import '/settings/notification/progress_notif/progress_notif_widget.dart';
import '/settings/notification/promotion_notif/promotion_notif_widget.dart';
import 'notification_setting_widget.dart' show NotificationSettingWidget;
import 'package:flutter/material.dart';

class NotificationSettingModel
    extends FlutterFlowModel<NotificationSettingWidget> {
  ///  Local state fields for this page.

  bool allNotificationOff = false;

  bool lessonsReminder = true;

  bool chapterOrLessonReleased = true;

  bool dailyStreak = true;

  bool achievementAndBadgeUnlocks = true;

  bool newFeatures = true;

  bool specialOffers = true;

  ///  State fields for stateful widgets in this page.

  // State field(s) for Switch widget.
  bool? switchValue;
  // Model for learningNotif component.
  late LearningNotifModel learningNotifModel;
  // Model for progressNotif component.
  late ProgressNotifModel progressNotifModel;
  // Model for promotionNotif component.
  late PromotionNotifModel promotionNotifModel;

  @override
  void initState(BuildContext context) {
    learningNotifModel = createModel(context, () => LearningNotifModel());
    progressNotifModel = createModel(context, () => ProgressNotifModel());
    promotionNotifModel = createModel(context, () => PromotionNotifModel());
  }

  @override
  void dispose() {
    learningNotifModel.dispose();
    progressNotifModel.dispose();
    promotionNotifModel.dispose();
  }
}
