import '/flutter_flow/flutter_flow_util.dart';
import '/orders/componente/button/button_widget.dart';
import 'booking_service_confirm_widget.dart' show BookingServiceConfirmWidget;
import 'package:flutter/material.dart';

class BookingServiceConfirmModel
    extends FlutterFlowModel<BookingServiceConfirmWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for Button component.
  late ButtonModel buttonModel;

  @override
  void initState(BuildContext context) {
    buttonModel = createModel(context, () => ButtonModel());
  }

  @override
  void dispose() {
    buttonModel.dispose();
  }
}
