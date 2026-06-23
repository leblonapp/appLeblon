import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'category_item2_model.dart';
export 'category_item2_model.dart';

class CategoryItem2Widget extends StatefulWidget {
  const CategoryItem2Widget({
    super.key,
    Color? color,
    this.icon,
    String? label,
    String? urgent,
    bool? urgentPresent,
  })  : this.color = color ?? const Color(0xFFFF521C),
        this.label = label ?? 'Eletricista',
        this.urgent = urgent ?? 'Urgent',
        this.urgentPresent = urgentPresent ?? true;

  final Color color;
  final Widget? icon;
  final String label;
  final String urgent;
  final bool urgentPresent;

  @override
  State<CategoryItem2Widget> createState() => _CategoryItem2WidgetState();
}

class _CategoryItem2WidgetState extends State<CategoryItem2Widget> {
  late CategoryItem2Model _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CategoryItem2Model());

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
        Stack(
          alignment: AlignmentDirectional(-1.0, -1.0),
          children: [
            Container(
              width: 64.0,
              height: 64.0,
              decoration: BoxDecoration(
                color: FlutterFlowTheme.of(context).secondaryBackground,
                borderRadius: BorderRadius.circular(10.0),
                shape: BoxShape.rectangle,
                border: Border.all(
                  color: FlutterFlowTheme.of(context).alternate,
                  width: 1.0,
                ),
              ),
              alignment: AlignmentDirectional(0.0, 0.0),
              child: widget.icon!,
            ),
          ],
        ),
        Text(
          valueOrDefault<String>(
            widget.label,
            'Eletricista',
          ),
          style: FlutterFlowTheme.of(context).labelSmall.override(
                font: GoogleFonts.plusJakartaSans(
                  fontWeight:
                      FlutterFlowTheme.of(context).labelSmall.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).labelSmall.fontStyle,
                ),
                color: FlutterFlowTheme.of(context).primaryText,
                letterSpacing: 0.0,
                fontWeight: FlutterFlowTheme.of(context).labelSmall.fontWeight,
                fontStyle: FlutterFlowTheme.of(context).labelSmall.fontStyle,
              ),
        ),
      ].divide(SizedBox(height: 4.0)),
    );
  }
}
