import '/component/cl_button/cl_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'start_roleplay_widget.dart' show StartRoleplayWidget;
import 'package:flutter/material.dart';

class StartRoleplayModel extends FlutterFlowModel<StartRoleplayWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for clButton component.
  late ClButtonModel clButtonModel1;
  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // Model for clButton component.
  late ClButtonModel clButtonModel2;

  @override
  void initState(BuildContext context) {
    clButtonModel1 = createModel(context, () => ClButtonModel());
    clButtonModel2 = createModel(context, () => ClButtonModel());
  }

  @override
  void dispose() {
    clButtonModel1.dispose();
    tabBarController?.dispose();
    clButtonModel2.dispose();
  }
}
