import '/flutter_flow/flutter_flow_util.dart';
import 'review_lesson_widget.dart' show ReviewLessonWidget;
import 'package:flutter/material.dart';

class ReviewLessonModel extends FlutterFlowModel<ReviewLessonWidget> {
  ///  State fields for stateful widgets in this page.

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
