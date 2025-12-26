import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/instant_timer.dart';
import 'email_resend_not_used_widget.dart' show EmailResendNotUsedWidget;
import 'package:flutter/material.dart';

class EmailResendNotUsedModel
    extends FlutterFlowModel<EmailResendNotUsedWidget> {
  ///  State fields for stateful widgets in this page.

  InstantTimer? instantTimer;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    instantTimer?.cancel();
  }
}
