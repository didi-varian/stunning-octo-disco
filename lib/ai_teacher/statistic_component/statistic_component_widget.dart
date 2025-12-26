import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'statistic_component_model.dart';
export 'statistic_component_model.dart';

class StatisticComponentWidget extends StatefulWidget {
  const StatisticComponentWidget({
    super.key,
    int? value,
  }) : this.value = value ?? 0;

  final int value;

  @override
  State<StatisticComponentWidget> createState() =>
      _StatisticComponentWidgetState();
}

class _StatisticComponentWidgetState extends State<StatisticComponentWidget> {
  late StatisticComponentModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => StatisticComponentModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 9.6,
          height: 11.0,
          decoration: BoxDecoration(
            color: widget.value >= 1 ? Color(0xFFFACC15) : Color(0xFFB8B1B1),
            borderRadius: BorderRadius.circular(2.0),
          ),
          child: Align(
            alignment: AlignmentDirectional(1.0, -1.0),
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 1.5, 1.6, 0.0),
              child: Container(
                width: 2.0,
                height: 5.0,
                decoration: BoxDecoration(
                  color: Color(0xFFF2F5F7),
                  borderRadius: BorderRadius.circular(2.0),
                ),
              ),
            ),
          ),
        ),
        Container(
          width: 9.6,
          height: 11.0,
          decoration: BoxDecoration(
            color: widget.value >= 2 ? Color(0xFFFACC15) : Color(0xFFB8B1B1),
            borderRadius: BorderRadius.circular(2.0),
          ),
          child: Align(
            alignment: AlignmentDirectional(1.0, -1.0),
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 1.5, 1.6, 0.0),
              child: Container(
                width: 2.0,
                height: 5.0,
                decoration: BoxDecoration(
                  color: Color(0xFFF2F5F7),
                  borderRadius: BorderRadius.circular(2.0),
                ),
              ),
            ),
          ),
        ),
        Container(
          width: 9.6,
          height: 11.0,
          decoration: BoxDecoration(
            color: widget.value >= 3 ? Color(0xFFFACC15) : Color(0xFFB8B1B1),
            borderRadius: BorderRadius.circular(2.0),
          ),
          child: Align(
            alignment: AlignmentDirectional(1.0, -1.0),
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 1.5, 1.6, 0.0),
              child: Container(
                width: 2.0,
                height: 5.0,
                decoration: BoxDecoration(
                  color: Color(0xFFF2F5F7),
                  borderRadius: BorderRadius.circular(2.0),
                ),
              ),
            ),
          ),
        ),
        Container(
          width: 9.6,
          height: 11.0,
          decoration: BoxDecoration(
            color: widget.value >= 4 ? Color(0xFFFACC15) : Color(0xFFB8B1B1),
            borderRadius: BorderRadius.circular(2.0),
          ),
          child: Align(
            alignment: AlignmentDirectional(1.0, -1.0),
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 1.5, 1.6, 0.0),
              child: Container(
                width: 2.0,
                height: 5.0,
                decoration: BoxDecoration(
                  color: Color(0xFFF2F5F7),
                  borderRadius: BorderRadius.circular(2.0),
                ),
              ),
            ),
          ),
        ),
        Container(
          width: 9.6,
          height: 11.0,
          decoration: BoxDecoration(
            color: widget.value >= 5 ? Color(0xFFFACC15) : Color(0xFFB8B1B1),
            borderRadius: BorderRadius.circular(2.0),
          ),
          child: Align(
            alignment: AlignmentDirectional(1.0, -1.0),
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 1.5, 1.6, 0.0),
              child: Container(
                width: 2.0,
                height: 5.0,
                decoration: BoxDecoration(
                  color: Color(0xFFF2F5F7),
                  borderRadius: BorderRadius.circular(2.0),
                ),
              ),
            ),
          ),
        ),
        Container(
          width: 9.6,
          height: 11.0,
          decoration: BoxDecoration(
            color: widget.value >= 6 ? Color(0xFFFACC15) : Color(0xFFB8B1B1),
            borderRadius: BorderRadius.circular(2.0),
          ),
          child: Align(
            alignment: AlignmentDirectional(1.0, -1.0),
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 1.5, 1.6, 0.0),
              child: Container(
                width: 2.0,
                height: 5.0,
                decoration: BoxDecoration(
                  color: Color(0xFFF2F5F7),
                  borderRadius: BorderRadius.circular(2.0),
                ),
              ),
            ),
          ),
        ),
        Container(
          width: 9.6,
          height: 11.0,
          decoration: BoxDecoration(
            color: widget.value >= 7 ? Color(0xFFFACC15) : Color(0xFFB8B1B1),
            borderRadius: BorderRadius.circular(2.0),
          ),
          child: Align(
            alignment: AlignmentDirectional(1.0, -1.0),
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 1.5, 1.6, 0.0),
              child: Container(
                width: 2.0,
                height: 5.0,
                decoration: BoxDecoration(
                  color: Color(0xFFF2F5F7),
                  borderRadius: BorderRadius.circular(2.0),
                ),
              ),
            ),
          ),
        ),
        Container(
          width: 9.6,
          height: 11.0,
          decoration: BoxDecoration(
            color: widget.value >= 8 ? Color(0xFFFACC15) : Color(0xFFB8B1B1),
            borderRadius: BorderRadius.circular(2.0),
          ),
          child: Align(
            alignment: AlignmentDirectional(1.0, -1.0),
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 1.5, 1.6, 0.0),
              child: Container(
                width: 2.0,
                height: 5.0,
                decoration: BoxDecoration(
                  color: Color(0xFFF2F5F7),
                  borderRadius: BorderRadius.circular(2.0),
                ),
              ),
            ),
          ),
        ),
        Container(
          width: 9.6,
          height: 11.0,
          decoration: BoxDecoration(
            color: widget.value >= 9 ? Color(0xFFFACC15) : Color(0xFFB8B1B1),
            borderRadius: BorderRadius.circular(2.0),
          ),
          child: Align(
            alignment: AlignmentDirectional(1.0, -1.0),
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 1.5, 1.6, 0.0),
              child: Container(
                width: 2.0,
                height: 5.0,
                decoration: BoxDecoration(
                  color: Color(0xFFF2F5F7),
                  borderRadius: BorderRadius.circular(2.0),
                ),
              ),
            ),
          ),
        ),
        Container(
          width: 9.6,
          height: 11.0,
          decoration: BoxDecoration(
            color: widget.value >= 10 ? Color(0xFFFACC15) : Color(0xFFB8B1B1),
            borderRadius: BorderRadius.circular(2.0),
          ),
          child: Align(
            alignment: AlignmentDirectional(1.0, -1.0),
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 1.5, 1.6, 0.0),
              child: Container(
                width: 2.0,
                height: 5.0,
                decoration: BoxDecoration(
                  color: Color(0xFFF2F5F7),
                  borderRadius: BorderRadius.circular(2.0),
                ),
              ),
            ),
          ),
        ),
      ].divide(SizedBox(width: 3.0)),
    );
  }
}
