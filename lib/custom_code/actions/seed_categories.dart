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

import 'package:cloud_firestore/cloud_firestore.dart';

Future<void> seedCategories() async {
  final firestore = FirebaseFirestore.instance;

  final List<Map<String, dynamic>> categories = [
    {
      'id': 'barbearia',
      'name': 'Barbearia',
      'icon': 'content_cut',
      'defaultBookingType': 'fixo',
      'allowsInstant': false,
      'sortOrder': 1,
      'isActive': true,
    },
    {
      'id': 'eletricista',
      'name': 'Eletricista',
      'icon': 'electrical_services',
      'defaultBookingType': 'flexivel',
      'allowsInstant': true,
      'sortOrder': 2,
      'isActive': true,
    },
    {
      'id': 'encanador',
      'name': 'Encanador',
      'icon': 'plumbing',
      'defaultBookingType': 'flexivel',
      'allowsInstant': true,
      'sortOrder': 3,
      'isActive': true,
    },
    {
      'id': 'chaveiro',
      'name': 'Chaveiro',
      'icon': 'key',
      'defaultBookingType': 'imediato',
      'allowsInstant': true,
      'sortOrder': 4,
      'isActive': true,
    },
    {
      'id': 'ar_condicionado',
      'name': 'Ar-condicionado',
      'icon': 'ac_unit',
      'defaultBookingType': 'flexivel',
      'allowsInstant': false,
      'sortOrder': 5,
      'isActive': true,
    },
    {
      'id': 'faxina',
      'name': 'Faxina',
      'icon': 'cleaning_services',
      'defaultBookingType': 'flexivel',
      'allowsInstant': false,
      'sortOrder': 6,
      'isActive': true,
    },
    {
      'id': 'personal_trainer',
      'name': 'Personal Trainer',
      'icon': 'fitness_center',
      'defaultBookingType': 'fixo',
      'allowsInstant': false,
      'sortOrder': 7,
      'isActive': true,
    },
  ];

  for (final Map<String, dynamic> category in categories) {
    final String docId = category['id'] as String;

    await firestore.collection('categories').doc(docId).set({
      'name': category['name'],
      'icon': category['icon'],
      'defaultBookingType': category['defaultBookingType'],
      'allowsInstant': category['allowsInstant'],
      'sortOrder': category['sortOrder'],
      'isActive': category['isActive'],
    });
  }
}
