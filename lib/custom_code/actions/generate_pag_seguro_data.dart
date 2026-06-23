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

Future generatePagSeguroData() async {
  // 1. Obtém a referência da coleção 'paymentGateways' no Firestore
  CollectionReference paymentGatewaysRef =
      FirebaseFirestore.instance.collection('paymentGateways');

  // 2. Mapeia os campos exatamente como você estruturou na sua coleção
  final Map<String, dynamic> testGatewayData = {
    'name': 'pagseguro',
    'displayName': 'PagSeguro',
    'logoUrl': '',
    'isActive': false,
    'isTestMode': true,
    'testPublicKey': 'pub_test_' +
        DateTime.now()
            .millisecondsSinceEpoch
            .toString(), // Gera uma chave de teste fictícia com ID único
    'prodPublicKey': '',
    'supportedMethods': [
      'CREDIT_CARD',
      'PIX',
      'BOLETO'
    ], // Lista de strings padrão
    'feePct': 3.99,
    'currency': 'BRL',
    'createdAt': FieldValue
        .serverTimestamp(), // Usa o Timestamp oficial do servidor do Firebase
  };

  // 3. Salva o novo documento diretamente na tabela do Firestore
  await paymentGatewaysRef.add(testGatewayData);
}
// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
