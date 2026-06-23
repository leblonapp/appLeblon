import '/contatos/components/button4/button4_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'friend_row_add_widget.dart' show FriendRowAddWidget;
import 'package:flutter/material.dart';

class FriendRowAddModel extends FlutterFlowModel<FriendRowAddWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for Button.
  late Button4Model buttonModel;

  @override
  void initState(BuildContext context) {
    buttonModel = createModel(context, () => Button4Model());
  }

  @override
  void dispose() {
    buttonModel.dispose();
  }
}
