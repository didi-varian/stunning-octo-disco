import '/backend/backend.dart';
import '/component/logo_aikaiwa/logo_aikaiwa_widget.dart';
import '/component/navbar/navbar_widget.dart';
import '/component/notification_button/notification_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'home_widget.dart' show HomeWidget;
import 'package:flutter/material.dart';

class HomeModel extends FlutterFlowModel<HomeWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Read Document] action in home widget.
  UsersRecord? userRecord;
  // Model for logoAikaiwa component.
  late LogoAikaiwaModel logoAikaiwaModel;
  // Model for notificationButton component.
  late NotificationButtonModel notificationButtonModel;
  // Model for navbar component.
  late NavbarModel navbarModel;

  @override
  void initState(BuildContext context) {
    logoAikaiwaModel = createModel(context, () => LogoAikaiwaModel());
    notificationButtonModel =
        createModel(context, () => NotificationButtonModel());
    navbarModel = createModel(context, () => NavbarModel());
  }

  @override
  void dispose() {
    logoAikaiwaModel.dispose();
    notificationButtonModel.dispose();
    navbarModel.dispose();
  }
}
