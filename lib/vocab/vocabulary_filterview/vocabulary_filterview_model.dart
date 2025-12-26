import '/component/filter_button/filter_button_widget.dart';
import '/component/logo_aikaiwa/logo_aikaiwa_widget.dart';
import '/component/navbar/navbar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'vocabulary_filterview_widget.dart' show VocabularyFilterviewWidget;
import 'package:flutter/material.dart';

class VocabularyFilterviewModel
    extends FlutterFlowModel<VocabularyFilterviewWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for logoAikaiwa component.
  late LogoAikaiwaModel logoAikaiwaModel;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Model for filterButton component.
  late FilterButtonModel filterButtonModel;
  // Model for navbar component.
  late NavbarModel navbarModel;

  @override
  void initState(BuildContext context) {
    logoAikaiwaModel = createModel(context, () => LogoAikaiwaModel());
    filterButtonModel = createModel(context, () => FilterButtonModel());
    navbarModel = createModel(context, () => NavbarModel());
  }

  @override
  void dispose() {
    logoAikaiwaModel.dispose();
    textFieldFocusNode?.dispose();
    textController?.dispose();

    filterButtonModel.dispose();
    navbarModel.dispose();
  }
}
