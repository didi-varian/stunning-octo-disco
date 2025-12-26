import '/component/mic_button/mic_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'michael_not_used_widget.dart' show MichaelNotUsedWidget;
import 'package:flutter/material.dart';

class MichaelNotUsedModel extends FlutterFlowModel<MichaelNotUsedWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // Model for micButton component.
  late MicButtonModel micButtonModel1;
  // Model for micButton component.
  late MicButtonModel micButtonModel2;
  // Model for micButton component.
  late MicButtonModel micButtonModel3;

  @override
  void initState(BuildContext context) {
    micButtonModel1 = createModel(context, () => MicButtonModel());
    micButtonModel2 = createModel(context, () => MicButtonModel());
    micButtonModel3 = createModel(context, () => MicButtonModel());
  }

  @override
  void dispose() {
    tabBarController?.dispose();
    micButtonModel1.dispose();
    micButtonModel2.dispose();
    micButtonModel3.dispose();
  }
}
