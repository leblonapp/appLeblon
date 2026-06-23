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

List<String>? generateSlots(
  String scheduleStart,
  String scheduleEnd,
  String lunchStart,
  String lunchEnd,
  int totalDuration,
  List<String> bookedSlots,
) {
  DateTime parse(String t) {
    final p = t.split(':');
    return DateTime(2000, 1, 1, int.parse(p[0]), int.parse(p[1]));
  }

  // Helper para formatar DateTime de volta para "HH:mm"
  String fmt(DateTime d) =>
      '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';

  final slots = <String>[];
  var cur = parse(scheduleStart);
  final end = parse(scheduleEnd);
  final lS = parse(lunchStart);
  final lE = parse(lunchEnd);

  while (true) {
    // Define o fim do slot atual baseado na duração do serviço
    final slotEnd = cur.add(Duration(minutes: totalDuration));

    // Se o slot ultrapassar o horário de fechamento, encerra o loop
    if (slotEnd.isAfter(end)) break;

    // Verifica se o slot atual conflita com o horário de almoço
    final overlapsLunch = cur.isBefore(lE) && slotEnd.isAfter(lS);

    // Verifica se o slot atual conflita com algum agendamento existente ("HH:mm|duration")
    final isBooked = bookedSlots.any((bookedItem) {
      if (!bookedItem.contains('|')) {
        // Fallback caso a string não tenha o pipe: comparação simples
        return bookedItem == fmt(cur);
      }

      final parts = bookedItem.split('|');
      final bookedStart = parse(parts[0]);
      final bookedDur = int.parse(parts[1]);
      final bookedEnd = bookedStart.add(Duration(minutes: bookedDur));

      // Lógica de intersecção: o novo slot começa antes do fim do agendado
      // E termina depois do início do agendado.
      return cur.isBefore(bookedEnd) && slotEnd.isAfter(bookedStart);
    });

    // Se não houver conflito com almoço nem com agendamentos, adiciona à lista
    if (!overlapsLunch && !isBooked) {
      slots.add(fmt(cur));
    }

    // Avança o cursor (ex: de 30 em 30 min) para oferecer o próximo horário possível
    cur = cur.add(const Duration(minutes: 30));
  }

  return slots;
}
