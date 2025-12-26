import '/component/cl_button/cl_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'roleplay_widget.dart' show RoleplayWidget;
import 'package:flutter/material.dart';

class RoleplayModel extends FlutterFlowModel<RoleplayWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // Model for clButton component.
  late ClButtonModel clButtonModel;

  @override
  void initState(BuildContext context) {
    clButtonModel = createModel(context, () => ClButtonModel());
  }

  @override
  void dispose() {
    tabBarController?.dispose();
    clButtonModel.dispose();
  }
}
