import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'silver_level_model.dart';
export 'silver_level_model.dart';

class SilverLevelWidget extends StatefulWidget {
  const SilverLevelWidget({super.key});

  @override
  State<SilverLevelWidget> createState() => _SilverLevelWidgetState();
}

class _SilverLevelWidgetState extends State<SilverLevelWidget> {
  late SilverLevelModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SilverLevelModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional(0.0, 0.0),
      child: Container(
        width: 24.0,
        height: 24.0,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              FlutterFlowTheme.of(context).silverClass,
              FlutterFlowTheme.of(context).shadow
            ],
            stops: [0.5, 0.5],
            begin: AlignmentDirectional(-1.0, -0.98),
            end: AlignmentDirectional(1.0, 0.98),
          ),
          shape: BoxShape.circle,
          border: Border.all(
            color: FlutterFlowTheme.of(context).shadow,
            width: 2.0,
          ),
        ),
        child: Align(
          alignment: AlignmentDirectional(0.0, 0.0),
          child: Text(
            FFLocalizations.of(context).getText(
              'um6vpkx3' /* 1 */,
            ),
            textAlign: TextAlign.center,
            style: FlutterFlowTheme.of(context).bodyMedium.override(
                  fontFamily: FlutterFlowTheme.of(context).bodyMediumFamily,
                  color: FlutterFlowTheme.of(context).secondaryBackground,
                  fontSize: 10.0,
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.bold,
                  useGoogleFonts:
                      !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                ),
          ),
        ),
      ),
    );
  }
}
