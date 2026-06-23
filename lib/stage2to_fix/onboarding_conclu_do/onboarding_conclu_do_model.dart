import '/flutter_flow/flutter_flow_util.dart';
import '/stage2to_fix/componente2/button2/button2_widget.dart';
import '/index.dart';
import 'onboarding_conclu_do_widget.dart' show OnboardingConcluDoWidget;
import 'package:flutter/material.dart';

class OnboardingConcluDoModel
    extends FlutterFlowModel<OnboardingConcluDoWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for Button.
  late Button2Model buttonModel;

  @override
  void initState(BuildContext context) {
    buttonModel = createModel(context, () => Button2Model());
  }

  @override
  void dispose() {
    buttonModel.dispose();
  }
}
