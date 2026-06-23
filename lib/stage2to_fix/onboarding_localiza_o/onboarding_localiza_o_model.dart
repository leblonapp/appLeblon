import '/flutter_flow/flutter_flow_util.dart';
import '/stage2to_fix/componente2/button2/button2_widget.dart';
import '/stage2to_fix/componente2/text_field2/text_field2_widget.dart';
import 'onboarding_localiza_o_widget.dart' show OnboardingLocalizaOWidget;
import 'package:flutter/material.dart';

class OnboardingLocalizaOModel
    extends FlutterFlowModel<OnboardingLocalizaOWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for TextField.
  late TextField2Model textFieldModel;
  // Model for Button.
  late Button2Model buttonModel;

  @override
  void initState(BuildContext context) {
    textFieldModel = createModel(context, () => TextField2Model());
    buttonModel = createModel(context, () => Button2Model());
  }

  @override
  void dispose() {
    textFieldModel.dispose();
    buttonModel.dispose();
  }
}
