import '/chat/componente/booking_detail_row/booking_detail_row_widget.dart';
import '/chat/componente/button3/button3_widget.dart';
import '/chat/componente/price_line/price_line_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'chat_bottom_sheet_details_widget.dart'
    show ChatBottomSheetDetailsWidget;
import 'package:flutter/material.dart';

class ChatBottomSheetDetailsModel
    extends FlutterFlowModel<ChatBottomSheetDetailsWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for BookingDetailRow.
  late BookingDetailRowModel bookingDetailRowModel1;
  // Model for BookingDetailRow.
  late BookingDetailRowModel bookingDetailRowModel2;
  // Model for PriceLine.
  late PriceLineModel priceLineModel1;
  // Model for PriceLine.
  late PriceLineModel priceLineModel2;
  // Model for Button.
  late Button3Model buttonModel;

  @override
  void initState(BuildContext context) {
    bookingDetailRowModel1 =
        createModel(context, () => BookingDetailRowModel());
    bookingDetailRowModel2 =
        createModel(context, () => BookingDetailRowModel());
    priceLineModel1 = createModel(context, () => PriceLineModel());
    priceLineModel2 = createModel(context, () => PriceLineModel());
    buttonModel = createModel(context, () => Button3Model());
  }

  @override
  void dispose() {
    bookingDetailRowModel1.dispose();
    bookingDetailRowModel2.dispose();
    priceLineModel1.dispose();
    priceLineModel2.dispose();
    buttonModel.dispose();
  }
}
