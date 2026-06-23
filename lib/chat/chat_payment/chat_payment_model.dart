import '/backend/backend.dart';
import '/chat/button17/button17_widget.dart';
import '/chat/componente/payment_tile/payment_tile_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'chat_payment_widget.dart' show ChatPaymentWidget;
import 'package:flutter/material.dart';

class ChatPaymentModel extends FlutterFlowModel<ChatPaymentWidget> {
  ///  Local state fields for this component.

  String? isSelectedPayment;

  ///  State fields for stateful widgets in this component.

  // Model for PaymentTile.
  late PaymentTileModel paymentTileModel1;
  // Model for PaymentTile.
  late PaymentTileModel paymentTileModel2;
  // Model for Button.
  late Button17Model buttonModel;
  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  ProvidersRecord? provDocument;

  @override
  void initState(BuildContext context) {
    paymentTileModel1 = createModel(context, () => PaymentTileModel());
    paymentTileModel2 = createModel(context, () => PaymentTileModel());
    buttonModel = createModel(context, () => Button17Model());
  }

  @override
  void dispose() {
    paymentTileModel1.dispose();
    paymentTileModel2.dispose();
    buttonModel.dispose();
  }
}
