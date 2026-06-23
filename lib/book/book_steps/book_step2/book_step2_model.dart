import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/book/components/button6/button6_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'book_step2_widget.dart' show BookStep2Widget;
import 'package:flutter/material.dart';

class BookStep2Model extends FlutterFlowModel<BookStep2Widget> {
  ///  Local state fields for this page.

  List<ServiceCardStruct> serviceCard = [];
  void addToServiceCard(ServiceCardStruct item) => serviceCard.add(item);
  void removeFromServiceCard(ServiceCardStruct item) =>
      serviceCard.remove(item);
  void removeAtIndexFromServiceCard(int index) => serviceCard.removeAt(index);
  void insertAtIndexInServiceCard(int index, ServiceCardStruct item) =>
      serviceCard.insert(index, item);
  void updateServiceCardAtIndex(
          int index, Function(ServiceCardStruct) updateFn) =>
      serviceCard[index] = updateFn(serviceCard[index]);

  List<String> selectedServiceIds = [];
  void addToSelectedServiceIds(String item) => selectedServiceIds.add(item);
  void removeFromSelectedServiceIds(String item) =>
      selectedServiceIds.remove(item);
  void removeAtIndexFromSelectedServiceIds(int index) =>
      selectedServiceIds.removeAt(index);
  void insertAtIndexInSelectedServiceIds(int index, String item) =>
      selectedServiceIds.insert(index, item);
  void updateSelectedServiceIdsAtIndex(int index, Function(String) updateFn) =>
      selectedServiceIds[index] = updateFn(selectedServiceIds[index]);

  bool isLoading = false;

  ///  State fields for stateful widgets in this page.

  // Model for Button.
  late Button6Model buttonModel;

  @override
  void initState(BuildContext context) {
    buttonModel = createModel(context, () => Button6Model());
  }

  @override
  void dispose() {
    buttonModel.dispose();
  }
}
