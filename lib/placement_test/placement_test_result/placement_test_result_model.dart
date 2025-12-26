import '/flutter_flow/flutter_flow_util.dart';
import '/placement_test/a1_beginner/a1_beginner_widget.dart';
import 'placement_test_result_widget.dart' show PlacementTestResultWidget;
import 'package:flutter/material.dart';

class PlacementTestResultModel
    extends FlutterFlowModel<PlacementTestResultWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for a1_beginner component.
  late A1BeginnerModel a1BeginnerModel;
  // State field(s) for Checkbox widget.
  bool? checkboxValue;

  @override
  void initState(BuildContext context) {
    a1BeginnerModel = createModel(context, () => A1BeginnerModel());
  }

  @override
  void dispose() {
    a1BeginnerModel.dispose();
  }
}
