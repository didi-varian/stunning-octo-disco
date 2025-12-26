import '/flutter_flow/flutter_flow_util.dart';
import 'delete_acc_popup_widget.dart' show DeleteAccPopupWidget;
import 'package:flutter/material.dart';

class DeleteAccPopupModel extends FlutterFlowModel<DeleteAccPopupWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
