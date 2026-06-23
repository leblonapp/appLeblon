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

Future gerarProvedoresTeste(List<String> categoriasIds) async {
  final List<String> uidsFixos = [
    '8KLYwODXpoMHvIo9ApprftkcnaD2',
    'FWf0sDysLeemeiIgJZTxqS3dz8X2',
    'FiyUxw22rUMlleO4Vvcw0j7bwAt1',
    'I6GxtKPkzzcRtOk1EzE5CMPhdAn1',
    'cm2a8fqN4nXjVsi39HGJBG4rHNz1',
    'nnyX3UXre6UTWRXXTjktsLJy5A83',
    'qL6Qqx8tzBhKjyvFenTxldoj2zw1',
  ];

  final List<Map<String, dynamic>> dadosProvedores = [
    {
      'uid': uidsFixos[0],
      'name': 'Roberto Silva',
      'email': 'roberto.silva@empresabr.com',
      'category': 'plumber',
      'city': 'São Paulo',
      'bio': 'Expert specialist in plumber services.',
      'serviceName': 'General Drain Cleaning',
      'servicePrice': 150.50,
      'serviceDuration': 60,
    },
    {
      'uid': uidsFixos[1],
      'name': 'Carlos Andrade',
      'email': 'carlos.andrade@empresabr.com',
      'category': 'electrician',
      'city': 'Rio de Janeiro',
      'bio': 'Expert specialist in electrician services.',
      'serviceName': 'Light Fixture Installation',
      'servicePrice': 180.50,
      'serviceDuration': 90,
    },
    {
      'uid': uidsFixos[2],
      'name': 'Ahmet Yilmaz',
      'email': 'ahmet.yilmaz@turkstyle.com',
      'category': 'barber',
      'city': 'Istanbul',
      'bio': 'Expert specialist in barber services.',
      'serviceName': 'Haircut & Beard Trim',
      'servicePrice': 80.50,
      'serviceDuration': 45,
    },
    {
      'uid': uidsFixos[3],
      'name': 'Mehmet Kaya',
      'email': 'mehmet.kaya@turkstyle.com',
      'category': 'aircon',
      'city': 'Ankara',
      'bio': 'Expert specialist in aircon services.',
      'serviceName': 'AC Deep Cleaning',
      'servicePrice': 120.50,
      'serviceDuration': 60,
    },
    {
      'uid': uidsFixos[4],
      'name': 'Youssef Al-Mansoori',
      'email': 'youssef.mansoor@arabianservices.com',
      'category': 'cleaning',
      'city': 'Dubai Marina',
      'bio': 'Expert specialist in cleaning services.',
      'serviceName': 'Full Home Deep Cleaning',
      'servicePrice': 250.50,
      'serviceDuration': 180,
    },
    {
      'uid': uidsFixos[5],
      'name': 'Tareq Haddad',
      'email': 'tareq.haddad@arabianservices.com',
      'category': 'locksmith',
      'city': 'Abu Dhabi',
      'bio': 'Expert specialist in locksmith services.',
      'serviceName': 'Emergency Door Unlocking',
      'servicePrice': 200.50,
      'serviceDuration': 40,
    },
    {
      'uid': uidsFixos[6],
      'name': 'Amir Khan',
      'email': 'amir.khan@arabianservices.com',
      'category': 'personal',
      'city': 'Riyadh',
      'bio': 'Expert specialist in personal services.',
      'serviceName': '1-on-1 Personal Training Session',
      'servicePrice': 150.50,
      'serviceDuration': 60,
    },
  ];

  // Modificado aqui para incluir o dayId que você usa como ID de documento
  final List<Map<String, dynamic>> diasSemanaPadrao = [
    {'dayId': 'seg', 'order': 1, 'dayName': 'Segunda-feira'},
    {'dayId': 'ter', 'order': 2, 'dayName': 'Terça-feira'},
    {'dayId': 'qua', 'order': 3, 'dayName': 'Quarta-feira'},
    {'dayId': 'qui', 'order': 4, 'dayName': 'Quinta-feira'},
    {'dayId': 'sex', 'order': 5, 'dayName': 'Sexta-feira'},
    {'dayId': 'sab', 'order': 6, 'dayName': 'Sábado'},
    {'dayId': 'dom', 'order': 7, 'dayName': 'Domingo'},
  ];

  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  for (var prod in dadosProvedores) {
    try {
      String uid = prod['uid'];

      // 1. Salva na coleção 'users'
      await firestore.collection('users').doc(uid).set({
        'activeRole': 'client',
        'createdAt': FieldValue.serverTimestamp(),
        'created_time': FieldValue.serverTimestamp(),
        'display_name': prod['name'],
        'email': prod['email'],
        'isActive': true,
        'isVerified': false,
        'roles': ['client', 'provider'],
        'uid': uid,
      }, SetOptions(merge: true));

      // 2. Salva na coleção 'providers' com todos os campos do schema
      final DocumentReference providerRef =
          firestore.collection('providers').doc(uid);

      await providerRef.set({
        'balance': 0,
        'bio': prod['bio'],
        'city': prod['city'],
        'createdAt': FieldValue.serverTimestamp(),
        'displayName': prod['name'],
        'isConfigured': true,
        'isOnline': true,
        'isVerified': true,
        'rating': 5.0,
        'ratingCount': 1,
        'ratingSum': 5,
        'totalBookings': 0,
        'acceptanceRate': 1.0,
        'categoryId': prod['category'],
        'secondaryCategories': [],
        'bookingType': 'online',
        'serviceRadius': 10,
      }, SetOptions(merge: true));

      // 3. Cria os 7 dias da agenda em 'weeklySchedule' usando 'seg', 'ter', etc.
      for (var dia in diasSemanaPadrao) {
        bool isDomingo = dia['order'] == 7;
        String docId =
            dia['dayId']; // <--- Pega o ID encurtado ('seg', 'ter'...)

        await providerRef
            .collection('weeklySchedule')
            .doc(docId) // <--- Substituído 'day_${dia['order']}' por docId
            .set({
          'dayId': docId,
          'order': dia['order'],
          'dayName': dia['dayName'],
          'startTime': '09:00',
          'endTime': '18:00',
          'lunchStart': '12:00',
          'lunchEnd': '13:30',
          'hasLunchBreak': true,
          'isActive': !isDomingo,
          'minNoticeHours': 30,
        }, SetOptions(merge: true));
      }

      // 4. Cria o serviço com os campos corretos do schema
      final double servicePrice = prod['servicePrice'] * 1.0;

      await providerRef.collection('services').add({
        'name': prod['serviceName'] as String,
        'description': prod['bio'] as String,
        'categoryId': prod['category'] as String,
        'price': servicePrice, // Mantendo o preço puro como double
        'priceType': 'fixed', // Geralmente priceType guarda o tipo (fixo/hora)
        'durationMin': prod['serviceDuration'] as int,
        'locationType': 'online',
        'isActive': true,
        'sortOrder': 1,
        'createdAt': FieldValue.serverTimestamp(),
      });

      print('✅ Estrutura criada para: ${prod['name']}');
    } catch (e) {
      print('❌ Erro ao processar ${prod['name']}: $e');
    }
  }
}
