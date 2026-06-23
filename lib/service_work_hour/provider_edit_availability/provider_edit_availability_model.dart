import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/service_work_hour/components/button11/button11_widget.dart';
import 'provider_edit_availability_widget.dart'
    show ProviderEditAvailabilityWidget;
import 'package:flutter/material.dart';

class ProviderEditAvailabilityModel
    extends FlutterFlowModel<ProviderEditAvailabilityWidget> {
  ///  Local state fields for this page.

  List<DayScheduleStructStruct> weeklyList = [];
  void addToWeeklyList(DayScheduleStructStruct item) => weeklyList.add(item);
  void removeFromWeeklyList(DayScheduleStructStruct item) =>
      weeklyList.remove(item);
  void removeAtIndexFromWeeklyList(int index) => weeklyList.removeAt(index);
  void insertAtIndexInWeeklyList(int index, DayScheduleStructStruct item) =>
      weeklyList.insert(index, item);
  void updateWeeklyListAtIndex(
          int index, Function(DayScheduleStructStruct) updateFn) =>
      weeklyList[index] = updateFn(weeklyList[index]);

  ///  State fields for stateful widgets in this page.

  // Model for Button.
  late Button11Model buttonModel;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  WeeklyScheduleRecord? daySche;

  @override
  void initState(BuildContext context) {
    buttonModel = createModel(context, () => Button11Model());
  }

  @override
  void dispose() {
    buttonModel.dispose();
  }
}
