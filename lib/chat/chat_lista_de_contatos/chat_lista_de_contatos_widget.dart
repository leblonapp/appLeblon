import '/chat/componente/chat_list_item/chat_list_item_widget.dart';
import '/chat/componente/text_field3/text_field3_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'chat_lista_de_contatos_model.dart';
export 'chat_lista_de_contatos_model.dart';

class ChatListaDeContatosWidget extends StatefulWidget {
  const ChatListaDeContatosWidget({super.key});

  static String routeName = 'ChatListaDeContatos';
  static String routePath = '/chatListaDeContatos';

  @override
  State<ChatListaDeContatosWidget> createState() =>
      _ChatListaDeContatosWidgetState();
}

class _ChatListaDeContatosWidgetState extends State<ChatListaDeContatosWidget> {
  late ChatListaDeContatosModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ChatListaDeContatosModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        resizeToAvoidBottomInset: false,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: SafeArea(
          top: true,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                child: Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(24.0, 24.0, 24.0, 16.0),
                  child: Container(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          FFLocalizations.of(context).getText(
                            'iswgaw7p' /* Mensagens */,
                          ),
                          style: FlutterFlowTheme.of(context)
                              .headlineMedium
                              .override(
                                font: GoogleFonts.plusJakartaSans(
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .headlineMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .headlineMedium
                                      .fontStyle,
                                ),
                                color: FlutterFlowTheme.of(context).primaryText,
                                letterSpacing: 0.0,
                                fontWeight: FlutterFlowTheme.of(context)
                                    .headlineMedium
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .headlineMedium
                                    .fontStyle,
                                lineHeight: 1.2,
                              ),
                        ),
                        wrapWithModel(
                          model: _model.textFieldModel,
                          updateCallback: () => safeSetState(() {}),
                          child: TextField3Widget(
                            label: '',
                            labelPresent: false,
                            helper: '',
                            helperPresent: false,
                            hint: 'Buscar conversas...',
                            value: '',
                            leadingIcon: Icon(
                              Icons.search_rounded,
                              color: FlutterFlowTheme.of(context).primaryText,
                              size: 16.0,
                            ),
                            leadingIconPresent: true,
                            trailingIconPresent: false,
                            variant: 'filled',
                            error: false,
                          ),
                        ),
                      ].divide(SizedBox(height: 16.0)),
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: 1,
                child: Container(
                  child: SingleChildScrollView(
                    primary: false,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 0.0, 24.0),
                          child: Container(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                wrapWithModel(
                                  model: _model.chatListItemModel1,
                                  updateCallback: () => safeSetState(() {}),
                                  child: ChatListItemWidget(
                                    initials: 'RN',
                                    message: 'Obrigado pela preferência!',
                                    name: 'Ricardo Nunes',
                                    property: 'Sítio Recanto Verde',
                                    time: 'Segunda',
                                    isRead: true,
                                  ),
                                ),
                                wrapWithModel(
                                  model: _model.chatListItemModel2,
                                  updateCallback: () => safeSetState(() {}),
                                  child: ChatListItemWidget(
                                    initials: 'MO',
                                    message:
                                        'Temos Wi-Fi de alta velocidade disponível.',
                                    name: 'Maria Oliveira',
                                    property: 'Loft Industrial Centro',
                                    time: '05 Mai',
                                    isRead: true,
                                  ),
                                ),
                                wrapWithModel(
                                  model: _model.chatListItemModel3,
                                  updateCallback: () => safeSetState(() {}),
                                  child: ChatListItemWidget(
                                    initials: 'PL',
                                    message:
                                        'Vou verificar a disponibilidade das datas.',
                                    name: 'Pedro Lima',
                                    property: 'Casa de Campo Luxo',
                                    time: '02 Mai',
                                    isRead: false,
                                  ),
                                ),
                                wrapWithModel(
                                  model: _model.chatListItemModel4,
                                  updateCallback: () => safeSetState(() {}),
                                  child: ChatListItemWidget(
                                    initials: 'JF',
                                    message: 'Seja bem-vindo!',
                                    name: 'Juliana Ferraz',
                                    property: 'Studio Moderno',
                                    time: '28 Abr',
                                    isRead: true,
                                  ),
                                ),
                                wrapWithModel(
                                  model: _model.chatListItemModel5,
                                  updateCallback: () => safeSetState(() {}),
                                  child: ChatListItemWidget(
                                    initials: 'MS',
                                    message:
                                        'A reserva foi cancelada conforme solicitado.',
                                    name: 'Marcos Souza',
                                    property: 'Pousada Beira Rio',
                                    time: '25 Abr',
                                    isRead: true,
                                  ),
                                ),
                                wrapWithModel(
                                  model: _model.chatListItemModel6,
                                  updateCallback: () => safeSetState(() {}),
                                  child: ChatListItemWidget(
                                    initials: 'FD',
                                    message:
                                        'Qualquer dúvida estou à disposição.',
                                    name: 'Fernanda Dias',
                                    property: 'Bangalô Tropical',
                                    time: '20 Abr',
                                    isRead: true,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
