import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'login_email_widget.dart' show LoginEmailWidget;
import 'package:flutter/material.dart';

class LoginEmailModel extends FlutterFlowModel<LoginEmailWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for emaillogin widget.
  FocusNode? emailloginFocusNode;
  TextEditingController? emailloginTextController;
  String? Function(BuildContext, String?)? emailloginTextControllerValidator;
  String? _emailloginTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'v0cgk3qz' /* Enter your email address is re... */,
      );
    }

    if (!RegExp(kTextValidatorEmailRegex).hasMatch(val)) {
      return 'Has to be a valid email address.';
    }
    return null;
  }

  // State field(s) for passlogin widget.
  FocusNode? passloginFocusNode;
  TextEditingController? passloginTextController;
  late bool passloginVisibility;
  String? Function(BuildContext, String?)? passloginTextControllerValidator;
  String? _passloginTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'diqjlbz7' /* Enter your password is require... */,
      );
    }

    if (val.length < 8) {
      return 'Requires at least 8 characters.';
    }

    return null;
  }

  @override
  void initState(BuildContext context) {
    emailloginTextControllerValidator = _emailloginTextControllerValidator;
    passloginVisibility = false;
    passloginTextControllerValidator = _passloginTextControllerValidator;
  }

  @override
  void dispose() {
    emailloginFocusNode?.dispose();
    emailloginTextController?.dispose();

    passloginFocusNode?.dispose();
    passloginTextController?.dispose();
  }
}
