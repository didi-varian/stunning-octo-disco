import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'show_button_model.dart';
export 'show_button_model.dart';

class ShowButtonWidget extends StatefulWidget {
  const ShowButtonWidget({super.key});

  @override
  State<ShowButtonWidget> createState() => _ShowButtonWidgetState();
}

class _ShowButtonWidgetState extends State<ShowButtonWidget> {
  late ShowButtonModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ShowButtonModel());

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
      child: FFButtonWidget(
        onPressed: () {
          print('Button pressed ...');
        },
        text: FFLocalizations.of(context).getText(
          '050hzovx' /* Show More */,
        ),
        icon: FaIcon(
          FontAwesomeIcons.chevronUp,
          size: 24.0,
        ),
        options: FFButtonOptions(
          width: double.infinity,
          height: 53.0,
          padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
          iconAlignment: IconAlignment.end,
          iconPadding: EdgeInsetsDirectional.fromSTEB(10.0, 0.0, 0.0, 5.0),
          iconColor: Color(0xFF2563EB),
          color: Colors.white,
          textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                font: GoogleFonts.dmSans(
                  fontWeight:
                      FlutterFlowTheme.of(context).titleSmall.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                ),
                color: Color(0xFF2563EB),
                letterSpacing: 0.0,
                fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
              ),
          elevation: 0.0,
          borderSide: BorderSide(
            color: Colors.white,
          ),
          borderRadius: BorderRadius.circular(12.0),
        ),
      ),
    );
  }
}
