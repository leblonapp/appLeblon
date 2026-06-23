import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'pulse_map_marker_model.dart';
export 'pulse_map_marker_model.dart';

class PulseMapMarkerWidget extends StatefulWidget {
  const PulseMapMarkerWidget({super.key});

  @override
  State<PulseMapMarkerWidget> createState() => _PulseMapMarkerWidgetState();
}

class _PulseMapMarkerWidgetState extends State<PulseMapMarkerWidget> {
  late PulseMapMarkerModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PulseMapMarkerModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 60.0,
      height: 60.0,
      child: Stack(
        alignment: AlignmentDirectional(0.0, 0.0),
        children: [
          Opacity(
            opacity: 0.6,
            child: Lottie.network(
              'https://dimg.dreamflow.cloud/v1/lottie/circular+radio+pulse+animation+orange',
              width: 60.0,
              height: 60.0,
              fit: BoxFit.contain,
              animate: true,
            ),
          ),
          Align(
            alignment: AlignmentDirectional(0.0, 0.0),
            child: Container(
              width: 16.0,
              height: 16.0,
              decoration: BoxDecoration(
                color: FlutterFlowTheme.of(context).primary,
                borderRadius: BorderRadius.circular(9999.0),
                shape: BoxShape.rectangle,
                border: Border.all(
                  color: FlutterFlowTheme.of(context).onPrimary,
                  width: 3.0,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
