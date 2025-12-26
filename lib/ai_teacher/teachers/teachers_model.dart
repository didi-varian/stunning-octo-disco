import '/ai_teacher/emma_extra/emma_extra_widget.dart';
import '/ai_teacher/michael_extra/michael_extra_widget.dart';
import '/ai_teacher/sarah_extra/sarah_extra_widget.dart';
import '/ai_teacher/statistic_component/statistic_component_widget.dart';
import '/component/mic_button/mic_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'teachers_widget.dart' show TeachersWidget;
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';

class TeachersModel extends FlutterFlowModel<TeachersWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // Model for micButton component.
  late MicButtonModel micButtonModel1;
  // Model for StatisticComponent component.
  late StatisticComponentModel statisticComponentModel1;
  // Model for StatisticComponent component.
  late StatisticComponentModel statisticComponentModel2;
  // Model for StatisticComponent component.
  late StatisticComponentModel statisticComponentModel3;
  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController1;

  // Model for sarahExtra component.
  late SarahExtraModel sarahExtraModel;
  // Model for micButton component.
  late MicButtonModel micButtonModel2;
  // Model for StatisticComponent component.
  late StatisticComponentModel statisticComponentModel4;
  // Model for StatisticComponent component.
  late StatisticComponentModel statisticComponentModel5;
  // Model for StatisticComponent component.
  late StatisticComponentModel statisticComponentModel6;
  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController2;

  // Model for michaelExtra component.
  late MichaelExtraModel michaelExtraModel;
  // Model for micButton component.
  late MicButtonModel micButtonModel3;
  // Model for StatisticComponent component.
  late StatisticComponentModel statisticComponentModel7;
  // Model for StatisticComponent component.
  late StatisticComponentModel statisticComponentModel8;
  // Model for StatisticComponent component.
  late StatisticComponentModel statisticComponentModel9;
  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController3;

  // Model for emmaExtra component.
  late EmmaExtraModel emmaExtraModel;

  @override
  void initState(BuildContext context) {
    micButtonModel1 = createModel(context, () => MicButtonModel());
    statisticComponentModel1 =
        createModel(context, () => StatisticComponentModel());
    statisticComponentModel2 =
        createModel(context, () => StatisticComponentModel());
    statisticComponentModel3 =
        createModel(context, () => StatisticComponentModel());
    sarahExtraModel = createModel(context, () => SarahExtraModel());
    micButtonModel2 = createModel(context, () => MicButtonModel());
    statisticComponentModel4 =
        createModel(context, () => StatisticComponentModel());
    statisticComponentModel5 =
        createModel(context, () => StatisticComponentModel());
    statisticComponentModel6 =
        createModel(context, () => StatisticComponentModel());
    michaelExtraModel = createModel(context, () => MichaelExtraModel());
    micButtonModel3 = createModel(context, () => MicButtonModel());
    statisticComponentModel7 =
        createModel(context, () => StatisticComponentModel());
    statisticComponentModel8 =
        createModel(context, () => StatisticComponentModel());
    statisticComponentModel9 =
        createModel(context, () => StatisticComponentModel());
    emmaExtraModel = createModel(context, () => EmmaExtraModel());
  }

  @override
  void dispose() {
    tabBarController?.dispose();
    micButtonModel1.dispose();
    statisticComponentModel1.dispose();
    statisticComponentModel2.dispose();
    statisticComponentModel3.dispose();
    expandableExpandableController1.dispose();
    sarahExtraModel.dispose();
    micButtonModel2.dispose();
    statisticComponentModel4.dispose();
    statisticComponentModel5.dispose();
    statisticComponentModel6.dispose();
    expandableExpandableController2.dispose();
    michaelExtraModel.dispose();
    micButtonModel3.dispose();
    statisticComponentModel7.dispose();
    statisticComponentModel8.dispose();
    statisticComponentModel9.dispose();
    expandableExpandableController3.dispose();
    emmaExtraModel.dispose();
  }
}
