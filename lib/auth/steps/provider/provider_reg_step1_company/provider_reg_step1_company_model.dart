import '/auth/steps/provider/button8/button8_widget.dart';
import '/auth/steps/provider/status_stepper/status_stepper_widget.dart';
import '/auth/steps/provider/text_field6/text_field6_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'provider_reg_step1_company_widget.dart'
    show ProviderRegStep1CompanyWidget;
import 'package:flutter/material.dart';

class ProviderRegStep1CompanyModel
    extends FlutterFlowModel<ProviderRegStep1CompanyWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for StatusStepper.
  late StatusStepperModel statusStepperModel;
  // Model for NomeUsuario.
  late TextField6Model nomeUsuarioModel;
  // Model for NomeEmpresa.
  late TextField6Model nomeEmpresaModel;
  // Model for Button.
  late Button8Model buttonModel;

  @override
  void initState(BuildContext context) {
    statusStepperModel = createModel(context, () => StatusStepperModel());
    nomeUsuarioModel = createModel(context, () => TextField6Model());
    nomeEmpresaModel = createModel(context, () => TextField6Model());
    buttonModel = createModel(context, () => Button8Model());
  }

  @override
  void dispose() {
    statusStepperModel.dispose();
    nomeUsuarioModel.dispose();
    nomeEmpresaModel.dispose();
    buttonModel.dispose();
  }
}
