import '/flutter_flow/flutter_flow_util.dart';
import 'find_friends_widget.dart' show FindFriendsWidget;
import 'package:flutter/material.dart';

class FindFriendsModel extends FlutterFlowModel<FindFriendsWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for search widget.
  FocusNode? searchFocusNode;
  TextEditingController? searchTextController;
  String? Function(BuildContext, String?)? searchTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    searchFocusNode?.dispose();
    searchTextController?.dispose();
  }
}
