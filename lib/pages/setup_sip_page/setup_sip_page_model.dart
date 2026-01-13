import '/components/amount_chip/amount_chip_widget.dart';
import '/components/header/header_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'setup_sip_page_widget.dart' show SetupSipPageWidget;
import 'package:flutter/material.dart';

class SetupSipPageModel extends FlutterFlowModel<SetupSipPageWidget> {
  ///  Local state fields for this page.

  int? selectedAmount;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - generateCurrentMonthDays] action in SetupSipPage widget.
  List<int>? dateListOfCurrentMonth;
  // Model for header component.
  late HeaderModel headerModel;
  // Model for amountChip component.
  late AmountChipModel amountChipModel1;
  // Model for amountChip component.
  late AmountChipModel amountChipModel2;
  // Model for amountChip component.
  late AmountChipModel amountChipModel3;
  // Model for amountChip component.
  late AmountChipModel amountChipModel4;
  // Stores action output result for [Custom Action - calculateNextSipDate] action in Container widget.
  DateTime? nextSipDay;

  @override
  void initState(BuildContext context) {
    headerModel = createModel(context, () => HeaderModel());
    amountChipModel1 = createModel(context, () => AmountChipModel());
    amountChipModel2 = createModel(context, () => AmountChipModel());
    amountChipModel3 = createModel(context, () => AmountChipModel());
    amountChipModel4 = createModel(context, () => AmountChipModel());
  }

  @override
  void dispose() {
    headerModel.dispose();
    amountChipModel1.dispose();
    amountChipModel2.dispose();
    amountChipModel3.dispose();
    amountChipModel4.dispose();
  }

  /// Action blocks.
  /// This is used to check if user is not entered anything then execute case A
  /// else B
  Future fixedAmount(
    BuildContext context, {
    String? amount,
  }) async {}
}
