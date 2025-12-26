import '/account/button_login/button_login_widget.dart';
import '/component/logo_aikaiwa/logo_aikaiwa_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'login_widget.dart' show LoginWidget;
import 'package:flutter/material.dart';

class LoginModel extends FlutterFlowModel<LoginWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for logoAikaiwa component.
  late LogoAikaiwaModel logoAikaiwaModel;
  // Model for buttonLogin component.
  late ButtonLoginModel buttonLoginModel;

  @override
  void initState(BuildContext context) {
    logoAikaiwaModel = createModel(context, () => LogoAikaiwaModel());
    buttonLoginModel = createModel(context, () => ButtonLoginModel());
  }

  @override
  void dispose() {
    logoAikaiwaModel.dispose();
    buttonLoginModel.dispose();
  }
}
