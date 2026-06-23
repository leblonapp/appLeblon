import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import '/flutter_flow/custom_functions.dart';
import '/flutter_flow/lat_lng.dart';
import '/flutter_flow/place.dart';
import '/flutter_flow/uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/auth/firebase_auth/auth_util.dart';

dynamic calcTotals(
  List<SelectedServiceStruct> selectedServices,
  String languageCode,
) {
  int totalPrice = 0;
  int totalDuration = 0;

  for (final item in selectedServices) {
    totalPrice += (item.price) as int;
    totalDuration += (item.durationMin);
  }

  final double finalPrice = totalPrice / 100;
  String formatted = '';

  // Verifica se o idioma é Português (pt, pt_BR, etc)
  if (languageCode.startsWith('pt')) {
    // Formato brasileiro: R$ 50,00
    formatted = 'R\$ ' + finalPrice.toStringAsFixed(2).replaceAll('.', ',');
  } else {
    // Formato internacional (Inglês/outros): $50.00
    formatted = '\$ ' + finalPrice.toStringAsFixed(2);
  }

  return '{"price":$totalPrice,"duration":$totalDuration,"formatted":"$formatted"}';
}
