import '/flutter_flow/flutter_flow_util.dart';
import '/stage2to_fix/componente2/button2/button2_widget.dart';
import '/stage2to_fix/componente2/email_field/email_field_widget.dart';
import '/stage2to_fix/componente2/password_field/password_field_widget.dart';
import '/index.dart';
import 'registro_widget.dart' show RegistroWidget;
import 'package:flutter/material.dart';

class RegistroModel extends FlutterFlowModel<RegistroWidget> {
  ///  Local state fields for this page.

  bool isLoading = false;

  ///  State fields for stateful widgets in this page.

  // Model for EmailField component.
  late EmailFieldModel emailFieldModel;
  // Model for PasswordField component.
  late PasswordFieldModel passwordFieldModel;
  // Model for ConfirmPasswordField.
  late PasswordFieldModel confirmPasswordFieldModel;
  // State field(s) for Checkbox widget.
  bool? checkboxValue;
  // Model for Button.
  late Button2Model buttonModel;
  // Stores action output result for [Custom Action - registerUser] action in Button widget.
  String? newUser;

  @override
  void initState(BuildContext context) {
    emailFieldModel = createModel(context, () => EmailFieldModel());
    passwordFieldModel = createModel(context, () => PasswordFieldModel());
    confirmPasswordFieldModel =
        createModel(context, () => PasswordFieldModel());
    buttonModel = createModel(context, () => Button2Model());
  }

  @override
  void dispose() {
    emailFieldModel.dispose();
    passwordFieldModel.dispose();
    confirmPasswordFieldModel.dispose();
    buttonModel.dispose();
  }
}
