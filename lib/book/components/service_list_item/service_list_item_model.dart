import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'service_list_item_widget.dart' show ServiceListItemWidget;
import 'package:flutter/material.dart';

class ServiceListItemModel extends FlutterFlowModel<ServiceListItemWidget> {
  ///  Local state fields for this component.

  ServiceCardStruct? serviceItemCard;
  void updateServiceItemCardStruct(Function(ServiceCardStruct) updateFn) {
    updateFn(serviceItemCard ??= ServiceCardStruct());
  }

  bool isSelectedComp = false;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
