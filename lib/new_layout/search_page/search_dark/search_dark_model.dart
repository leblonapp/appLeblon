import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'search_dark_widget.dart' show SearchDarkWidget;
import 'package:flutter/material.dart';

class SearchDarkModel extends FlutterFlowModel<SearchDarkWidget> {
  ///  Local state fields for this page.

  bool? isSearchingText = false;

  bool? isTyping = false;

  bool? hasCategory = false;

  String? categoryName = '';

  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
