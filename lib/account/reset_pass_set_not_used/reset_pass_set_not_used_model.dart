import '/flutter_flow/flutter_flow_util.dart';
import 'reset_pass_set_not_used_widget.dart' show ResetPassSetNotUsedWidget;
import 'package:flutter/material.dart';

class ResetPassSetNotUsedModel
    extends FlutterFlowModel<ResetPassSetNotUsedWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  late bool passwordVisibility;
  String? Function(BuildContext, String?)? textControllerValidator;

  @override
  void initState(BuildContext context) {
    passwordVisibility = false;
  }

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
