import '/flutter_flow/flutter_flow_util.dart';
import 'password_field_widget.dart' show PasswordFieldWidget;
import 'package:flutter/material.dart';

class PasswordFieldModel extends FlutterFlowModel<PasswordFieldWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for Input widget.
  FocusNode? inputFocusNode;
  TextEditingController? inputTextController;
  late bool inputVisibility;
  String? Function(BuildContext, String?)? inputTextControllerValidator;

  @override
  void initState(BuildContext context) {
    inputVisibility = false;
  }

  @override
  void dispose() {
    inputFocusNode?.dispose();
    inputTextController?.dispose();
  }
}
