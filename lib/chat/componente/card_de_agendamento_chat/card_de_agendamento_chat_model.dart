import '/chat/componente/button3/button3_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'card_de_agendamento_chat_widget.dart' show CardDeAgendamentoChatWidget;
import 'package:flutter/material.dart';

class CardDeAgendamentoChatModel
    extends FlutterFlowModel<CardDeAgendamentoChatWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for Button.
  late Button3Model buttonModel1;
  // Model for Button.
  late Button3Model buttonModel2;

  @override
  void initState(BuildContext context) {
    buttonModel1 = createModel(context, () => Button3Model());
    buttonModel2 = createModel(context, () => Button3Model());
  }

  @override
  void dispose() {
    buttonModel1.dispose();
    buttonModel2.dispose();
  }
}
