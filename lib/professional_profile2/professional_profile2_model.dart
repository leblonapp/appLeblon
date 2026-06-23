import '/backend/backend.dart';
import '/components/button16_widget.dart';
import '/components/service_row_widget.dart';
import '/components/stat_box_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'professional_profile2_widget.dart' show ProfessionalProfile2Widget;
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';

class ProfessionalProfile2Model
    extends FlutterFlowModel<ProfessionalProfile2Widget> {
  ///  Local state fields for this page.

  DateTime? dataSelecionada;

  String? selectedDate;

  bool? isLoading;

  List<DocumentReference> bookings = [];
  void addToBookings(DocumentReference item) => bookings.add(item);
  void removeFromBookings(DocumentReference item) => bookings.remove(item);
  void removeAtIndexFromBookings(int index) => bookings.removeAt(index);
  void insertAtIndexInBookings(int index, DocumentReference item) =>
      bookings.insert(index, item);
  void updateBookingsAtIndex(int index, Function(DocumentReference) updateFn) =>
      bookings[index] = updateFn(bookings[index]);

  List<String> avaiableSlots = [];
  void addToAvaiableSlots(String item) => avaiableSlots.add(item);
  void removeFromAvaiableSlots(String item) => avaiableSlots.remove(item);
  void removeAtIndexFromAvaiableSlots(int index) =>
      avaiableSlots.removeAt(index);
  void insertAtIndexInAvaiableSlots(int index, String item) =>
      avaiableSlots.insert(index, item);
  void updateAvaiableSlotsAtIndex(int index, Function(String) updateFn) =>
      avaiableSlots[index] = updateFn(avaiableSlots[index]);

  ///  State fields for stateful widgets in this page.

  // Model for StatBox.
  late StatBoxModel statBoxModel1;
  // Model for StatBox.
  late StatBoxModel statBoxModel2;
  // Model for StatBox.
  late StatBoxModel statBoxModel3;
  // Models for ServiceRow.
  late FlutterFlowDynamicModels<ServiceRowModel> serviceRowModels;
  // Stores action output result for [Firestore Query - Query a collection] action in CalendarDay widget.
  List<BookingsRecord>? resultBookingSlot;
  // Stores action output result for [Firestore Query - Query a collection] action in CalendarDay widget.
  WeeklyScheduleRecord? schedDocSlot;
  // State field(s) for ChoiceChips widget.
  FormFieldController<List<String>>? choiceChipsValueController;
  String? get choiceChipsValue =>
      choiceChipsValueController?.value?.firstOrNull;
  set choiceChipsValue(String? val) =>
      choiceChipsValueController?.value = val != null ? [val] : [];
  // Model for Button.
  late Button16Model buttonModel;

  @override
  void initState(BuildContext context) {
    statBoxModel1 = createModel(context, () => StatBoxModel());
    statBoxModel2 = createModel(context, () => StatBoxModel());
    statBoxModel3 = createModel(context, () => StatBoxModel());
    serviceRowModels = FlutterFlowDynamicModels(() => ServiceRowModel());
    buttonModel = createModel(context, () => Button16Model());
  }

  @override
  void dispose() {
    statBoxModel1.dispose();
    statBoxModel2.dispose();
    statBoxModel3.dispose();
    serviceRowModels.dispose();
    buttonModel.dispose();
  }
}
