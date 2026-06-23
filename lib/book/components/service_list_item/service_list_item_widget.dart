import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'service_list_item_model.dart';
export 'service_list_item_model.dart';

class ServiceListItemWidget extends StatefulWidget {
  const ServiceListItemWidget({
    super.key,
    String? description,
    this.duration,
    String? itemId,
    this.price,
    String? title,
    this.addCart,
    bool? active,
    this.selected,
  })  : this.description = description ??
            'Indulge in this combination of warm oils and mani...',
        this.itemId = itemId ?? 's1',
        this.title = title ?? 'Swedish Massage - USD\$150',
        this.active = active ?? false;

  final String description;
  final int? duration;
  final String itemId;
  final double? price;
  final String title;
  final Future Function(ServiceCardStruct serviceItem)? addCart;
  final bool active;
  final bool? selected;

  @override
  State<ServiceListItemWidget> createState() => _ServiceListItemWidgetState();
}

class _ServiceListItemWidgetState extends State<ServiceListItemWidget> {
  late ServiceListItemModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ServiceListItemModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      if (widget.active) {
        _model.isSelectedComp = true;
        safeSetState(() {});
      } else {
        _model.isSelectedComp = false;
        safeSetState(() {});
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          height: 60.0,
          decoration: BoxDecoration(),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8.0),
                child: Image.network(
                  'https://picsum.photos/seed/484/600',
                  width: 60.0,
                  height: 60.0,
                  fit: BoxFit.cover,
                ),
              ),
              Expanded(
                flex: 1,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.title.toUpperCase(),
                      style: FlutterFlowTheme.of(context).titleMedium.override(
                            font: GoogleFonts.plusJakartaSans(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .titleMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .titleMedium
                                  .fontStyle,
                            ),
                            color: FlutterFlowTheme.of(context).primaryText,
                            letterSpacing: 0.0,
                            fontWeight: FlutterFlowTheme.of(context)
                                .titleMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .titleMedium
                                .fontStyle,
                            lineHeight: 1.4,
                          ),
                    ),
                    Text(
                      valueOrDefault<String>(
                        functions.formatPrice(widget.price!, true),
                        'R\$0,00',
                      ),
                      style: FlutterFlowTheme.of(context).titleMedium.override(
                            font: GoogleFonts.plusJakartaSans(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .titleMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .titleMedium
                                  .fontStyle,
                            ),
                            color: FlutterFlowTheme.of(context).primaryText,
                            fontSize: 12.0,
                            letterSpacing: 0.0,
                            fontWeight: FlutterFlowTheme.of(context)
                                .titleMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .titleMedium
                                .fontStyle,
                            lineHeight: 1.4,
                          ),
                    ),
                  ].divide(SizedBox(height: 4.0)),
                ),
              ),
              Container(
                decoration: BoxDecoration(),
                child: Builder(
                  builder: (context) {
                    if (_model.isSelectedComp) {
                      return InkWell(
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () async {
                          if (_model.isSelectedComp) {
                            _model.serviceItemCard = null;
                            safeSetState(() {});
                            await widget.addCart?.call(
                              _model.serviceItemCard!,
                            );
                          } else {
                            _model.serviceItemCard = ServiceCardStruct(
                              name: widget.title,
                              price: widget.price,
                              durationMin: widget.duration,
                              isSelected: true,
                              locationType: 'person',
                              serviceId: widget.itemId,
                            );
                            safeSetState(() {});
                            await widget.addCart?.call(
                              _model.serviceItemCard!,
                            );
                          }

                          _model.serviceItemCard = null;
                          safeSetState(() {});
                        },
                        child: Icon(
                          Icons.arrow_back,
                          color: FlutterFlowTheme.of(context).primaryText,
                          size: 24.0,
                        ),
                      );
                    } else {
                      return InkWell(
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () async {
                          _model.serviceItemCard = ServiceCardStruct(
                            name: widget.title,
                            price: widget.price,
                            durationMin: widget.duration,
                            isSelected: true,
                            locationType: 'person',
                            serviceId: widget.itemId,
                          );
                          safeSetState(() {});
                        },
                        child: Icon(
                          Icons.add,
                          color: FlutterFlowTheme.of(context).primaryText,
                          size: 24.0,
                        ),
                      );
                    }
                  },
                ),
              ),
            ].divide(SizedBox(width: 16.0)),
          ),
        ),
      ].divide(SizedBox(height: 8.0)),
    );
  }
}
