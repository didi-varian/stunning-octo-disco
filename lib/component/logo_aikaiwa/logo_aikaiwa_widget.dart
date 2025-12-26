import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'logo_aikaiwa_model.dart';
export 'logo_aikaiwa_model.dart';

class LogoAikaiwaWidget extends StatefulWidget {
  const LogoAikaiwaWidget({super.key});

  @override
  State<LogoAikaiwaWidget> createState() => _LogoAikaiwaWidgetState();
}

class _LogoAikaiwaWidgetState extends State<LogoAikaiwaWidget> {
  late LogoAikaiwaModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => LogoAikaiwaModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8.0),
      child: SvgPicture.asset(
        'assets/images/Aikaiwa_Logo.svg',
        fit: BoxFit.fill,
      ),
    );
  }
}
