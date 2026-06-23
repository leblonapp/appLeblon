import '/chat/componente/button3/button3_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'proposal_card_widget.dart' show ProposalCardWidget;
import 'package:flutter/material.dart';

class ProposalCardModel extends FlutterFlowModel<ProposalCardWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for Button.
  late Button3Model buttonModel1;
  // Model for Button.
  late Button3Model buttonModel2;
  // Model for Button.
  late Button3Model buttonModel3;

  @override
  void initState(BuildContext context) {
    buttonModel1 = createModel(context, () => Button3Model());
    buttonModel2 = createModel(context, () => Button3Model());
    buttonModel3 = createModel(context, () => Button3Model());
  }

  @override
  void dispose() {
    buttonModel1.dispose();
    buttonModel2.dispose();
    buttonModel3.dispose();
  }
}
