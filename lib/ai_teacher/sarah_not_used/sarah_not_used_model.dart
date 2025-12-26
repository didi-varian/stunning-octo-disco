import '/ai_teacher/sarah_extra/sarah_extra_widget.dart';
import '/component/mic_button/mic_button_widget.dart';
import '/component/show_button/show_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'sarah_not_used_widget.dart' show SarahNotUsedWidget;
import 'package:flutter/material.dart';

class SarahNotUsedModel extends FlutterFlowModel<SarahNotUsedWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // Model for micButton component.
  late MicButtonModel micButtonModel1;
  // Model for showButton component.
  late ShowButtonModel showButtonModel;
  // Model for sarahExtra component.
  late SarahExtraModel sarahExtraModel;
  // Model for micButton component.
  late MicButtonModel micButtonModel2;
  // Model for micButton component.
  late MicButtonModel micButtonModel3;

  @override
  void initState(BuildContext context) {
    micButtonModel1 = createModel(context, () => MicButtonModel());
    showButtonModel = createModel(context, () => ShowButtonModel());
    sarahExtraModel = createModel(context, () => SarahExtraModel());
    micButtonModel2 = createModel(context, () => MicButtonModel());
    micButtonModel3 = createModel(context, () => MicButtonModel());
  }

  @override
  void dispose() {
    tabBarController?.dispose();
    micButtonModel1.dispose();
    showButtonModel.dispose();
    sarahExtraModel.dispose();
    micButtonModel2.dispose();
    micButtonModel3.dispose();
  }
}
