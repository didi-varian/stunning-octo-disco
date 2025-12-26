import 'dart:async';

import '../../flutter_flow/flutter_flow_util.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';


final _handledMessageIds = <String?>{};

class PushNotificationsHandler extends StatefulWidget {
  const PushNotificationsHandler({Key? key, required this.child})
      : super(key: key);

  final Widget child;

  @override
  _PushNotificationsHandlerState createState() =>
      _PushNotificationsHandlerState();
}

class _PushNotificationsHandlerState extends State<PushNotificationsHandler> {
  bool _loading = false;

  Future handleOpenedPushNotification() async {
    if (isWeb) {
      return;
    }

    final notification = await FirebaseMessaging.instance.getInitialMessage();
    if (notification != null) {
      await _handlePushNotification(notification);
    }
    FirebaseMessaging.onMessageOpenedApp.listen(_handlePushNotification);
  }

  Future _handlePushNotification(RemoteMessage message) async {
    if (_handledMessageIds.contains(message.messageId)) {
      return;
    }
    _handledMessageIds.add(message.messageId);

    safeSetState(() => _loading = true);
    try {
      final initialPageName = message.data['initialPageName'] as String;
      final initialParameterData = getInitialParameterData(message.data);
      final parametersBuilder = parametersBuilderMap[initialPageName];
      if (parametersBuilder != null) {
        final parameterData = await parametersBuilder(initialParameterData);
        if (mounted) {
          context.pushNamed(
            initialPageName,
            pathParameters: parameterData.pathParameters,
            extra: parameterData.extra,
          );
        } else {
          appNavigatorKey.currentContext?.pushNamed(
            initialPageName,
            pathParameters: parameterData.pathParameters,
            extra: parameterData.extra,
          );
        }
      }
    } catch (e) {
      print('Error: $e');
    } finally {
      safeSetState(() => _loading = false);
    }
  }

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      handleOpenedPushNotification();
    });
  }

  @override
  Widget build(BuildContext context) => _loading
      ? Container(
          color: Colors.transparent,
          child: Image.asset(
            'assets/images/Splash_Screen.png',
            fit: BoxFit.cover,
          ),
        )
      : widget.child;
}

class ParameterData {
  const ParameterData(
      {this.requiredParams = const {}, this.allParams = const {}});
  final Map<String, String?> requiredParams;
  final Map<String, dynamic> allParams;

  Map<String, String> get pathParameters => Map.fromEntries(
        requiredParams.entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
  Map<String, dynamic> get extra => Map.fromEntries(
        allParams.entries.where((e) => e.value != null),
      );

  static Future<ParameterData> Function(Map<String, dynamic>) none() =>
      (data) async => ParameterData();
}

final parametersBuilderMap =
    <String, Future<ParameterData> Function(Map<String, dynamic>)>{
  'onboardPage1': ParameterData.none(),
  'createWithEmail': ParameterData.none(),
  'verification-not-used': ParameterData.none(),
  'success-not-used': ParameterData.none(),
  'chooseUsername': ParameterData.none(),
  'createProfile': ParameterData.none(),
  'placementTest1': ParameterData.none(),
  'placementTest2': ParameterData.none(),
  'placementTest3': ParameterData.none(),
  'placementTest4': ParameterData.none(),
  'placementTest5': ParameterData.none(),
  'placementTestResult': ParameterData.none(),
  'personalization': ParameterData.none(),
  'home': ParameterData.none(),
  'login': ParameterData.none(),
  'loginEmail': ParameterData.none(),
  'resetPassEmail': ParameterData.none(),
  'resetPassSet-not-used': ParameterData.none(),
  'onboardPage2': ParameterData.none(),
  'notification': ParameterData.none(),
  'teachers': ParameterData.none(),
  'chapterMain': ParameterData.none(),
  'filterNotification': ParameterData.none(),
  'createAccount': ParameterData.none(),
  'profile': ParameterData.none(),
  'aikaiwa': ParameterData.none(),
  'accountInformation': ParameterData.none(),
  'notificationSetting': ParameterData.none(),
  'changePassword': ParameterData.none(),
  'sarah-not-used': ParameterData.none(),
  'michael-not-used': ParameterData.none(),
  'emma-not-used': ParameterData.none(),
  'editProfile': ParameterData.none(),
  'helpCenter': ParameterData.none(),
  'settings': ParameterData.none(),
  'sendFeedback': ParameterData.none(),
  'evaluating': ParameterData.none(),
  'filterCL': ParameterData.none(),
  'placementTest': ParameterData.none(),
  'emailVerification': ParameterData.none(),
  'emailVerified-not-used': ParameterData.none(),
  'emailExpired-not-used': ParameterData.none(),
  'emailResend-not-used': ParameterData.none(),
  'cefrA1': ParameterData.none(),
  'cefrA2': ParameterData.none(),
  'cefrB1': ParameterData.none(),
  'cefrB2': ParameterData.none(),
  'cefrC1': ParameterData.none(),
  'cefrC2': ParameterData.none(),
  'roleplay': ParameterData.none(),
  'startRoleplay': ParameterData.none(),
  'vocabularyList': ParameterData.none(),
  'filterVocabulary': ParameterData.none(),
  'vocabularyFilterview': ParameterData.none(),
  'vocabularyGlossary': ParameterData.none(),
  'vocabularyPractice': ParameterData.none(),
  'answerSection': ParameterData.none(),
  'practiceResult': ParameterData.none(),
  'reviewLesson': ParameterData.none(),
  'reviewResult': ParameterData.none(),
  'leaderboardMain': ParameterData.none(),
  'streakMain': ParameterData.none(),
  'dailyGoal': ParameterData.none(),
  'profileNew': ParameterData.none(),
  'findFriends': ParameterData.none(),
  'viewUser': ParameterData.none(),
  'followers': ParameterData.none(),
  'blockedUser': ParameterData.none(),
  'testquery': ParameterData.none(),
};

Map<String, dynamic> getInitialParameterData(Map<String, dynamic> data) {
  try {
    final parameterDataStr = data['parameterData'];
    if (parameterDataStr == null ||
        parameterDataStr is! String ||
        parameterDataStr.isEmpty) {
      return {};
    }
    return jsonDecode(parameterDataStr) as Map<String, dynamic>;
  } catch (e) {
    print('Error parsing parameter data: $e');
    return {};
  }
}
