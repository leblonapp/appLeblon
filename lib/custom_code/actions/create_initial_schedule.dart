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

import 'package:cloud_firestore/cloud_firestore.dart';

Future createInitialSchedule(DocumentReference newProviderRef) async {
  final List<String> days = ['seg', 'ter', 'qua', 'qui', 'sex', 'sab', 'dom'];
  final List<String> names = [
    'Segunda-feira',
    'Terça-feira',
    'Quarta-feira',
    'Quinta-feira',
    'Sexta-feira',
    'Sábado',
    'Domingo'
  ];

  final batch = FirebaseFirestore.instance.batch();

  // 1. Criamos os 7 dias totalmente desativados e "zerados"
  // ... dentro do loop for da sua Custom Action
  for (int i = 0; i < 7; i++) {
    final docRef = newProviderRef.collection('weeklySchedule').doc(days[i]);
    batch.set(docRef, {
      'dayId': days[i],
      'dayName': names[i],
      'order': i + 1, // <--- ADICIONE ESTA LINHA (Segunda=1, Terça=2...)
      'isActive': false,
      'startTime': '',
      'endTime': '',
      // ... outros campos
    });
  }

  // 2. Marcamos no perfil do profissional que ele ainda não configurou a agenda
  batch.update(newProviderRef, {'isConfigured': false});

  await batch.commit();
}
// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
