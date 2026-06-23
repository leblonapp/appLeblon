import '/flutter_flow/flutter_flow_util.dart';
import '/orders/componente/stat_item/stat_item_widget.dart';
import '/index.dart';
import 'professional_profile_widget.dart' show ProfessionalProfileWidget;
import 'package:flutter/material.dart';

class ProfessionalProfileModel
    extends FlutterFlowModel<ProfessionalProfileWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for StatItem.
  late StatItemModel statItemModel1;
  // Model for StatItem.
  late StatItemModel statItemModel2;
  // Model for StatItem.
  late StatItemModel statItemModel3;

  @override
  void initState(BuildContext context) {
    statItemModel1 = createModel(context, () => StatItemModel());
    statItemModel2 = createModel(context, () => StatItemModel());
    statItemModel3 = createModel(context, () => StatItemModel());
  }

  @override
  void dispose() {
    statItemModel1.dispose();
    statItemModel2.dispose();
    statItemModel3.dispose();
  }
}
