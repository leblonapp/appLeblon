import '/flutter_flow/flutter_flow_util.dart';
import '/provider_settings/profile_main/compononts/switch_component2/switch_component2_widget.dart';
import 'day_schedule_row_widget.dart' show DayScheduleRowWidget;
import 'package:flutter/material.dart';

class DayScheduleRowModel extends FlutterFlowModel<DayScheduleRowWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for SwitchComponent.
  late SwitchComponent2Model switchComponentModel;

  @override
  void initState(BuildContext context) {
    switchComponentModel = createModel(context, () => SwitchComponent2Model());
  }

  @override
  void dispose() {
    switchComponentModel.dispose();
  }
}
