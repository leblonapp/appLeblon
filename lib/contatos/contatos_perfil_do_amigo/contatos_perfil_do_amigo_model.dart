import '/contatos/components/button5/button5_widget.dart';
import '/contatos/components/service_card2/service_card2_widget.dart';
import '/contatos/components/stat_item2/stat_item2_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'contatos_perfil_do_amigo_widget.dart' show ContatosPerfilDoAmigoWidget;
import 'package:flutter/material.dart';

class ContatosPerfilDoAmigoModel
    extends FlutterFlowModel<ContatosPerfilDoAmigoWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for Button.
  late Button5Model buttonModel1;
  // Model for Button.
  late Button5Model buttonModel2;
  // Model for StatItem.
  late StatItem2Model statItemModel1;
  // Model for StatItem.
  late StatItem2Model statItemModel2;
  // Model for StatItem.
  late StatItem2Model statItemModel3;
  // Model for ServiceCard.
  late ServiceCard2Model serviceCardModel1;
  // Model for ServiceCard.
  late ServiceCard2Model serviceCardModel2;

  @override
  void initState(BuildContext context) {
    buttonModel1 = createModel(context, () => Button5Model());
    buttonModel2 = createModel(context, () => Button5Model());
    statItemModel1 = createModel(context, () => StatItem2Model());
    statItemModel2 = createModel(context, () => StatItem2Model());
    statItemModel3 = createModel(context, () => StatItem2Model());
    serviceCardModel1 = createModel(context, () => ServiceCard2Model());
    serviceCardModel2 = createModel(context, () => ServiceCard2Model());
  }

  @override
  void dispose() {
    buttonModel1.dispose();
    buttonModel2.dispose();
    statItemModel1.dispose();
    statItemModel2.dispose();
    statItemModel3.dispose();
    serviceCardModel1.dispose();
    serviceCardModel2.dispose();
  }
}
