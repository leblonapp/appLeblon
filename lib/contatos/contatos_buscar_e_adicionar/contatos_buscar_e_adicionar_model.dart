import '/contatos/components/text_field5/text_field5_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'contatos_buscar_e_adicionar_widget.dart'
    show ContatosBuscarEAdicionarWidget;
import 'package:flutter/material.dart';

class ContatosBuscarEAdicionarModel
    extends FlutterFlowModel<ContatosBuscarEAdicionarWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for TextField.
  late TextField5Model textFieldModel;

  @override
  void initState(BuildContext context) {
    textFieldModel = createModel(context, () => TextField5Model());
  }

  @override
  void dispose() {
    textFieldModel.dispose();
  }
}
