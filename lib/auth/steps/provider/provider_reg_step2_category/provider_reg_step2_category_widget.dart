import '/auth/steps/provider/button8/button8_widget.dart';
import '/auth/steps/provider/category_selection_card/category_selection_card_widget.dart';
import '/auth/steps/provider/status_stepper/status_stepper_widget.dart';
import '/backend/schema/enums/enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'provider_reg_step2_category_model.dart';
export 'provider_reg_step2_category_model.dart';

class ProviderRegStep2CategoryWidget extends StatefulWidget {
  const ProviderRegStep2CategoryWidget({
    super.key,
    this.companyName,
    required this.userName,
  });

  final String? companyName;
  final String? userName;

  static String routeName = 'ProviderRegStep2Category';
  static String routePath = '/providerRegStep2Category';

  @override
  State<ProviderRegStep2CategoryWidget> createState() =>
      _ProviderRegStep2CategoryWidgetState();
}

class _ProviderRegStep2CategoryWidgetState
    extends State<ProviderRegStep2CategoryWidget> {
  late ProviderRegStep2CategoryModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ProviderRegStep2CategoryModel());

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
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: SafeArea(
          child: Container(
            decoration: BoxDecoration(),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(24.0, 16.0, 24.0, 16.0),
                    child: Container(
                      child: Container(
                        alignment: AlignmentDirectional(-1.0, 0.0),
                        child: FlutterFlowIconButton(
                          borderRadius: 8.0,
                          buttonSize: 40.0,
                          fillColor: Colors.transparent,
                          icon: Icon(
                            Icons.arrow_back_rounded,
                            color: FlutterFlowTheme.of(context).primaryText,
                            size: 24.0,
                          ),
                          onPressed: () {
                            print('IconButton pressed ...');
                          },
                        ),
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
                                24.0, 0.0, 24.0, 0.0),
                            child: Container(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      wrapWithModel(
                                        model: _model.statusStepperModel,
                                        updateCallback: () =>
                                            safeSetState(() {}),
                                        child: StatusStepperWidget(
                                          step: '1',
                                        ),
                                      ),
                                      Text(
                                        FFLocalizations.of(context).getText(
                                          'k40b6mg8' /* Em qual categoria sua empresa ... */,
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .headlineMedium
                                            .override(
                                              font: GoogleFonts.plusJakartaSans(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .headlineMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .headlineMedium
                                                        .fontStyle,
                                              ),
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .headlineMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .headlineMedium
                                                      .fontStyle,
                                              lineHeight: 1.2,
                                            ),
                                      ),
                                    ].divide(SizedBox(height: 16.0)),
                                  ),
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      InkWell(
                                        splashColor: Colors.transparent,
                                        focusColor: Colors.transparent,
                                        hoverColor: Colors.transparent,
                                        highlightColor: Colors.transparent,
                                        onTap: () async {
                                          _model.selectedCategory =
                                              CategoriesID.barbeiro.name;
                                          safeSetState(() {});
                                        },
                                        child: wrapWithModel(
                                          model: _model
                                              .categorySelectionCardModel1,
                                          updateCallback: () =>
                                              safeSetState(() {}),
                                          child: CategorySelectionCardWidget(
                                            description: '',
                                            icon: Icon(
                                              Icons.content_cut_rounded,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primary,
                                              size: 28.0,
                                            ),
                                            label: 'Barbeiro',
                                            selected: _model.selectedCategory ==
                                                CategoriesID.barbeiro.name,
                                          ),
                                        ),
                                      ),
                                      InkWell(
                                        splashColor: Colors.transparent,
                                        focusColor: Colors.transparent,
                                        hoverColor: Colors.transparent,
                                        highlightColor: Colors.transparent,
                                        onTap: () async {
                                          _model.selectedCategory =
                                              CategoriesID.eletricista.name;
                                          safeSetState(() {});
                                        },
                                        child: wrapWithModel(
                                          model: _model
                                              .categorySelectionCardModel2,
                                          updateCallback: () =>
                                              safeSetState(() {}),
                                          child: CategorySelectionCardWidget(
                                            description: '',
                                            icon: Icon(
                                              Icons.medical_services_rounded,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryText,
                                              size: 28.0,
                                            ),
                                            label: 'Eletricista',
                                            selected: _model.selectedCategory ==
                                                CategoriesID.eletricista.name,
                                          ),
                                        ),
                                      ),
                                      InkWell(
                                        splashColor: Colors.transparent,
                                        focusColor: Colors.transparent,
                                        hoverColor: Colors.transparent,
                                        highlightColor: Colors.transparent,
                                        onTap: () async {
                                          _model.selectedCategory =
                                              CategoriesID.encanador.name;
                                          safeSetState(() {});
                                        },
                                        child: wrapWithModel(
                                          model: _model
                                              .categorySelectionCardModel3,
                                          updateCallback: () =>
                                              safeSetState(() {}),
                                          child: CategorySelectionCardWidget(
                                            description:
                                                'Eletricistas, encanadores e reformas',
                                            icon: Icon(
                                              Icons.home_repair_service_rounded,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryText,
                                              size: 28.0,
                                            ),
                                            label: 'Encanador',
                                            selected: CategoriesID.encanador ==
                                                CategoriesID.barbeiro,
                                          ),
                                        ),
                                      ),
                                      InkWell(
                                        splashColor: Colors.transparent,
                                        focusColor: Colors.transparent,
                                        hoverColor: Colors.transparent,
                                        highlightColor: Colors.transparent,
                                        onTap: () async {
                                          _model.selectedCategory =
                                              CategoriesID.outros.name;
                                          safeSetState(() {});
                                        },
                                        child: wrapWithModel(
                                          model: _model
                                              .categorySelectionCardModel4,
                                          updateCallback: () =>
                                              safeSetState(() {}),
                                          child: CategorySelectionCardWidget(
                                            description:
                                                'Consultoria, aulas e diversos',
                                            icon: Icon(
                                              Icons.more_horiz_rounded,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryText,
                                              size: 28.0,
                                            ),
                                            label: 'Outros Serviços',
                                            selected: _model.selectedCategory ==
                                                CategoriesID.outros.name,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ].divide(SizedBox(height: 32.0)),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).primaryBackground,
                    shape: BoxShape.rectangle,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: EdgeInsets.all(24.0),
                        child: Container(
                          child: InkWell(
                            splashColor: Colors.transparent,
                            focusColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            onTap: () async {
                              _model.isLoading = true;
                              safeSetState(() {});

                              context.pushNamed(
                                ProviderRegStep3LocationWidget.routeName,
                                queryParameters: {
                                  'companyName': serializeParam(
                                    widget.companyName,
                                    ParamType.String,
                                  ),
                                  'categorie': serializeParam(
                                    _model.selectedCategory,
                                    ParamType.String,
                                  ),
                                }.withoutNulls,
                              );

                              _model.isLoading = false;
                              safeSetState(() {});
                            },
                            child: wrapWithModel(
                              model: _model.buttonModel,
                              updateCallback: () => safeSetState(() {}),
                              child: Button8Widget(
                                content: 'Próximo',
                                iconPresent: false,
                                iconEnd: Icon(
                                  Icons.arrow_forward_rounded,
                                  color: FlutterFlowTheme.of(context).onPrimary,
                                  size: 16.0,
                                ),
                                iconEndPresent: true,
                                variant: 'primary',
                                size: 'large',
                                fullWidth: true,
                                loading: false,
                                disabled: _model.selectedCategory == null ||
                                    _model.selectedCategory == '',
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
