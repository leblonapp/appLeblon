import '/flutter_flow/flutter_flow_util.dart';
import '/new_layout/home/components/category_item2/category_item2_widget.dart';
import '/index.dart';
import 'home_dashboard_widget.dart' show HomeDashboardWidget;
import 'package:flutter/material.dart';

class HomeDashboardModel extends FlutterFlowModel<HomeDashboardWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for CategoryItem.
  late CategoryItem2Model categoryItemModel1;
  // Model for CategoryItem.
  late CategoryItem2Model categoryItemModel2;
  // Model for CategoryItem.
  late CategoryItem2Model categoryItemModel3;
  // Model for CategoryItem.
  late CategoryItem2Model categoryItemModel4;
  // Model for CategoryItem.
  late CategoryItem2Model categoryItemModel5;
  // Model for CategoryItem.
  late CategoryItem2Model categoryItemModel6;
  // Model for CategoryItem.
  late CategoryItem2Model categoryItemModel7;
  // Model for CategoryItem.
  late CategoryItem2Model categoryItemModel8;

  @override
  void initState(BuildContext context) {
    categoryItemModel1 = createModel(context, () => CategoryItem2Model());
    categoryItemModel2 = createModel(context, () => CategoryItem2Model());
    categoryItemModel3 = createModel(context, () => CategoryItem2Model());
    categoryItemModel4 = createModel(context, () => CategoryItem2Model());
    categoryItemModel5 = createModel(context, () => CategoryItem2Model());
    categoryItemModel6 = createModel(context, () => CategoryItem2Model());
    categoryItemModel7 = createModel(context, () => CategoryItem2Model());
    categoryItemModel8 = createModel(context, () => CategoryItem2Model());
  }

  @override
  void dispose() {
    categoryItemModel1.dispose();
    categoryItemModel2.dispose();
    categoryItemModel3.dispose();
    categoryItemModel4.dispose();
    categoryItemModel5.dispose();
    categoryItemModel6.dispose();
    categoryItemModel7.dispose();
    categoryItemModel8.dispose();
  }
}
