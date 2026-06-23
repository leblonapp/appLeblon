import '/book/components/booking_detail_row2/booking_detail_row2_widget.dart';
import '/book/components/button7/button7_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'book_complete_widget.dart' show BookCompleteWidget;
import 'package:flutter/material.dart';

class BookCompleteModel extends FlutterFlowModel<BookCompleteWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for BookingDetailRow.
  late BookingDetailRow2Model bookingDetailRowModel1;
  // Model for BookingDetailRow.
  late BookingDetailRow2Model bookingDetailRowModel2;
  // Model for BookingDetailRow.
  late BookingDetailRow2Model bookingDetailRowModel3;
  // Model for Button.
  late Button7Model buttonModel;

  @override
  void initState(BuildContext context) {
    bookingDetailRowModel1 =
        createModel(context, () => BookingDetailRow2Model());
    bookingDetailRowModel2 =
        createModel(context, () => BookingDetailRow2Model());
    bookingDetailRowModel3 =
        createModel(context, () => BookingDetailRow2Model());
    buttonModel = createModel(context, () => Button7Model());
  }

  @override
  void dispose() {
    bookingDetailRowModel1.dispose();
    bookingDetailRowModel2.dispose();
    bookingDetailRowModel3.dispose();
    buttonModel.dispose();
  }
}
