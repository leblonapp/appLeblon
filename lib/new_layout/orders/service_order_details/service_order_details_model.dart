import '/flutter_flow/flutter_flow_util.dart';
import '/new_layout/orders/components/button22/button22_widget.dart';
import '/new_layout/orders/components/timeline_step/timeline_step_widget.dart';
import '/index.dart';
import 'service_order_details_widget.dart' show ServiceOrderDetailsWidget;
import 'package:flutter/material.dart';

class ServiceOrderDetailsModel
    extends FlutterFlowModel<ServiceOrderDetailsWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for Button.
  late Button22Model buttonModel1;
  // Model for Button.
  late Button22Model buttonModel2;
  // Model for TimelineStep.
  late TimelineStepModel timelineStepModel1;
  // Model for TimelineStep.
  late TimelineStepModel timelineStepModel2;
  // Model for TimelineStep.
  late TimelineStepModel timelineStepModel3;
  // Model for Button.
  late Button22Model buttonModel3;

  @override
  void initState(BuildContext context) {
    buttonModel1 = createModel(context, () => Button22Model());
    buttonModel2 = createModel(context, () => Button22Model());
    timelineStepModel1 = createModel(context, () => TimelineStepModel());
    timelineStepModel2 = createModel(context, () => TimelineStepModel());
    timelineStepModel3 = createModel(context, () => TimelineStepModel());
    buttonModel3 = createModel(context, () => Button22Model());
  }

  @override
  void dispose() {
    buttonModel1.dispose();
    buttonModel2.dispose();
    timelineStepModel1.dispose();
    timelineStepModel2.dispose();
    timelineStepModel3.dispose();
    buttonModel3.dispose();
  }
}
