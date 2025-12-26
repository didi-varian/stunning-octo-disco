import '/component/blue_level/blue_level_widget.dart';
import '/component/logo_aikaiwa/logo_aikaiwa_widget.dart';
import '/component/navbar/navbar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'profile_new_widget.dart' show ProfileNewWidget;
import 'package:flutter/material.dart';

class ProfileNewModel extends FlutterFlowModel<ProfileNewWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for logoAikaiwa component.
  late LogoAikaiwaModel logoAikaiwaModel;
  // Model for blueLevel component.
  late BlueLevelModel blueLevelModel;
  // Model for navbar component.
  late NavbarModel navbarModel;

  @override
  void initState(BuildContext context) {
    logoAikaiwaModel = createModel(context, () => LogoAikaiwaModel());
    blueLevelModel = createModel(context, () => BlueLevelModel());
    navbarModel = createModel(context, () => NavbarModel());
  }

  @override
  void dispose() {
    logoAikaiwaModel.dispose();
    blueLevelModel.dispose();
    navbarModel.dispose();
  }
}
