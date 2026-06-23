import '/flutter_flow/flutter_flow_util.dart';
import '/provider_settings/profile_main/compononts/button9/button9_widget.dart';
import '/provider_settings/profile_main/compononts/text_field7/text_field7_widget.dart';
import '/index.dart';
import 'provider_edit_main_widget.dart' show ProviderEditMainWidget;
import 'package:flutter/material.dart';

class ProviderEditMainModel extends FlutterFlowModel<ProviderEditMainWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for Button.
  late Button9Model buttonModel1;
  // Model for TextField.
  late TextField7Model textFieldModel1;
  // Model for TextField.
  late TextField7Model textFieldModel2;
  // Model for Button.
  late Button9Model buttonModel2;
  // Model for Button.
  late Button9Model buttonModel3;
  // Model for Button.
  late Button9Model buttonModel4;

  @override
  void initState(BuildContext context) {
    buttonModel1 = createModel(context, () => Button9Model());
    textFieldModel1 = createModel(context, () => TextField7Model());
    textFieldModel2 = createModel(context, () => TextField7Model());
    buttonModel2 = createModel(context, () => Button9Model());
    buttonModel3 = createModel(context, () => Button9Model());
    buttonModel4 = createModel(context, () => Button9Model());
  }

  @override
  void dispose() {
    buttonModel1.dispose();
    textFieldModel1.dispose();
    textFieldModel2.dispose();
    buttonModel2.dispose();
    buttonModel3.dispose();
    buttonModel4.dispose();
  }
}
