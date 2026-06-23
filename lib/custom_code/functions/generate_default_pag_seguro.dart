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

dynamic generateDefaultPagSeguro() {
  final Map<String, dynamic> pagSeguroData = {
    'name': 'pagseguro',
    'displayName': 'PagSeguro',
    'logoUrl': '',
    'isActive': false,
    'isTestMode': true,
    'testPublicKey': '',
    'prodPublicKey': '',
    'supportedMethods': ['CREDIT_CARD', 'BOLETO', 'PIX'], // Exemplo de lista
    'feePct': 3.99,
    'currency': 'BRL',
    'createdAt': DateTime.now().millisecondsSinceEpoch, // Timestamp atual
  };

  return pagSeguroData;
}
