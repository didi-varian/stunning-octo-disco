import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'email_verification_widget.dart' show EmailVerificationWidget;
import 'package:flutter/material.dart';

class EmailVerificationModel extends FlutterFlowModel<EmailVerificationWidget> {
  ///  Local state fields for this page.

  bool expired = false;

  bool sent = true;

  bool resend = false;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}

  /// Action blocks.
  Future counterVerificationEmail(BuildContext context) async {
    FFAppState().timerEmail = 60;
    FFAppState().update(() {});
    while (FFAppState().timerEmail != 0) {
      await Future.delayed(
        Duration(
          milliseconds: 1000,
        ),
      );
      FFAppState().timerEmail = FFAppState().timerEmail + -1;
      FFAppState().update(() {});
    }
    if (FFAppState().timerEmail == 0) {
      sent = false;
      resend = true;
    }
  }
}
