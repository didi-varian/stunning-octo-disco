import '/component/button_next/button_next_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'success_not_used_widget.dart' show SuccessNotUsedWidget;
import 'package:flutter/material.dart';

class SuccessNotUsedModel extends FlutterFlowModel<SuccessNotUsedWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Model for buttonNext component.
  late ButtonNextModel buttonNextModel;

  @override
  void initState(BuildContext context) {
    buttonNextModel = createModel(context, () => ButtonNextModel());
  }

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();

    buttonNextModel.dispose();
  }
}
