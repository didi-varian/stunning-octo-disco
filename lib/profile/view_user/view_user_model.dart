import '/component/blue_level/blue_level_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'view_user_widget.dart' show ViewUserWidget;
import 'package:flutter/material.dart';

class ViewUserModel extends FlutterFlowModel<ViewUserWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for blueLevel component.
  late BlueLevelModel blueLevelModel;

  @override
  void initState(BuildContext context) {
    blueLevelModel = createModel(context, () => BlueLevelModel());
  }

  @override
  void dispose() {
    blueLevelModel.dispose();
  }
}
