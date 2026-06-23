import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/new_layout/orders/support_pages/know_more_comp/know_more_comp_widget.dart';
import 'package:flutter/material.dart';
import 'know_more_model.dart';
export 'know_more_model.dart';

class KnowMoreWidget extends StatefulWidget {
  const KnowMoreWidget({super.key});

  static String routeName = 'KnowMore';
  static String routePath = '/knowMore';

  @override
  State<KnowMoreWidget> createState() => _KnowMoreWidgetState();
}

class _KnowMoreWidgetState extends State<KnowMoreWidget> {
  late KnowMoreModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => KnowMoreModel());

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
        body: SafeArea(
          top: true,
          child: wrapWithModel(
            model: _model.knowMoreCompModel,
            updateCallback: () => safeSetState(() {}),
            child: KnowMoreCompWidget(),
          ),
        ),
      ),
    );
  }
}
