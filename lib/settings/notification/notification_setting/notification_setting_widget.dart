import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/settings/notification/learning_notif/learning_notif_widget.dart';
import '/settings/notification/progress_notif/progress_notif_widget.dart';
import '/settings/notification/promotion_notif/promotion_notif_widget.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'notification_setting_model.dart';
export 'notification_setting_model.dart';

class NotificationSettingWidget extends StatefulWidget {
  const NotificationSettingWidget({super.key});

  static String routeName = 'notificationSetting';
  static String routePath = '/notificationSetting';

  @override
  State<NotificationSettingWidget> createState() =>
      _NotificationSettingWidgetState();
}

class _NotificationSettingWidgetState extends State<NotificationSettingWidget> {
  late NotificationSettingModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => NotificationSettingModel());

    _model.switchValue = _model.allNotificationOff;
    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
          iconTheme:
              IconThemeData(color: FlutterFlowTheme.of(context).primaryText),
          automaticallyImplyLeading: true,
          title: Text(
            FFLocalizations.of(context).getText(
              'cs3yee7y' /* Notification Settings */,
            ),
            style: FlutterFlowTheme.of(context).bodyMedium.override(
                  font: GoogleFonts.dmSans(
                    fontWeight: FontWeight.bold,
                    fontStyle:
                        FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                  ),
                  color: Color(0xFF353535),
                  fontSize: 20.0,
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.bold,
                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                ),
          ),
          actions: [],
          centerTitle: true,
          elevation: 0.0,
        ),
        body: SafeArea(
          top: true,
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Align(
                          alignment: AlignmentDirectional(1.0, 0.0),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                16.0, 0.0, 16.0, 0.0),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Align(
                                  alignment: AlignmentDirectional(0.0, 1.0),
                                  child: Text(
                                    FFLocalizations.of(context).getText(
                                      '3iiqsnte' /* Turn off all notifications */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMediumFamily,
                                          color: Color(0xFF555758),
                                          fontSize: 12.0,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w600,
                                          useGoogleFonts:
                                              !FlutterFlowTheme.of(context)
                                                  .bodyMediumIsCustom,
                                        ),
                                  ),
                                ),
                                Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Switch.adaptive(
                                      value: _model.switchValue!,
                                      onChanged: (newValue) async {
                                        safeSetState(() =>
                                            _model.switchValue = newValue);
                                        if (newValue) {
                                          _model.lessonsReminder = false;
                                          _model.chapterOrLessonReleased =
                                              false;
                                          _model.dailyStreak = false;
                                          _model.achievementAndBadgeUnlocks =
                                              false;
                                          _model.newFeatures = false;
                                          _model.specialOffers = false;
                                          safeSetState(() {});
                                        } else {
                                          _model.lessonsReminder = true;
                                          _model.chapterOrLessonReleased = true;
                                          _model.dailyStreak = true;
                                          _model.achievementAndBadgeUnlocks =
                                              true;
                                          _model.newFeatures = true;
                                          _model.specialOffers = true;
                                          safeSetState(() {});
                                        }
                                      },
                                      activeColor: FlutterFlowTheme.of(context)
                                          .secondaryBackground,
                                      activeTrackColor:
                                          FlutterFlowTheme.of(context)
                                              .secondaryText,
                                      inactiveTrackColor:
                                          FlutterFlowTheme.of(context)
                                              .progressBar,
                                      inactiveThumbColor:
                                          FlutterFlowTheme.of(context)
                                              .secondaryBackground,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  wrapWithModel(
                    model: _model.learningNotifModel,
                    updateCallback: () => safeSetState(() {}),
                    child: LearningNotifWidget(
                      lessonsReminder: _model.lessonsReminder,
                      chapterOrLessonReleased: _model.chapterOrLessonReleased,
                      onChange:
                          (lessonsReminder, chapterOrLessonReleased) async {},
                    ),
                  ),
                  wrapWithModel(
                    model: _model.progressNotifModel,
                    updateCallback: () => safeSetState(() {}),
                    child: ProgressNotifWidget(
                      dailyStreakUpdate: _model.dailyStreak,
                      achievementOrBadgeUnlocks:
                          _model.achievementAndBadgeUnlocks,
                      onChange: (dailyStreakUpdate,
                          achievementOrBadgeUnlocks) async {},
                    ),
                  ),
                  wrapWithModel(
                    model: _model.promotionNotifModel,
                    updateCallback: () => safeSetState(() {}),
                    child: PromotionNotifWidget(
                      newFeatureAndUpdates: _model.newFeatures,
                      specialOffers: _model.specialOffers,
                      onChange: (newFeatureAndUpdates, specialOffers) async {},
                    ),
                  ),
                ]
                    .divide(SizedBox(height: 16.0))
                    .addToStart(SizedBox(height: 16.0))
                    .addToEnd(SizedBox(height: 16.0)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
