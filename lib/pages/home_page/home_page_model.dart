import '/components/header/header_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'home_page_widget.dart' show HomePageWidget;
import 'package:flutter/material.dart';

class HomePageModel extends FlutterFlowModel<HomePageWidget> {
  ///  Local state fields for this page.

  dynamic selectedFund;

  String selectedCategory = 'all';

  List<dynamic> filteredFunds = [];
  void addToFilteredFunds(dynamic item) => filteredFunds.add(item);
  void removeFromFilteredFunds(dynamic item) => filteredFunds.remove(item);
  void removeAtIndexFromFilteredFunds(int index) =>
      filteredFunds.removeAt(index);
  void insertAtIndexInFilteredFunds(int index, dynamic item) =>
      filteredFunds.insert(index, item);
  void updateFilteredFundsAtIndex(int index, Function(dynamic) updateFn) =>
      filteredFunds[index] = updateFn(filteredFunds[index]);

  bool isLoading = true;

  ///  State fields for stateful widgets in this page.

  // Model for header component.
  late HeaderModel headerModel;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Stores action output result for [Custom Action - applySearchAndFilter] action in TextField widget.
  List<dynamic>? filteredItem;
  // Stores action output result for [Custom Action - applySearchAndFilter] action in Container widget.
  List<dynamic>? categorisedItem;

  @override
  void initState(BuildContext context) {
    headerModel = createModel(context, () => HeaderModel());
  }

  @override
  void dispose() {
    headerModel.dispose();
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
