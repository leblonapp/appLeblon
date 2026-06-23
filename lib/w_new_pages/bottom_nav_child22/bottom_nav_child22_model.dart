import '/flutter_flow/flutter_flow_util.dart';
import '/w_new_pages/nav_item2/nav_item2_widget.dart';
import 'bottom_nav_child22_widget.dart' show BottomNavChild22Widget;
import 'package:flutter/material.dart';

class BottomNavChild22Model extends FlutterFlowModel<BottomNavChild22Widget> {
  ///  State fields for stateful widgets in this component.

  // Model for NavItem.
  late NavItem2Model navItemModel1;
  // Model for NavItem.
  late NavItem2Model navItemModel2;
  // Model for NavItem.
  late NavItem2Model navItemModel3;
  // Model for NavItem.
  late NavItem2Model navItemModel4;
  // Model for NavItem.
  late NavItem2Model navItemModel5;

  @override
  void initState(BuildContext context) {
    navItemModel1 = createModel(context, () => NavItem2Model());
    navItemModel2 = createModel(context, () => NavItem2Model());
    navItemModel3 = createModel(context, () => NavItem2Model());
    navItemModel4 = createModel(context, () => NavItem2Model());
    navItemModel5 = createModel(context, () => NavItem2Model());
  }

  @override
  void dispose() {
    navItemModel1.dispose();
    navItemModel2.dispose();
    navItemModel3.dispose();
    navItemModel4.dispose();
    navItemModel5.dispose();
  }
}
