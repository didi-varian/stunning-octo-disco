import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'testquery_model.dart';
export 'testquery_model.dart';

class TestqueryWidget extends StatefulWidget {
  const TestqueryWidget({super.key});

  static String routeName = 'testquery';
  static String routePath = '/testquery';

  @override
  State<TestqueryWidget> createState() => _TestqueryWidgetState();
}

class _TestqueryWidgetState extends State<TestqueryWidget> {
  late TestqueryModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TestqueryModel());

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
      child: PopScope(
        canPop: false,
        child: Scaffold(
          key: scaffoldKey,
          backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
          body: SafeArea(
            top: true,
            child: StreamBuilder<List<LevelsRecord>>(
              stream: queryLevelsRecord(
                queryBuilder: (levelsRecord) => levelsRecord.orderBy('order'),
              ),
              builder: (context, snapshot) {
                // Customize what your widget looks like when it's loading.
                if (!snapshot.hasData) {
                  return Center(
                    child: SizedBox(
                      width: 50.0,
                      height: 50.0,
                      child: CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(
                          FlutterFlowTheme.of(context).primary,
                        ),
                      ),
                    ),
                  );
                }
                List<LevelsRecord> listViewLevelsRecordList = snapshot.data!;

                return ListView.builder(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  scrollDirection: Axis.vertical,
                  itemCount: listViewLevelsRecordList.length,
                  itemBuilder: (context, listViewIndex) {
                    final listViewLevelsRecord =
                        listViewLevelsRecordList[listViewIndex];
                    return Text(
                      listViewLevelsRecord.levelName,
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily:
                                FlutterFlowTheme.of(context).bodyMediumFamily,
                            letterSpacing: 0.0,
                            useGoogleFonts: !FlutterFlowTheme.of(context)
                                .bodyMediumIsCustom,
                          ),
                    );
                  },
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
