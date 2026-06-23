import '/chat/componente/chat_bottom_sheet_details/chat_bottom_sheet_details_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'chat_bottom_sheet_de_detalhes_widget.dart'
    show ChatBottomSheetDeDetalhesWidget;
import 'package:flutter/material.dart';

class ChatBottomSheetDeDetalhesModel
    extends FlutterFlowModel<ChatBottomSheetDeDetalhesWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for ChatBottomSheetDetails component.
  late ChatBottomSheetDetailsModel chatBottomSheetDetailsModel;

  @override
  void initState(BuildContext context) {
    chatBottomSheetDetailsModel =
        createModel(context, () => ChatBottomSheetDetailsModel());
  }

  @override
  void dispose() {
    chatBottomSheetDetailsModel.dispose();
  }
}
