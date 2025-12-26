import '/account/button_create/button_create_widget.dart';
import '/component/logo_aikaiwa/logo_aikaiwa_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'create_account_widget.dart' show CreateAccountWidget;
import 'package:flutter/material.dart';

class CreateAccountModel extends FlutterFlowModel<CreateAccountWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for logoAikaiwa component.
  late LogoAikaiwaModel logoAikaiwaModel;
  // Model for buttonCreate component.
  late ButtonCreateModel buttonCreateModel;

  @override
  void initState(BuildContext context) {
    logoAikaiwaModel = createModel(context, () => LogoAikaiwaModel());
    buttonCreateModel = createModel(context, () => ButtonCreateModel());
  }

  @override
  void dispose() {
    logoAikaiwaModel.dispose();
    buttonCreateModel.dispose();
  }
}
