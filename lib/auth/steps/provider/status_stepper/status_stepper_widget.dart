import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'status_stepper_model.dart';
export 'status_stepper_model.dart';

class StatusStepperWidget extends StatefulWidget {
  const StatusStepperWidget({
    super.key,
    String? step,
  }) : this.step = step ?? '1';

  final String step;

  @override
  State<StatusStepperWidget> createState() => _StatusStepperWidgetState();
}

class _StatusStepperWidgetState extends State<StatusStepperWidget> {
  late StatusStepperModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => StatusStepperModel());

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
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 32.0,
          height: 4.0,
          decoration: BoxDecoration(
            color: widget.step == '1.0'
                ? FlutterFlowTheme.of(context).primary
                : FlutterFlowTheme.of(context).secondaryBackground,
            borderRadius: BorderRadius.circular(9999.0),
            shape: BoxShape.rectangle,
          ),
        ),
        Container(
          width: 32.0,
          height: 4.0,
          decoration: BoxDecoration(
            color: widget.step == '2.0'
                ? FlutterFlowTheme.of(context).primary
                : FlutterFlowTheme.of(context).secondaryBackground,
            borderRadius: BorderRadius.circular(9999.0),
            shape: BoxShape.rectangle,
          ),
        ),
        Container(
          width: 32.0,
          height: 4.0,
          decoration: BoxDecoration(
            color: widget.step == '3.0'
                ? FlutterFlowTheme.of(context).primary
                : FlutterFlowTheme.of(context).secondaryBackground,
            borderRadius: BorderRadius.circular(9999.0),
            shape: BoxShape.rectangle,
          ),
        ),
        Container(
          width: 32.0,
          height: 4.0,
          decoration: BoxDecoration(
            color: widget.step == '4.0'
                ? FlutterFlowTheme.of(context).primary
                : FlutterFlowTheme.of(context).secondaryBackground,
            borderRadius: BorderRadius.circular(9999.0),
            shape: BoxShape.rectangle,
          ),
        ),
      ].divide(SizedBox(width: 8.0)),
    );
  }
}
