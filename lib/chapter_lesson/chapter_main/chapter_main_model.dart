import '/component/cl_button/cl_button_widget.dart';
import '/component/filter_button/filter_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'chapter_main_widget.dart' show ChapterMainWidget;
import 'package:flutter/material.dart';

class ChapterMainModel extends FlutterFlowModel<ChapterMainWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Model for filterButton component.
  late FilterButtonModel filterButtonModel;
  // Model for clButton component.
  late ClButtonModel clButtonModel;

  @override
  void initState(BuildContext context) {
    filterButtonModel = createModel(context, () => FilterButtonModel());
    clButtonModel = createModel(context, () => ClButtonModel());
  }

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();

    filterButtonModel.dispose();
    clButtonModel.dispose();
  }
}
