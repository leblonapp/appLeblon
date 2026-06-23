// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

List<DayScheduleStructStruct> generateEmptyWeeklyList() {
  List<String> days = ['seg', 'ter', 'qua', 'qui', 'sex', 'sab', 'dom'];
  List<String> names = [
    'Segunda-feira',
    'Terça-feira',
    'Quarta-feira',
    'Quinta-feira',
    'Sexta-feira',
    'Sábado',
    'Domingo'
  ];

  return List.generate(
      7,
      (index) => DayScheduleStructStruct(
            dayId: days[index],
            // Se você NÃO adicionou dayName no menu Data Types, comente a linha abaixo:
            dayName: names[index],
            isActive: index < 5, // Segunda a Sexta ativos por padrão
            startTime: '08:00',
            endTime: '18:00',
            lunchStart: '12:00',
            lunchEnd: '13:00',
            hasLunchBreak: true,
          ));
}
