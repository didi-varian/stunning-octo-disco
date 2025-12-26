import '/component/logo_aikaiwa/logo_aikaiwa_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'onboard_page1_widget.dart' show OnboardPage1Widget;
import 'package:flutter/material.dart';

class OnboardPage1Model extends FlutterFlowModel<OnboardPage1Widget> {
  ///  State fields for stateful widgets in this page.

  // Model for logoAikaiwa component.
  late LogoAikaiwaModel logoAikaiwaModel;

  @override
  void initState(BuildContext context) {
    logoAikaiwaModel = createModel(context, () => LogoAikaiwaModel());
  }

  @override
  void dispose() {
    logoAikaiwaModel.dispose();
  }
}
