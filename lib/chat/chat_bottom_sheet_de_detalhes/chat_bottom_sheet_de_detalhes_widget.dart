import '/chat/componente/chat_bottom_sheet_details/chat_bottom_sheet_details_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'chat_bottom_sheet_de_detalhes_model.dart';
export 'chat_bottom_sheet_de_detalhes_model.dart';

class ChatBottomSheetDeDetalhesWidget extends StatefulWidget {
  const ChatBottomSheetDeDetalhesWidget({
    super.key,
    required this.bookReference,
  });

  final DocumentReference? bookReference;

  static String routeName = 'ChatBottomSheetDeDetalhes';
  static String routePath = '/chatBottomSheetDeDetalhes';

  @override
  State<ChatBottomSheetDeDetalhesWidget> createState() =>
      _ChatBottomSheetDeDetalhesWidgetState();
}

class _ChatBottomSheetDeDetalhesWidgetState
    extends State<ChatBottomSheetDeDetalhesWidget> {
  late ChatBottomSheetDeDetalhesModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ChatBottomSheetDeDetalhesModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: wrapWithModel(
          model: _model.chatBottomSheetDetailsModel,
          updateCallback: () => safeSetState(() {}),
          child: ChatBottomSheetDetailsWidget(
            bookRef: widget.bookReference!,
          ),
        ),
      ),
    );
  }
}
