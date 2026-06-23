import '/flutter_flow/flutter_flow_util.dart';
import '/new_layout/start_board/button21/button21_widget.dart';
import '/index.dart';
import 'on_board2_widget.dart' show OnBoard2Widget;
import 'package:flutter/material.dart';

class OnBoard2Model extends FlutterFlowModel<OnBoard2Widget> {
  ///  State fields for stateful widgets in this page.

  // Model for Button.
  late Button21Model buttonModel;

  @override
  void initState(BuildContext context) {
    buttonModel = createModel(context, () => Button21Model());
  }

  @override
  void dispose() {
    buttonModel.dispose();
  }
}
