import '/components/header/header_widget.dart';
import '/components/icon_with_container/icon_with_container_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'confirm_s_i_p_widget.dart' show ConfirmSIPWidget;
import 'package:flutter/material.dart';

class ConfirmSIPModel extends FlutterFlowModel<ConfirmSIPWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for header component.
  late HeaderModel headerModel;
  // Model for iconWithContainer component.
  late IconWithContainerModel iconWithContainerModel1;
  // Model for iconWithContainer component.
  late IconWithContainerModel iconWithContainerModel2;
  // Model for iconWithContainer component.
  late IconWithContainerModel iconWithContainerModel3;
  // State field(s) for Checkbox widget.
  bool? checkboxValue;

  @override
  void initState(BuildContext context) {
    headerModel = createModel(context, () => HeaderModel());
    iconWithContainerModel1 =
        createModel(context, () => IconWithContainerModel());
    iconWithContainerModel2 =
        createModel(context, () => IconWithContainerModel());
    iconWithContainerModel3 =
        createModel(context, () => IconWithContainerModel());
  }

  @override
  void dispose() {
    headerModel.dispose();
    iconWithContainerModel1.dispose();
    iconWithContainerModel2.dispose();
    iconWithContainerModel3.dispose();
  }
}
