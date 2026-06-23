import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/service_work_hour/components/button11/button11_widget.dart';
import '/service_work_hour/components/day_schedule_editor/day_schedule_editor_widget.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'provider_edit_availability_model.dart';
export 'provider_edit_availability_model.dart';

class ProviderEditAvailabilityWidget extends StatefulWidget {
  const ProviderEditAvailabilityWidget({
    super.key,
    this.providerRef,
  });

  final DocumentReference? providerRef;

  static String routeName = 'ProviderEditAvailability';
  static String routePath = '/providerEditAvailability';

  @override
  State<ProviderEditAvailabilityWidget> createState() =>
      _ProviderEditAvailabilityWidgetState();
}

class _ProviderEditAvailabilityWidgetState
    extends State<ProviderEditAvailabilityWidget> {
  late ProviderEditAvailabilityModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ProviderEditAvailabilityModel());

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
          child: SingleChildScrollView(
            primary: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).secondaryBackground,
                    shape: BoxShape.rectangle,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: EdgeInsets.all(24.0),
                        child: Container(
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              FlutterFlowIconButton(
                                borderRadius: 8.0,
                                buttonSize: 40.0,
                                fillColor: Colors.transparent,
                                icon: Icon(
                                  Icons.arrow_back_rounded,
                                  color:
                                      FlutterFlowTheme.of(context).primaryText,
                                  size: 24.0,
                                ),
                                onPressed: () async {
                                  context.safePop();
                                },
                              ),
                              Expanded(
                                flex: 1,
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      FFLocalizations.of(context).getText(
                                        'eehtn5qu' /* Horário de Trabalho */,
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .titleLarge
                                          .override(
                                            font: GoogleFonts.plusJakartaSans(
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .titleLarge
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleLarge
                                                      .fontStyle,
                                            ),
                                            color: FlutterFlowTheme.of(context)
                                                .primaryText,
                                            letterSpacing: 0.0,
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .titleLarge
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleLarge
                                                    .fontStyle,
                                            lineHeight: 1.3,
                                          ),
                                    ),
                                    Text(
                                      FFLocalizations.of(context).getText(
                                        '4izdx9n9' /* Configure sua disponibilidade ... */,
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .bodySmall
                                          .override(
                                            font: GoogleFonts.inter(
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .bodySmall
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodySmall
                                                      .fontStyle,
                                            ),
                                            color: FlutterFlowTheme.of(context)
                                                .secondaryText,
                                            letterSpacing: 0.0,
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodySmall
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodySmall
                                                    .fontStyle,
                                            lineHeight: 1.4,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                            ].divide(SizedBox(width: 16.0)),
                          ),
                        ),
                      ),
                      Container(
                        height: 1.0,
                        decoration: BoxDecoration(
                          color: FlutterFlowTheme.of(context).alternate,
                          shape: BoxShape.rectangle,
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(24.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12.0),
                          shape: BoxShape.rectangle,
                          border: Border.all(
                            color: Colors.transparent,
                            width: 1.0,
                          ),
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(16.0),
                          child: Container(
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  Icons.info_rounded,
                                  color: FlutterFlowTheme.of(context).info,
                                  size: 20.0,
                                ),
                                Expanded(
                                  flex: 1,
                                  child: Text(
                                    FFLocalizations.of(context).getText(
                                      'krmymipd' /* Seus clientes só poderão agend... */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodySmall
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodySmall
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodySmall
                                                    .fontStyle,
                                          ),
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodySmall
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodySmall
                                                  .fontStyle,
                                          lineHeight: 1.4,
                                        ),
                                  ),
                                ),
                              ].divide(SizedBox(width: 16.0)),
                            ),
                          ),
                        ),
                      ),
                      StreamBuilder<List<WeeklyScheduleRecord>>(
                        stream: queryWeeklyScheduleRecord(
                          parent: widget.providerRef,
                          queryBuilder: (weeklyScheduleRecord) =>
                              weeklyScheduleRecord.orderBy('order'),
                        ),
                        builder: (context, snapshot) {
                          // Customize what your widget looks like when it's loading.
                          if (!snapshot.hasData) {
                            return Center(
                              child: SizedBox(
                                width: 50.0,
                                height: 50.0,
                                child: CircularProgressIndicator(
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    FlutterFlowTheme.of(context).primary,
                                  ),
                                ),
                              ),
                            );
                          }
                          List<WeeklyScheduleRecord>
                              listViewWeeklyScheduleRecordList = snapshot.data!;

                          return ListView.builder(
                            padding: EdgeInsets.zero,
                            shrinkWrap: true,
                            scrollDirection: Axis.vertical,
                            itemCount: listViewWeeklyScheduleRecordList.length,
                            itemBuilder: (context, listViewIndex) {
                              final listViewWeeklyScheduleRecord =
                                  listViewWeeklyScheduleRecordList[
                                      listViewIndex];
                              return DayScheduleEditorWidget(
                                key: Key(
                                    'Key7t7_${listViewIndex}_of_${listViewWeeklyScheduleRecordList.length}'),
                                breakEnd: listViewWeeklyScheduleRecord.lunchEnd,
                                breakStart:
                                    listViewWeeklyScheduleRecord.lunchStart,
                                dayInitial: 'S',
                                dayName: listViewWeeklyScheduleRecord.dayName,
                                endTime: listViewWeeklyScheduleRecord.endTime,
                                hasBreak:
                                    listViewWeeklyScheduleRecord.hasLunchBreak,
                                idCard: listViewIndex.toString(),
                                startTime:
                                    listViewWeeklyScheduleRecord.startTime,
                                active: listViewWeeklyScheduleRecord.isActive,
                                recordRef:
                                    listViewWeeklyScheduleRecord.reference,
                                outPut: (dayName,
                                    dayID,
                                    isActive,
                                    startTime,
                                    endTime,
                                    hasBreak,
                                    lunchStart,
                                    lunchEnd) async {
                                  _model.updateWeeklyListAtIndex(
                                    _model.weeklyList.firstOrNull!.order,
                                    (e) => e
                                      ..isActive = _model
                                          .weeklyList.firstOrNull?.isActive
                                      ..startTime = _model
                                          .weeklyList.firstOrNull?.startTime,
                                  );
                                  safeSetState(() {});
                                },
                              );
                            },
                          );
                        },
                      ),
                      Container(
                        height: 32.0,
                      ),
                    ].divide(SizedBox(height: 16.0)),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).secondaryBackground,
                    shape: BoxShape.rectangle,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Container(
                        height: 1.0,
                        decoration: BoxDecoration(
                          color: FlutterFlowTheme.of(context).alternate,
                          shape: BoxShape.rectangle,
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(24.0),
                        child: Container(
                          child: InkWell(
                            splashColor: Colors.transparent,
                            focusColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            onTap: () async {
                              for (int loop1Index = 0;
                                  loop1Index < _model.weeklyList.length;
                                  loop1Index++) {
                                final currentLoop1Item =
                                    _model.weeklyList[loop1Index];
                                _model.daySche =
                                    await queryWeeklyScheduleRecordOnce(
                                  parent: widget.providerRef,
                                  queryBuilder: (weeklyScheduleRecord) =>
                                      weeklyScheduleRecord.where(
                                    'order',
                                    isEqualTo: currentLoop1Item.order,
                                  ),
                                  singleRecord: true,
                                ).then((s) => s.firstOrNull);

                                await _model.daySche!.reference
                                    .update(createWeeklyScheduleRecordData(
                                  isActive: currentLoop1Item.isActive,
                                  startTime: currentLoop1Item.startTime,
                                  endTime: currentLoop1Item.endTime,
                                  lunchStart: currentLoop1Item.lunchStart,
                                  lunchEnd: currentLoop1Item.lunchEnd,
                                  hasLunchBreak: currentLoop1Item.hasLunchBreak,
                                  minNoticeHours: 30,
                                  dayName: currentLoop1Item.dayName,
                                  order: currentLoop1Item.order,
                                ));
                              }

                              safeSetState(() {});
                            },
                            child: wrapWithModel(
                              model: _model.buttonModel,
                              updateCallback: () => safeSetState(() {}),
                              child: Button11Widget(
                                content: 'Salvar Alterações',
                                iconPresent: false,
                                iconEndPresent: false,
                                variant: 'primary',
                                size: 'large',
                                fullWidth: true,
                                loading: false,
                                disabled: false,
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
