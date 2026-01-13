import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'no_data_comp_model.dart';
export 'no_data_comp_model.dart';

class NoDataCompWidget extends StatefulWidget {
  const NoDataCompWidget({super.key});

  @override
  State<NoDataCompWidget> createState() => _NoDataCompWidgetState();
}

class _NoDataCompWidgetState extends State<NoDataCompWidget> {
  late NoDataCompModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => NoDataCompModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 400.0,
      decoration: BoxDecoration(
        color: Colors.black,
      ),
      child: Align(
        alignment: AlignmentDirectional(0.0, 0.0),
        child: Text(
          'No Data Found',
          style: FlutterFlowTheme.of(context).bodyMedium.override(
                font: GoogleFonts.plusJakartaSans(
                  fontWeight: FontWeight.bold,
                  fontStyle: FontStyle.italic,
                ),
                fontSize: 25.0,
                letterSpacing: 0.0,
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
        ),
      ),
    );
  }
}
