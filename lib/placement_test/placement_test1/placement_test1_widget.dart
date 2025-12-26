import '/backend/custom_cloud_functions/custom_cloud_function_response_manager.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/placement_test/exit_placement_popup/exit_placement_popup_widget.dart';
import '/custom_code/actions/index.dart' as actions;
import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'placement_test1_model.dart';
export 'placement_test1_model.dart';

class PlacementTest1Widget extends StatefulWidget {
  const PlacementTest1Widget({super.key});

  static String routeName = 'placementTest1';
  static String routePath = '/placementTest1';

  @override
  State<PlacementTest1Widget> createState() => _PlacementTest1WidgetState();
}

class _PlacementTest1WidgetState extends State<PlacementTest1Widget> {
  late PlacementTest1Model _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PlacementTest1Model());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    // On page dispose action.
    () async {}();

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
      child: PopScope(
        canPop: false,
        child: Scaffold(
          key: scaffoldKey,
          backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
          appBar: AppBar(
            backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
            automaticallyImplyLeading: false,
            title: Text(
              FFLocalizations.of(context).getText(
                '8srpgbs8' /* Placement Test */,
              ),
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    font: GoogleFonts.dmSans(
                      fontWeight: FontWeight.w600,
                      fontStyle:
                          FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                    ),
                    fontSize: 20.0,
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.w600,
                    fontStyle:
                        FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                  ),
            ),
            actions: [
              Builder(
                builder: (context) => InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () async {
                    await showDialog(
                      context: context,
                      builder: (dialogContext) {
                        return Dialog(
                          elevation: 0,
                          insetPadding: EdgeInsets.zero,
                          backgroundColor: Colors.transparent,
                          alignment: AlignmentDirectional(0.0, 0.0)
                              .resolve(Directionality.of(context)),
                          child: GestureDetector(
                            onTap: () {
                              FocusScope.of(dialogContext).unfocus();
                              FocusManager.instance.primaryFocus?.unfocus();
                            },
                            child: Container(
                              width: MediaQuery.sizeOf(context).width * 0.9,
                              child: ExitPlacementPopupWidget(),
                            ),
                          ),
                        );
                      },
                    );
                  },
                  child: Container(
                    width: 50.0,
                    decoration: BoxDecoration(),
                    child: Icon(
                      Icons.close,
                      color: FlutterFlowTheme.of(context).primaryText,
                      size: 24.0,
                    ),
                  ),
                ),
              ),
            ],
            centerTitle: true,
            elevation: 0.0,
          ),
          body: SafeArea(
            top: true,
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Align(
                  alignment: AlignmentDirectional(0.0, 1.0),
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 32.0),
                    child: FFButtonWidget(
                      onPressed: () async {
                        _model.isRecording = false;
                        safeSetState(() {});
                        try {
                          final result = await FirebaseFunctions.instanceFor(
                                  region: 'asia-northeast1')
                              .httpsCallable('getElevenlabApi')
                              .call({});
                          _model.cloudFunction8qb =
                              GetElevenlabApiCloudFunctionCallResponse(
                            data: result.data,
                            succeeded: true,
                            resultAsString: result.data.toString(),
                            jsonBody: result.data,
                          );
                        } on FirebaseFunctionsException catch (error) {
                          _model.cloudFunction8qb =
                              GetElevenlabApiCloudFunctionCallResponse(
                            errorCode: error.code,
                            succeeded: false,
                          );
                        }

                        try {
                          final result = await FirebaseFunctions.instanceFor(
                                  region: 'asia-northeast1')
                              .httpsCallable('getAgentId')
                              .call({});
                          _model.agentid = GetAgentIdCloudFunctionCallResponse(
                            data: result.data,
                            succeeded: true,
                            resultAsString: result.data.toString(),
                            jsonBody: result.data,
                          );
                        } on FirebaseFunctionsException catch (error) {
                          _model.agentid = GetAgentIdCloudFunctionCallResponse(
                            errorCode: error.code,
                            succeeded: false,
                          );
                        }

                        if (_model.cloudFunction8qb!.succeeded!) {
                          await actions.elevenlabsFunction(
                            _model.cloudFunction8qb?.data,
                            _model.agentid?.data,
                          );
                          _model.isRecording = true;
                          safeSetState(() {});
                        }

                        safeSetState(() {});
                      },
                      text: FFLocalizations.of(context).getText(
                        '429u5zwb' /* Yes I'm ready! */,
                      ),
                      options: FFButtonOptions(
                        width: 358.0,
                        height: 53.0,
                        padding: EdgeInsetsDirectional.fromSTEB(
                            16.0, 0.0, 16.0, 0.0),
                        iconPadding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                        color: FlutterFlowTheme.of(context).primaryBackground,
                        textStyle:
                            FlutterFlowTheme.of(context).titleSmall.override(
                                  font: GoogleFonts.dmSans(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                                  color: Color(0xFF2563EB),
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontStyle,
                                ),
                        elevation: 0.0,
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
