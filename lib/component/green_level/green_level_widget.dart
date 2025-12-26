import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'green_level_model.dart';
export 'green_level_model.dart';

class GreenLevelWidget extends StatefulWidget {
  const GreenLevelWidget({super.key});

  @override
  State<GreenLevelWidget> createState() => _GreenLevelWidgetState();
}

class _GreenLevelWidgetState extends State<GreenLevelWidget> {
  late GreenLevelModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => GreenLevelModel());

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
              FlutterFlowTheme.of(context).greenLevel2,
              FlutterFlowTheme.of(context).greenLevel
            ],
            stops: [0.5, 0.5],
            begin: AlignmentDirectional(-1.0, -0.98),
            end: AlignmentDirectional(1.0, 0.98),
          ),
          shape: BoxShape.circle,
          border: Border.all(
            color: FlutterFlowTheme.of(context).greenLevel,
            width: 2.0,
          ),
        ),
        child: Align(
          alignment: AlignmentDirectional(0.0, 0.0),
          child: Text(
            FFLocalizations.of(context).getText(
              'mh4j44qf' /* 21 */,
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
