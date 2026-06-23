import '/chat/componente/text_field3/text_field3_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'chat_conversa_profissional_widget.dart'
    show ChatConversaProfissionalWidget;
import 'package:flutter/material.dart';

class ChatConversaProfissionalModel
    extends FlutterFlowModel<ChatConversaProfissionalWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Model for SendMessage.
  late TextField3Model sendMessageModel;

  @override
  void initState(BuildContext context) {
    sendMessageModel = createModel(context, () => TextField3Model());
  }

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();

    sendMessageModel.dispose();
  }
}
