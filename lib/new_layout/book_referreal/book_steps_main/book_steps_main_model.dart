import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_calendar.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/new_layout/book_referreal/booking_service_confirm/booking_service_confirm_widget.dart';
import '/index.dart';
import 'book_steps_main_widget.dart' show BookStepsMainWidget;
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';

class BookStepsMainModel extends FlutterFlowModel<BookStepsMainWidget> {
  ///  Local state fields for this page.

  bool selected = false;

  bool lastStep = false;

  DateTime? dateSelected;

  bool showHours = false;

  List<ServiceCardStruct> bookingCard = [];
  void addToBookingCard(ServiceCardStruct item) => bookingCard.add(item);
  void removeFromBookingCard(ServiceCardStruct item) =>
      bookingCard.remove(item);
  void removeAtIndexFromBookingCard(int index) => bookingCard.removeAt(index);
  void insertAtIndexInBookingCard(int index, ServiceCardStruct item) =>
      bookingCard.insert(index, item);
  void updateBookingCardAtIndex(
          int index, Function(ServiceCardStruct) updateFn) =>
      bookingCard[index] = updateFn(bookingCard[index]);

  List<String> availableSlots = [];
  void addToAvailableSlots(String item) => availableSlots.add(item);
  void removeFromAvailableSlots(String item) => availableSlots.remove(item);
  void removeAtIndexFromAvailableSlots(int index) =>
      availableSlots.removeAt(index);
  void insertAtIndexInAvailableSlots(int index, String item) =>
      availableSlots.insert(index, item);
  void updateAvailableSlotsAtIndex(int index, Function(String) updateFn) =>
      availableSlots[index] = updateFn(availableSlots[index]);

  BookingsRecord? bookedSlots;

  bool servicePageSelected = false;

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

  int? totalDuration;

  bool isSelected = false;

  ///  State fields for stateful widgets in this page.

  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // State field(s) for Calendar widget.
  DateTimeRange? calendarSelectedDay;
  // Stores action output result for [Firestore Query - Query a collection] action in Calendar widget.
  List<BookingsRecord>? resultBooking;
  // Stores action output result for [Firestore Query - Query a collection] action in Calendar widget.
  WeeklyScheduleRecord? schedDoc;
  // State field(s) for ChoiceChips widget.
  FormFieldController<List<String>>? choiceChipsValueController;
  String? get choiceChipsValue =>
      choiceChipsValueController?.value?.firstOrNull;
  set choiceChipsValue(String? val) =>
      choiceChipsValueController?.value = val != null ? [val] : [];
  // Model for BookingServiceConfirm component.
  late BookingServiceConfirmModel bookingServiceConfirmModel;
  // Stores action output result for [Custom Action - confirmBooking] action in BookingServiceConfirm widget.
  ConfirmBookingResultStruct? confirmBookResult;

  @override
  void initState(BuildContext context) {
    calendarSelectedDay = DateTimeRange(
      start: DateTime.now().startOfDay,
      end: DateTime.now().endOfDay,
    );
    bookingServiceConfirmModel =
        createModel(context, () => BookingServiceConfirmModel());
  }

  @override
  void dispose() {
    tabBarController?.dispose();
    bookingServiceConfirmModel.dispose();
  }
}
