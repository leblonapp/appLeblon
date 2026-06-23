import '/flutter_flow/flutter_flow_util.dart';
import '/stage2to_fix/componente2/button2/button2_widget.dart';
import '/stage2to_fix/componente2/text_field2/text_field2_widget.dart';
import '/index.dart';
import 'step1_user_widget.dart' show Step1UserWidget;
import 'package:flutter/material.dart';

class Step1UserModel extends FlutterFlowModel<Step1UserWidget> {
  ///  Local state fields for this page.

  bool isLoading = false;

  ///  State fields for stateful widgets in this page.

  // Model for Name.
  late TextField2Model nameModel;
  // Model for Phone.
  late TextField2Model phoneModel;
  // Model for Button.
  late Button2Model buttonModel;

  @override
  void initState(BuildContext context) {
    nameModel = createModel(context, () => TextField2Model());
    phoneModel = createModel(context, () => TextField2Model());
    buttonModel = createModel(context, () => Button2Model());
  }

  @override
  void dispose() {
    nameModel.dispose();
    phoneModel.dispose();
    buttonModel.dispose();
  }
}
