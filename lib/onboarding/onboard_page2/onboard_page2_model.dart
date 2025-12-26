import '/component/button_start/button_start_widget.dart';
import '/component/logo_aikaiwa/logo_aikaiwa_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'onboard_page2_widget.dart' show OnboardPage2Widget;
import 'package:flutter/material.dart';

class OnboardPage2Model extends FlutterFlowModel<OnboardPage2Widget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;
  // Model for logoAikaiwa component.
  late LogoAikaiwaModel logoAikaiwaModel1;
  // Model for buttonStart component.
  late ButtonStartModel buttonStartModel1;
  // Model for logoAikaiwa component.
  late LogoAikaiwaModel logoAikaiwaModel2;
  // Model for buttonStart component.
  late ButtonStartModel buttonStartModel2;
  // Model for logoAikaiwa component.
  late LogoAikaiwaModel logoAikaiwaModel3;
  // Model for buttonStart component.
  late ButtonStartModel buttonStartModel3;

  @override
  void initState(BuildContext context) {
    logoAikaiwaModel1 = createModel(context, () => LogoAikaiwaModel());
    buttonStartModel1 = createModel(context, () => ButtonStartModel());
    logoAikaiwaModel2 = createModel(context, () => LogoAikaiwaModel());
    buttonStartModel2 = createModel(context, () => ButtonStartModel());
    logoAikaiwaModel3 = createModel(context, () => LogoAikaiwaModel());
    buttonStartModel3 = createModel(context, () => ButtonStartModel());
  }

  @override
  void dispose() {
    logoAikaiwaModel1.dispose();
    buttonStartModel1.dispose();
    logoAikaiwaModel2.dispose();
    buttonStartModel2.dispose();
    logoAikaiwaModel3.dispose();
    buttonStartModel3.dispose();
  }
}
