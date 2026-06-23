import '/auth/steps/provider/button8/button8_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'provider_reg_step4_success_widget.dart'
    show ProviderRegStep4SuccessWidget;
import 'package:flutter/material.dart';

class ProviderRegStep4SuccessModel
    extends FlutterFlowModel<ProviderRegStep4SuccessWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for Button.
  late Button8Model buttonModel1;
  // Model for Button.
  late Button8Model buttonModel2;

  @override
  void initState(BuildContext context) {
    buttonModel1 = createModel(context, () => Button8Model());
    buttonModel2 = createModel(context, () => Button8Model());
  }

  @override
  void dispose() {
    buttonModel1.dispose();
    buttonModel2.dispose();
  }
}
