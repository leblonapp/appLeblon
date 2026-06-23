import '/auth/steps/provider/button8/button8_widget.dart';
import '/auth/steps/provider/category_selection_card/category_selection_card_widget.dart';
import '/auth/steps/provider/status_stepper/status_stepper_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'provider_reg_step2_category_widget.dart'
    show ProviderRegStep2CategoryWidget;
import 'package:flutter/material.dart';

class ProviderRegStep2CategoryModel
    extends FlutterFlowModel<ProviderRegStep2CategoryWidget> {
  ///  Local state fields for this page.

  String? selectedCategory;

  bool isLoading = false;

  ///  State fields for stateful widgets in this page.

  // Model for StatusStepper.
  late StatusStepperModel statusStepperModel;
  // Model for CategorySelectionCard.
  late CategorySelectionCardModel categorySelectionCardModel1;
  // Model for CategorySelectionCard.
  late CategorySelectionCardModel categorySelectionCardModel2;
  // Model for CategorySelectionCard.
  late CategorySelectionCardModel categorySelectionCardModel3;
  // Model for CategorySelectionCard.
  late CategorySelectionCardModel categorySelectionCardModel4;
  // Model for Button.
  late Button8Model buttonModel;

  @override
  void initState(BuildContext context) {
    statusStepperModel = createModel(context, () => StatusStepperModel());
    categorySelectionCardModel1 =
        createModel(context, () => CategorySelectionCardModel());
    categorySelectionCardModel2 =
        createModel(context, () => CategorySelectionCardModel());
    categorySelectionCardModel3 =
        createModel(context, () => CategorySelectionCardModel());
    categorySelectionCardModel4 =
        createModel(context, () => CategorySelectionCardModel());
    buttonModel = createModel(context, () => Button8Model());
  }

  @override
  void dispose() {
    statusStepperModel.dispose();
    categorySelectionCardModel1.dispose();
    categorySelectionCardModel2.dispose();
    categorySelectionCardModel3.dispose();
    categorySelectionCardModel4.dispose();
    buttonModel.dispose();
  }
}
