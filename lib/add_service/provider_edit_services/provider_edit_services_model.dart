import '/add_service/button10/button10_widget.dart';
import '/add_service/manage_service_item/manage_service_item_widget.dart';
import '/add_service/stat_card2/stat_card2_widget.dart';
import '/add_service/text_field8/text_field8_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'provider_edit_services_widget.dart' show ProviderEditServicesWidget;
import 'package:flutter/material.dart';

class ProviderEditServicesModel
    extends FlutterFlowModel<ProviderEditServicesWidget> {
  ///  Local state fields for this page.

  bool isLoading = false;

  ///  State fields for stateful widgets in this page.

  // Model for StatCard.
  late StatCard2Model statCardModel1;
  // Model for StatCard.
  late StatCard2Model statCardModel2;
  // Model for Name.
  late TextField8Model nameModel;
  // Model for Price.
  late TextField8Model priceModel;
  // Model for Time.
  late TextField8Model timeModel;
  // Model for Button.
  late Button10Model buttonModel;
  // Models for ManageServiceItem.
  late FlutterFlowDynamicModels<ManageServiceItemModel> manageServiceItemModels;

  @override
  void initState(BuildContext context) {
    statCardModel1 = createModel(context, () => StatCard2Model());
    statCardModel2 = createModel(context, () => StatCard2Model());
    nameModel = createModel(context, () => TextField8Model());
    priceModel = createModel(context, () => TextField8Model());
    timeModel = createModel(context, () => TextField8Model());
    buttonModel = createModel(context, () => Button10Model());
    manageServiceItemModels =
        FlutterFlowDynamicModels(() => ManageServiceItemModel());
  }

  @override
  void dispose() {
    statCardModel1.dispose();
    statCardModel2.dispose();
    nameModel.dispose();
    priceModel.dispose();
    timeModel.dispose();
    buttonModel.dispose();
    manageServiceItemModels.dispose();
  }
}
