import '/contatos/components/button5/button5_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'service_card2_widget.dart' show ServiceCard2Widget;
import 'package:flutter/material.dart';

class ServiceCard2Model extends FlutterFlowModel<ServiceCard2Widget> {
  ///  State fields for stateful widgets in this component.

  // Model for Button.
  late Button5Model buttonModel;

  @override
  void initState(BuildContext context) {
    buttonModel = createModel(context, () => Button5Model());
  }

  @override
  void dispose() {
    buttonModel.dispose();
  }
}
