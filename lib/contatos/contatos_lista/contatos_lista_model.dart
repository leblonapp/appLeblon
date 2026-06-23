import '/contatos/components/contact_list_item/contact_list_item_widget.dart';
import '/contatos/components/text_field4/text_field4_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'contatos_lista_widget.dart' show ContatosListaWidget;
import 'package:flutter/material.dart';

class ContatosListaModel extends FlutterFlowModel<ContatosListaWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for TextField.
  late TextField4Model textFieldModel;
  // Models for ContactListItem.
  late FlutterFlowDynamicModels<ContactListItemModel> contactListItemModels;

  @override
  void initState(BuildContext context) {
    textFieldModel = createModel(context, () => TextField4Model());
    contactListItemModels =
        FlutterFlowDynamicModels(() => ContactListItemModel());
  }

  @override
  void dispose() {
    textFieldModel.dispose();
    contactListItemModels.dispose();
  }
}
