import '/chat/button17/button17_widget.dart';
import '/chat/componente/payment_tile/payment_tile_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'processando_pagamento_widget.dart' show ProcessandoPagamentoWidget;
import 'package:flutter/material.dart';

class ProcessandoPagamentoModel
    extends FlutterFlowModel<ProcessandoPagamentoWidget> {
  ///  Local state fields for this page.

  String? isSelectedPayment = '';

  ///  State fields for stateful widgets in this page.

  // Model for PaymentTile.
  late PaymentTileModel paymentTileModel1;
  // Model for PaymentTile.
  late PaymentTileModel paymentTileModel2;
  // Model for Button.
  late Button17Model buttonModel1;
  // Model for Button.
  late Button17Model buttonModel2;

  @override
  void initState(BuildContext context) {
    paymentTileModel1 = createModel(context, () => PaymentTileModel());
    paymentTileModel2 = createModel(context, () => PaymentTileModel());
    buttonModel1 = createModel(context, () => Button17Model());
    buttonModel2 = createModel(context, () => Button17Model());
  }

  @override
  void dispose() {
    paymentTileModel1.dispose();
    paymentTileModel2.dispose();
    buttonModel1.dispose();
    buttonModel2.dispose();
  }
}
