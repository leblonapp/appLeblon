import '/flutter_flow/flutter_flow_util.dart';
import '/orders/componente/button/button_widget.dart';
import 'explorar_widget.dart' show ExplorarWidget;
import 'package:flutter/material.dart';

class ExplorarModel extends FlutterFlowModel<ExplorarWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for Button component.
  late ButtonModel buttonModel;

  @override
  void initState(BuildContext context) {
    buttonModel = createModel(context, () => ButtonModel());
  }

  @override
  void dispose() {
    buttonModel.dispose();
  }
}
