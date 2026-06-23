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

String? calcEndTime(
  String startTime,
  int durationMin,
) {
  final parts = startTime.split(':');
  final hour = int.parse(parts[0]);
  final minute = int.parse(parts[1]);

  final base = DateTime(2000, 1, 1, hour, minute);
  final end = base.add(Duration(minutes: durationMin));

  final h = end.hour.toString().padLeft(2, '0');
  final m = end.minute.toString().padLeft(2, '0');

  return '$h:$m';
}
