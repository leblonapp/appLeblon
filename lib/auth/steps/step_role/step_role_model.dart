import '/auth/steps/step_role_card/step_role_card_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'step_role_widget.dart' show StepRoleWidget;
import 'package:flutter/material.dart';

class StepRoleModel extends FlutterFlowModel<StepRoleWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for StepRoleCard component.
  late StepRoleCardModel stepRoleCardModel1;
  // Model for StepRoleCard component.
  late StepRoleCardModel stepRoleCardModel2;

  @override
  void initState(BuildContext context) {
    stepRoleCardModel1 = createModel(context, () => StepRoleCardModel());
    stepRoleCardModel2 = createModel(context, () => StepRoleCardModel());
  }

  @override
  void dispose() {
    stepRoleCardModel1.dispose();
    stepRoleCardModel2.dispose();
  }
}
