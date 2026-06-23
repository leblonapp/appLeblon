import '/flutter_flow/flutter_flow_util.dart';
import '/orders/componente/booking_detail_row3/booking_detail_row3_widget.dart';
import '/orders/componente/button12/button12_widget.dart';
import '/orders/componente/price_line2/price_line2_widget.dart';
import '/index.dart';
import 'order_details_widget.dart' show OrderDetailsWidget;
import 'package:flutter/material.dart';

class OrderDetailsModel extends FlutterFlowModel<OrderDetailsWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for BookingDetailRow.
  late BookingDetailRow3Model bookingDetailRowModel1;
  // Model for BookingDetailRow.
  late BookingDetailRow3Model bookingDetailRowModel2;
  // Model for BookingDetailRow.
  late BookingDetailRow3Model bookingDetailRowModel3;
  // Model for PriceLine.
  late PriceLine2Model priceLineModel1;
  // Model for PriceLine.
  late PriceLine2Model priceLineModel2;
  // Model for Button.
  late Button12Model buttonModel;

  @override
  void initState(BuildContext context) {
    bookingDetailRowModel1 =
        createModel(context, () => BookingDetailRow3Model());
    bookingDetailRowModel2 =
        createModel(context, () => BookingDetailRow3Model());
    bookingDetailRowModel3 =
        createModel(context, () => BookingDetailRow3Model());
    priceLineModel1 = createModel(context, () => PriceLine2Model());
    priceLineModel2 = createModel(context, () => PriceLine2Model());
    buttonModel = createModel(context, () => Button12Model());
  }

  @override
  void dispose() {
    bookingDetailRowModel1.dispose();
    bookingDetailRowModel2.dispose();
    bookingDetailRowModel3.dispose();
    priceLineModel1.dispose();
    priceLineModel2.dispose();
    buttonModel.dispose();
  }
}
