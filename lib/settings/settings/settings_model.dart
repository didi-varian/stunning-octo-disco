import '/flutter_flow/flutter_flow_util.dart';
import '/settings/account_setting/account_setting_widget.dart';
import '/settings/support_setting/support_setting_widget.dart';
import 'settings_widget.dart' show SettingsWidget;
import 'package:flutter/material.dart';

class SettingsModel extends FlutterFlowModel<SettingsWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for accountSetting component.
  late AccountSettingModel accountSettingModel;
  // Model for supportSetting component.
  late SupportSettingModel supportSettingModel;

  @override
  void initState(BuildContext context) {
    accountSettingModel = createModel(context, () => AccountSettingModel());
    supportSettingModel = createModel(context, () => SupportSettingModel());
  }

  @override
  void dispose() {
    accountSettingModel.dispose();
    supportSettingModel.dispose();
  }
}
