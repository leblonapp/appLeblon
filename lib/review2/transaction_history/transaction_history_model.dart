import '/flutter_flow/flutter_flow_util.dart';
import '/review2/text_field11/text_field11_widget.dart';
import 'transaction_history_widget.dart' show TransactionHistoryWidget;
import 'package:flutter/material.dart';

class TransactionHistoryModel
    extends FlutterFlowModel<TransactionHistoryWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for TextField.
  late TextField11Model textFieldModel;

  @override
  void initState(BuildContext context) {
    textFieldModel = createModel(context, () => TextField11Model());
  }

  @override
  void dispose() {
    textFieldModel.dispose();
  }
}
