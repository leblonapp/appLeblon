import '/auth/steps/provider/button8/button8_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:material_palette/material_palette.dart';
import 'provider_reg_step4_success_model.dart';
export 'provider_reg_step4_success_model.dart';

class ProviderRegStep4SuccessWidget extends StatefulWidget {
  const ProviderRegStep4SuccessWidget({super.key});

  static String routeName = 'ProviderRegStep4Success';
  static String routePath = '/providerRegStep4Success';

  @override
  State<ProviderRegStep4SuccessWidget> createState() =>
      _ProviderRegStep4SuccessWidgetState();
}

class _ProviderRegStep4SuccessWidgetState
    extends State<ProviderRegStep4SuccessWidget> {
  late ProviderRegStep4SuccessModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ProviderRegStep4SuccessModel());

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
          top: true,
          child: Stack(
            alignment: AlignmentDirectional(-1.0, -1.0),
            children: [
              Opacity(
                opacity: 0.6,
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return FbmGradientShaderFill(
                      width: constraints.maxWidth.isFinite
                          ? constraints.maxWidth
                          : 200.0,
                      height: 200.0,
                      params: ShaderParams(values: {
                        'gradientAngle': 180.0,
                        'gradientScale': 0.89,
                        'gradientOffset': 0.0,
                        'noiseIntensity': 0.32,
                        'ditherStrength': 2.51,
                        'ditherScale': 0.29,
                        'animSpeed': 1.46,
                        'octaves': 6.06,
                        'lacunarity': 2.35,
                        'persistence': 0.5,
                        'noiseScale': 6.36,
                        'colorCount': 7.0,
                        'softness': 0.0,
                        'exposure': 1.0,
                        'contrast': 1.0,
                        'bumpStrength': 0.0,
                        'lightDirX': 0.55,
                        'lightDirY': 0.45,
                        'lightDirZ': 1.0,
                        'lightIntensity': 1.15,
                        'ambient': 0.7,
                        'specular': 0.29,
                        'shininess': 40.76,
                        'metallic': 1.0,
                        'roughness': 1.0,
                        'edgeFade': 1.72,
                        'edgeFadeMode': 0.0,
                        'sharpness': 2.2
                      }, colors: {
                        'color0':
                            FlutterFlowTheme.of(context).primaryBackground,
                        'color1':
                            FlutterFlowTheme.of(context).secondaryBackground,
                        'color2': Color(0x33F04E23),
                        'color3':
                            FlutterFlowTheme.of(context).primaryBackground,
                        'color4':
                            FlutterFlowTheme.of(context).primaryBackground,
                        'color5':
                            FlutterFlowTheme.of(context).primaryBackground,
                        'color6':
                            FlutterFlowTheme.of(context).primaryBackground,
                        'color7': Color(0x00808080),
                        'color8': Color(0x00808080),
                        'color9': Color(0x00808080)
                      }),
                      animationMode: ShaderAnimationMode.continuous,
                      cache: false,
                    );
                  },
                ),
              ),
              Align(
                alignment: AlignmentDirectional(0.0, 0.0),
                child: Padding(
                  padding: EdgeInsets.all(32.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Lottie.network(
                            'https://dimg.dreamflow.cloud/v1/lottie/success+celebration+checkmark+with+confetti',
                            width: 240.0,
                            height: 240.0,
                            fit: BoxFit.contain,
                            repeat: false,
                            animate: true,
                          ),
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                FFLocalizations.of(context).getText(
                                  '2lre89e9' /* Tudo pronto! */,
                                ),
                                textAlign: TextAlign.center,
                                style: FlutterFlowTheme.of(context)
                                    .headlineLarge
                                    .override(
                                      font: GoogleFonts.plusJakartaSans(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .headlineLarge
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .headlineLarge
                                            .fontStyle,
                                      ),
                                      color: FlutterFlowTheme.of(context)
                                          .primaryText,
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .headlineLarge
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .headlineLarge
                                          .fontStyle,
                                      lineHeight: 1.2,
                                    ),
                              ),
                              Container(
                                constraints: BoxConstraints(
                                  maxWidth: 300.0,
                                ),
                                child: Text(
                                  FFLocalizations.of(context).getText(
                                    'mr0ds3wt' /* Seu perfil foi enviado com suc... */,
                                  ),
                                  textAlign: TextAlign.center,
                                  style: FlutterFlowTheme.of(context)
                                      .bodyLarge
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyLarge
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyLarge
                                                  .fontStyle,
                                        ),
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryText,
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyLarge
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyLarge
                                            .fontStyle,
                                        lineHeight: 1.5,
                                      ),
                                ),
                              ),
                            ].divide(SizedBox(height: 16.0)),
                          ),
                        ].divide(SizedBox(height: 24.0)),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          InkWell(
                            splashColor: Colors.transparent,
                            focusColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            onTap: () async {
                              context.pushNamed(HomeWidget.routeName);
                            },
                            child: wrapWithModel(
                              model: _model.buttonModel1,
                              updateCallback: () => safeSetState(() {}),
                              child: Button8Widget(
                                content: 'Ir para a Agenda',
                                icon: Icon(
                                  Icons.calendar_today_rounded,
                                  color: FlutterFlowTheme.of(context).onPrimary,
                                  size: 16.0,
                                ),
                                iconPresent: true,
                                iconEndPresent: false,
                                variant: 'primary',
                                size: 'large',
                                fullWidth: true,
                                loading: false,
                                disabled: false,
                              ),
                            ),
                          ),
                          wrapWithModel(
                            model: _model.buttonModel2,
                            updateCallback: () => safeSetState(() {}),
                            child: Button8Widget(
                              content: 'Visualizar meu Perfil',
                              iconPresent: false,
                              iconEndPresent: false,
                              variant: 'ghost',
                              size: 'medium',
                              fullWidth: false,
                              loading: false,
                              disabled: false,
                            ),
                          ),
                        ].divide(SizedBox(height: 16.0)),
                      ),
                    ].divide(SizedBox(height: 32.0)),
                  ),
                ),
              ),
              Opacity(
                opacity: 0.8,
                child: Align(
                  alignment: AlignmentDirectional(0.0, -1.0),
                  child: Container(
                    width: 120.0,
                    height: 4.0,
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).primary,
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(16.0),
                        bottomRight: Radius.circular(16.0),
                      ),
                      shape: BoxShape.rectangle,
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
