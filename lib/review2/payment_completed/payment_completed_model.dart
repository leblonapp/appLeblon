import '/flutter_flow/flutter_flow_util.dart';
import '/review2/transaction_detail_row/transaction_detail_row_widget.dart';
import 'payment_completed_widget.dart' show PaymentCompletedWidget;
import 'package:flutter/material.dart';

class PaymentCompletedModel extends FlutterFlowModel<PaymentCompletedWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for TransactionDetailRow.
  late TransactionDetailRowModel transactionDetailRowModel1;
  // Model for TransactionDetailRow.
  late TransactionDetailRowModel transactionDetailRowModel2;
  // Model for TransactionDetailRow.
  late TransactionDetailRowModel transactionDetailRowModel3;
  // Model for TransactionDetailRow.
  late TransactionDetailRowModel transactionDetailRowModel4;

  @override
  void initState(BuildContext context) {
    transactionDetailRowModel1 =
        createModel(context, () => TransactionDetailRowModel());
    transactionDetailRowModel2 =
        createModel(context, () => TransactionDetailRowModel());
    transactionDetailRowModel3 =
        createModel(context, () => TransactionDetailRowModel());
    transactionDetailRowModel4 =
        createModel(context, () => TransactionDetailRowModel());
  }

  @override
  void dispose() {
    transactionDetailRowModel1.dispose();
    transactionDetailRowModel2.dispose();
    transactionDetailRowModel3.dispose();
    transactionDetailRowModel4.dispose();
  }
}
