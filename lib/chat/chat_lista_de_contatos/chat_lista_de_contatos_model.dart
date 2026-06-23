import '/chat/componente/chat_list_item/chat_list_item_widget.dart';
import '/chat/componente/text_field3/text_field3_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'chat_lista_de_contatos_widget.dart' show ChatListaDeContatosWidget;
import 'package:flutter/material.dart';

class ChatListaDeContatosModel
    extends FlutterFlowModel<ChatListaDeContatosWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for TextField.
  late TextField3Model textFieldModel;
  // Model for ChatListItem.
  late ChatListItemModel chatListItemModel1;
  // Model for ChatListItem.
  late ChatListItemModel chatListItemModel2;
  // Model for ChatListItem.
  late ChatListItemModel chatListItemModel3;
  // Model for ChatListItem.
  late ChatListItemModel chatListItemModel4;
  // Model for ChatListItem.
  late ChatListItemModel chatListItemModel5;
  // Model for ChatListItem.
  late ChatListItemModel chatListItemModel6;

  @override
  void initState(BuildContext context) {
    textFieldModel = createModel(context, () => TextField3Model());
    chatListItemModel1 = createModel(context, () => ChatListItemModel());
    chatListItemModel2 = createModel(context, () => ChatListItemModel());
    chatListItemModel3 = createModel(context, () => ChatListItemModel());
    chatListItemModel4 = createModel(context, () => ChatListItemModel());
    chatListItemModel5 = createModel(context, () => ChatListItemModel());
    chatListItemModel6 = createModel(context, () => ChatListItemModel());
  }

  @override
  void dispose() {
    textFieldModel.dispose();
    chatListItemModel1.dispose();
    chatListItemModel2.dispose();
    chatListItemModel3.dispose();
    chatListItemModel4.dispose();
    chatListItemModel5.dispose();
    chatListItemModel6.dispose();
  }
}
