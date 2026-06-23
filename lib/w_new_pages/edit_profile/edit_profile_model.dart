import '/flutter_flow/flutter_flow_util.dart';
import '/w_new_pages/button15/button15_widget.dart';
import '/w_new_pages/stat_item3/stat_item3_widget.dart';
import '/w_new_pages/switch_component4/switch_component4_widget.dart';
import '/w_new_pages/text_field10/text_field10_widget.dart';
import 'edit_profile_widget.dart' show EditProfileWidget;
import 'package:flutter/material.dart';

class EditProfileModel extends FlutterFlowModel<EditProfileWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for StatItem.
  late StatItem3Model statItemModel1;
  // Model for StatItem.
  late StatItem3Model statItemModel2;
  // Model for StatItem.
  late StatItem3Model statItemModel3;
  // Model for TextField.
  late TextField10Model textFieldModel1;
  // Model for TextField.
  late TextField10Model textFieldModel2;
  // Model for TextField.
  late TextField10Model textFieldModel3;
  // Model for TextField.
  late TextField10Model textFieldModel4;
  // Model for Button.
  late Button15Model buttonModel;
  // Model for Switch.
  late SwitchComponent4Model switchModel;

  @override
  void initState(BuildContext context) {
    statItemModel1 = createModel(context, () => StatItem3Model());
    statItemModel2 = createModel(context, () => StatItem3Model());
    statItemModel3 = createModel(context, () => StatItem3Model());
    textFieldModel1 = createModel(context, () => TextField10Model());
    textFieldModel2 = createModel(context, () => TextField10Model());
    textFieldModel3 = createModel(context, () => TextField10Model());
    textFieldModel4 = createModel(context, () => TextField10Model());
    buttonModel = createModel(context, () => Button15Model());
    switchModel = createModel(context, () => SwitchComponent4Model());
  }

  @override
  void dispose() {
    statItemModel1.dispose();
    statItemModel2.dispose();
    statItemModel3.dispose();
    textFieldModel1.dispose();
    textFieldModel2.dispose();
    textFieldModel3.dispose();
    textFieldModel4.dispose();
    buttonModel.dispose();
    switchModel.dispose();
  }
}
