import '/auth/steps/provider/button8/button8_widget.dart';
import '/auth/steps/provider/status_stepper/status_stepper_widget.dart';
import '/auth/steps/provider/switch_component/switch_component_widget.dart';
import '/auth/steps/provider/text_field6/text_field6_widget.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'provider_reg_step3_location_widget.dart'
    show ProviderRegStep3LocationWidget;
import 'package:flutter/material.dart';

class ProviderRegStep3LocationModel
    extends FlutterFlowModel<ProviderRegStep3LocationWidget> {
  ///  Local state fields for this page.

  bool isLoading = false;

  ///  State fields for stateful widgets in this page.

  // Model for StatusStepper.
  late StatusStepperModel statusStepperModel;
  // Model for TextField.
  late TextField6Model textFieldModel;
  // Model for SwitchComponent.
  late SwitchComponentModel switchComponentModel;
  // Model for Button.
  late Button8Model buttonModel1;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  ProvidersRecord? refNovoProvedor;
  // Model for Button.
  late Button8Model buttonModel2;

  @override
  void initState(BuildContext context) {
    statusStepperModel = createModel(context, () => StatusStepperModel());
    textFieldModel = createModel(context, () => TextField6Model());
    switchComponentModel = createModel(context, () => SwitchComponentModel());
    buttonModel1 = createModel(context, () => Button8Model());
    buttonModel2 = createModel(context, () => Button8Model());
  }

  @override
  void dispose() {
    statusStepperModel.dispose();
    textFieldModel.dispose();
    switchComponentModel.dispose();
    buttonModel1.dispose();
    buttonModel2.dispose();
  }
}
