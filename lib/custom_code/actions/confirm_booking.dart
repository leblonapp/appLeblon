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

import '/flutter_flow/custom_functions.dart' as functions;

Future<ConfirmBookingResultStruct> confirmBooking(
  DocumentReference? providerRef,
  String? providerName,
  String? clientId,
  String? clientName,
  String? scheduledDate,
  String? scheduledTime,
  List<ServiceCardStruct>? serviceList,
) async {
  try {
    if (providerRef == null ||
        clientId == null ||
        serviceList == null ||
        serviceList.isEmpty) {
      return ConfirmBookingResultStruct(
        success: false,
        errorMessage: 'Dados incompletos para agendar.',
      );
    }

    // 1. Calcula totais com a Custom Function pura
    final totals = functions.calculateBookingTotals(serviceList);

    // 2. Cria o booking
    final bookingReference = BookingsRecord.collection.doc();
    await bookingReference.set(createBookingsRecordData(
      bookingType: BookingType.fixed.name,
      clientId: clientId,
      providerId: providerRef.id,
      clientName: clientName,
      providerName: providerName,
      status: 'Pendente',
      createdAt: getCurrentTimestamp,
      scheduledDate: scheduledDate,
      scheduledTime: scheduledTime,
      totalDurationMin: totals?.totalDurationMin,
      totalPrice: totals?.totalPrice,
      providersRef: providerRef,
    ));

    // 3. Cria os items do booking
    for (final item in serviceList) {
      await BookingItemsRecord.createDoc(bookingReference).set(
        createBookingItemsRecordData(
          serviceId: item.serviceId,
          serviceName: item.name,
          price: item.price,
          durationMin: item.durationMin,
          locationType: 'in_person',
          addedAt: getCurrentTimestamp,
        ),
      );
    }

    // 4. Cria a chat room
    final chatRoomReference = ChatRoomsRecord.collection.doc();
    await chatRoomReference.set(createChatRoomsRecordData(
      bookingId: bookingReference.id,
      bookingRef: bookingReference,
      clientId: clientId,
      clientName: clientName,
      providerId: providerRef.id,
      providerName: providerName,
      lastMessage: 'Serviço agendado, aguardando confirmação do profissional!',
      lastMessageType: 'system',
      lastSenderId: 'system',
      unreadClient: 1,
      unreadProvider: 0,
      status: 'active',
      createdAt: getCurrentTimestamp,
      updatedAt: getCurrentTimestamp,
    ));

    // 5. Atualiza o booking com o chatRoomId
    await bookingReference.update(createBookingsRecordData(
      chatRoomId: chatRoomReference.id,
      hasChatRoom: true,
    ));

    // 6. Cria mensagens iniciais
    await ChatMessagesRecord.createDoc(chatRoomReference).set(
      createChatMessagesRecordData(
        senderId: 'system',
        senderName: 'Leblon',
        type: 'text',
        text: 'Serviço confirmado! Agora vocês podem conversar. 🎉',
        isRead: false,
        createdAt: getCurrentTimestamp,
      ),
    );

    await ChatMessagesRecord.createDoc(chatRoomReference).set(
      createChatMessagesRecordData(
        senderId: 'system',
        senderName: 'Leblon',
        type: 'proposal',
        text: 'Serviço agendado! Aguardando confirmação do profissional.',
        isRead: false,
        createdAt: getCurrentTimestamp,
      ),
    );

    return ConfirmBookingResultStruct(
      success: true,
      bookingRef: bookingReference,
      chatRoomId: chatRoomReference.id,
    );
  } catch (e) {
    return ConfirmBookingResultStruct(
      success: false,
      errorMessage: 'Erro ao confirmar agendamento: $e',
    );
  }
}
// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the `</>` button on the right!
