import '/backend/backend.dart';
import '/component/button_next/button_next_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:async';
import '/index.dart';
import 'choose_username_widget.dart' show ChooseUsernameWidget;
import 'package:flutter/material.dart';

class ChooseUsernameModel extends FlutterFlowModel<ChooseUsernameWidget> {
  ///  Local state fields for this page.

  bool? isUsed;

  ///  State fields for stateful widgets in this page.

  // State field(s) for username-field widget.
  FocusNode? usernameFieldFocusNode;
  TextEditingController? usernameFieldTextController;
  String? Function(BuildContext, String?)? usernameFieldTextControllerValidator;
  // Stores action output result for [Action Block - isUsernameSet] action in username-field widget.
  bool? usernameNotEmpty;
  // Stores action output result for [Action Block - getListUserRecord] action in username-field widget.
  List<UsersRecord>? listUserRec;
  // Model for buttonNext component.
  late ButtonNextModel buttonNextModel;
  // Stores action output result for [Firestore Query - Query a collection] action in buttonNext widget.
  List<UsersRecord>? filterUser;

  @override
  void initState(BuildContext context) {
    buttonNextModel = createModel(context, () => ButtonNextModel());
  }

  @override
  void dispose() {
    usernameFieldFocusNode?.dispose();
    usernameFieldTextController?.dispose();

    buttonNextModel.dispose();
  }

  /// Action blocks.
  Future<List<UsersRecord>?> getListUserRecord(BuildContext context) async {
    List<UsersRecord>? queryUserRec;

    queryUserRec = await queryUsersRecordOnce();
    return queryUserRec;
  }

  Future<bool> isUsernameSet(BuildContext context) async {
    if (usernameFieldTextController.text != '') {
      return true;
    }

    return false;
  }
}
