import '/flutter_flow/flutter_flow_util.dart';
import '/w_new_pages/button15/button15_widget.dart';
import '/w_new_pages/info_row/info_row_widget.dart';
import '/w_new_pages/switch_component4/switch_component4_widget.dart';
import '/w_new_pages/text_field10/text_field10_widget.dart';
import 'view_profile_widget.dart' show ViewProfileWidget;
import 'package:flutter/material.dart';

class ViewProfileModel extends FlutterFlowModel<ViewProfileWidget> {
  ///  Local state fields for this page.

  bool isEditing = false;

  bool isLoading = false;

  ///  State fields for stateful widgets in this page.

  // Model for InfoRow.
  late InfoRowModel infoRowModel1;
  // Model for InfoRow.
  late InfoRowModel infoRowModel2;
  // Model for InfoRow.
  late InfoRowModel infoRowModel3;
  // Model for Nome.
  late TextField10Model nomeModel;
  // Model for Phone.
  late TextField10Model phoneModel;
  // Model for Email.
  late TextField10Model emailModel;
  // Model for Button.
  late Button15Model buttonModel;
  // Model for Switch.
  late SwitchComponent4Model switchModel;

  @override
  void initState(BuildContext context) {
    infoRowModel1 = createModel(context, () => InfoRowModel());
    infoRowModel2 = createModel(context, () => InfoRowModel());
    infoRowModel3 = createModel(context, () => InfoRowModel());
    nomeModel = createModel(context, () => TextField10Model());
    phoneModel = createModel(context, () => TextField10Model());
    emailModel = createModel(context, () => TextField10Model());
    buttonModel = createModel(context, () => Button15Model());
    switchModel = createModel(context, () => SwitchComponent4Model());
  }

  @override
  void dispose() {
    infoRowModel1.dispose();
    infoRowModel2.dispose();
    infoRowModel3.dispose();
    nomeModel.dispose();
    phoneModel.dispose();
    emailModel.dispose();
    buttonModel.dispose();
    switchModel.dispose();
  }
}
