import '/flutter_flow/flutter_flow_util.dart';
import '/new_layout/orders/support_pages/know_more_comp/know_more_comp_widget.dart';
import 'know_more_widget.dart' show KnowMoreWidget;
import 'package:flutter/material.dart';

class KnowMoreModel extends FlutterFlowModel<KnowMoreWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for KnowMoreComp component.
  late KnowMoreCompModel knowMoreCompModel;

  @override
  void initState(BuildContext context) {
    knowMoreCompModel = createModel(context, () => KnowMoreCompModel());
  }

  @override
  void dispose() {
    knowMoreCompModel.dispose();
  }
}
