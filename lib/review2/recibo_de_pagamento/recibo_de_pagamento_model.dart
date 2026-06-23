import '/flutter_flow/flutter_flow_util.dart';
import '/review2/button18/button18_widget.dart';
import '/review2/receipt_row/receipt_row_widget.dart';
import 'recibo_de_pagamento_widget.dart' show ReciboDePagamentoWidget;
import 'package:flutter/material.dart';

class ReciboDePagamentoModel extends FlutterFlowModel<ReciboDePagamentoWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for ReceiptRow.
  late ReceiptRowModel receiptRowModel1;
  // Model for ReceiptRow.
  late ReceiptRowModel receiptRowModel2;
  // Model for ReceiptRow.
  late ReceiptRowModel receiptRowModel3;
  // Model for ReceiptRow.
  late ReceiptRowModel receiptRowModel4;
  // Model for ReceiptRow.
  late ReceiptRowModel receiptRowModel5;
  // Model for Button.
  late Button18Model buttonModel1;
  // Model for Button.
  late Button18Model buttonModel2;

  @override
  void initState(BuildContext context) {
    receiptRowModel1 = createModel(context, () => ReceiptRowModel());
    receiptRowModel2 = createModel(context, () => ReceiptRowModel());
    receiptRowModel3 = createModel(context, () => ReceiptRowModel());
    receiptRowModel4 = createModel(context, () => ReceiptRowModel());
    receiptRowModel5 = createModel(context, () => ReceiptRowModel());
    buttonModel1 = createModel(context, () => Button18Model());
    buttonModel2 = createModel(context, () => Button18Model());
  }

  @override
  void dispose() {
    receiptRowModel1.dispose();
    receiptRowModel2.dispose();
    receiptRowModel3.dispose();
    receiptRowModel4.dispose();
    receiptRowModel5.dispose();
    buttonModel1.dispose();
    buttonModel2.dispose();
  }
}
