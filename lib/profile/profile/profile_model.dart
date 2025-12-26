import '/component/logo_aikaiwa/logo_aikaiwa_widget.dart';
import '/component/navbar/navbar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'profile_widget.dart' show ProfileWidget;
import 'package:flutter/material.dart';

class ProfileModel extends FlutterFlowModel<ProfileWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for logoAikaiwa component.
  late LogoAikaiwaModel logoAikaiwaModel;
  // Model for navbar component.
  late NavbarModel navbarModel;

  @override
  void initState(BuildContext context) {
    logoAikaiwaModel = createModel(context, () => LogoAikaiwaModel());
    navbarModel = createModel(context, () => NavbarModel());
  }

  @override
  void dispose() {
    logoAikaiwaModel.dispose();
    navbarModel.dispose();
  }
}
