import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'email_verified_not_used_model.dart';
export 'email_verified_not_used_model.dart';

class EmailVerifiedNotUsedWidget extends StatefulWidget {
  const EmailVerifiedNotUsedWidget({super.key});

  static String routeName = 'emailVerified-not-used';
  static String routePath = '/emailVerifiedNotUsed';

  @override
  State<EmailVerifiedNotUsedWidget> createState() =>
      _EmailVerifiedNotUsedWidgetState();
}

class _EmailVerifiedNotUsedWidgetState
    extends State<EmailVerifiedNotUsedWidget> {
  late EmailVerifiedNotUsedModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => EmailVerifiedNotUsedModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: Color(0xFFF3F4F8),
        appBar: AppBar(
          backgroundColor: Color(0xFFF3F4F8),
          iconTheme:
              IconThemeData(color: FlutterFlowTheme.of(context).primaryText),
          automaticallyImplyLeading: false,
          leading: Icon(
            Icons.arrow_back_sharp,
            color: FlutterFlowTheme.of(context).primaryText,
            size: 24.0,
          ),
          title: Text(
            FFLocalizations.of(context).getText(
              '7jlwleur' /* Create Account with Email */,
            ),
            style: FlutterFlowTheme.of(context).bodyMedium.override(
                  font: GoogleFonts.dmSans(
                    fontWeight: FontWeight.bold,
                    fontStyle:
                        FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                  ),
                  color: FlutterFlowTheme.of(context).primaryText,
                  fontSize: 20.0,
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.bold,
                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                ),
          ),
          actions: [],
          centerTitle: true,
          elevation: 0.0,
        ),
      ),
    );
  }
}
