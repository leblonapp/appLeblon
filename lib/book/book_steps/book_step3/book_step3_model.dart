import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/orders/componente/button/button_widget.dart';
import '/index.dart';
import 'book_step3_widget.dart' show BookStep3Widget;
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';

class BookStep3Model extends FlutterFlowModel<BookStep3Widget> {
  ///  Local state fields for this page.

  String? selectedDate;

  String? selectedSlot;

  List<String> availableSlots = [];
  void addToAvailableSlots(String item) => availableSlots.add(item);
  void removeFromAvailableSlots(String item) => availableSlots.remove(item);
  void removeAtIndexFromAvailableSlots(int index) =>
      availableSlots.removeAt(index);
  void insertAtIndexInAvailableSlots(int index, String item) =>
      availableSlots.insert(index, item);
  void updateAvailableSlotsAtIndex(int index, Function(String) updateFn) =>
      availableSlots[index] = updateFn(availableSlots[index]);

  WeeklyScheduleRecord? scheduleDoc;

  List<DocumentReference> bookedBookings = [];
  void addToBookedBookings(DocumentReference item) => bookedBookings.add(item);
  void removeFromBookedBookings(DocumentReference item) =>
      bookedBookings.remove(item);
  void removeAtIndexFromBookedBookings(int index) =>
      bookedBookings.removeAt(index);
  void insertAtIndexInBookedBookings(int index, DocumentReference item) =>
      bookedBookings.insert(index, item);
  void updateBookedBookingsAtIndex(
          int index, Function(DocumentReference) updateFn) =>
      bookedBookings[index] = updateFn(bookedBookings[index]);

  DateTime? dataSelecionada;

  bool isLoading = false;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in BookStep3 widget.
  List<BookingsRecord>? resultBookingLoad;
  // Stores action output result for [Firestore Query - Query a collection] action in BookStep3 widget.
  WeeklyScheduleRecord? schedDocLoad;
  DateTime? datePicked;
  // Stores action output result for [Firestore Query - Query a collection] action in Icon widget.
  List<BookingsRecord>? resultBooking;
  // Stores action output result for [Firestore Query - Query a collection] action in Icon widget.
  WeeklyScheduleRecord? schedDoc;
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
  late ButtonModel buttonModel;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  BookingsRecord? newBookRef;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  ChatRoomsRecord? newChatRoom;

  @override
  void initState(BuildContext context) {
    buttonModel = createModel(context, () => ButtonModel());
  }

  @override
  void dispose() {
    buttonModel.dispose();
  }
}
