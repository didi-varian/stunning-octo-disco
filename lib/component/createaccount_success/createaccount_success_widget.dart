import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'createaccount_success_model.dart';
export 'createaccount_success_model.dart';

class CreateaccountSuccessWidget extends StatefulWidget {
  const CreateaccountSuccessWidget({super.key});

  @override
  State<CreateaccountSuccessWidget> createState() =>
      _CreateaccountSuccessWidgetState();
}

class _CreateaccountSuccessWidgetState
    extends State<CreateaccountSuccessWidget> {
  late CreateaccountSuccessModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CreateaccountSuccessModel());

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
        width: 358.0,
        height: 53.0,
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).levelCFill,
          boxShadow: [
            BoxShadow(
              blurRadius: 4.0,
              color: FlutterFlowTheme.of(context).shadow,
              offset: Offset(
                1.0,
                1.0,
              ),
            )
          ],
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: SvgPicture.asset(
                'assets/images/successIcon.svg',
                fit: BoxFit.cover,
              ),
            ),
            Text(
              FFLocalizations.of(context).getText(
                '59sbkwxe' /* Account created successfully! */,
              ),
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    fontFamily: FlutterFlowTheme.of(context).bodyMediumFamily,
                    color: FlutterFlowTheme.of(context).successText,
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.w500,
                    useGoogleFonts:
                        !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                  ),
            ),
            Flexible(
              child: Align(
                alignment: AlignmentDirectional(1.0, 0.0),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Icon(
                      Icons.clear,
                      color: FlutterFlowTheme.of(context).successText,
                      size: 24.0,
                    ),
                  ].addToEnd(SizedBox(width: 16.0)),
                ),
              ),
            ),
          ].divide(SizedBox(width: 5.0)).addToStart(SizedBox(width: 16.0)),
        ),
      ),
    );
  }
}
