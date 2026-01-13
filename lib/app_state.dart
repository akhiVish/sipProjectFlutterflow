import 'package:flutter/material.dart';
import 'flutter_flow/flutter_flow_util.dart';
import 'dart:convert';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  dynamic _fundData = jsonDecode(
      '{\"categories\":[{\"id\":\"all\",\"label\":\"All Funds\"},{\"id\":\"high_return\",\"label\":\"High Return\"},{\"id\":\"tax_saving\",\"label\":\"Tax Saving\"},{\"id\":\"low_risk\",\"label\":\"Low Risk\"},{\"id\":\"very_high_risk\",\"label\":\"Very High Risk\"}],\"funds\":[{\"fundId\":\"MF001\",\"fundName\":\"Bluechip Fund\",\"fundCategory\":\"EQUITY\",\"fundType\":\"Large Cap\",\"riskLevel\":\"LOW\",\"tags\":[\"low_risk\"],\"iconUrl\":\"https://images.unsplash.com/photo-1574607383476-f517f260d30b?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NTYyMDF8MHwxfHNlYXJjaHw4fHxmdW5kfGVufDB8fHx8MTc2Nzk3NjQyM3ww&ixlib=rb-4.1.0&q=80&w=1080\",\"sip\":{\"INR\":{\"minAmount\":500,\"returns3Y\":15.4}}},{\"fundId\":\"MF002\",\"fundName\":\"Large Cap Growth Fund\",\"fundCategory\":\"EQUITY\",\"fundType\":\"Large Cap\",\"riskLevel\":\"MODERATE\",\"tags\":[\"low_risk\"],\"iconUrl\":\"https://images.unsplash.com/photo-1633158829585-23ba8f7c8caf?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NTYyMDF8MHwxfHNlYXJjaHw0fHxpbnZlc3RtZW50fGVufDB8fHx8MTc2ODEyMjMzMHww&ixlib=rb-4.1.0&q=80&w=400\",\"sip\":{\"INR\":{\"minAmount\":1000,\"returns3Y\":18.2}}},{\"fundId\":\"MF003\",\"fundName\":\"Mid Cap Opportunities Fund\",\"fundCategory\":\"EQUITY\",\"fundType\":\"Mid Cap\",\"riskLevel\":\"HIGH\",\"tags\":[\"high_return\"],\"iconUrl\":\"https://images.unsplash.com/photo-1518183214770-9cffbec72538?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NTYyMDF8MHwxfHNlYXJjaHwyM3x8bW9uZXl8ZW58MHx8fHwxNzY4MTIyNTQyfDA&ixlib=rb-4.1.0&q=80&w=400\",\"sip\":{\"INR\":{\"minAmount\":100,\"returns3Y\":19.8}}},{\"fundId\":\"MF004\",\"fundName\":\"Small Cap Accelerator Fund\",\"fundCategory\":\"EQUITY\",\"fundType\":\"Small Cap\",\"riskLevel\":\"VERY_HIGH\",\"tags\":[\"high_return\",\"very_high_risk\"],\"iconUrl\":\"https://images.unsplash.com/photo-1574607383476-f517f260d30b?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NTYyMDF8MHwxfHNlYXJjaHw4fHxmdW5kfGVufDB8fHx8MTc2Nzk3NjQyM3ww&ixlib=rb-4.1.0&q=80&w=1080\",\"sip\":{\"INR\":{\"minAmount\":500,\"returns3Y\":21.5}}},{\"fundId\":\"MF005\",\"fundName\":\"ELSS Tax Saver Fund\",\"fundCategory\":\"EQUITY\",\"fundType\":\"ELSS\",\"riskLevel\":\"MODERATE\",\"tags\":[\"tax_saving\"],\"lockInPeriodYears\":3,\"iconUrl\":\"https://images.unsplash.com/photo-1633158829585-23ba8f7c8caf?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NTYyMDF8MHwxfHNlYXJjaHw0fHxpbnZlc3RtZW50fGVufDB8fHx8MTc2ODEyMjMzMHww&ixlib=rb-4.1.0&q=80&w=400\",\"sip\":{\"INR\":{\"minAmount\":500,\"returns3Y\":16.9}}},{\"fundId\":\"MF006\",\"fundName\":\"Balanced Advantage Fund\",\"fundCategory\":\"HYBRID\",\"fundType\":\"Balanced\",\"riskLevel\":\"LOW\",\"tags\":[\"low_risk\"],\"iconUrl\":\"https://images.unsplash.com/photo-1518183214770-9cffbec72538?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NTYyMDF8MHwxfHNlYXJjaHwyM3x8bW9uZXl8ZW58MHx8fHwxNzY4MTIyNTQyfDA&ixlib=rb-4.1.0&q=80&w=400\",\"sip\":{\"INR\":{\"minAmount\":300,\"returns3Y\":12.6}}},{\"fundId\":\"MF007\",\"fundName\":\"Global Equity Fund\",\"fundCategory\":\"INTERNATIONAL\",\"fundType\":\"US Equity\",\"riskLevel\":\"HIGH\",\"tags\":[\"high_return\",\"very_high_risk\"],\"iconUrl\":\"https://images.unsplash.com/photo-1574607383476-f517f260d30b?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NTYyMDF8MHwxfHNlYXJjaHw4fHxmdW5kfGVufDB8fHx8MTc2Nzk3NjQyM3ww&ixlib=rb-4.1.0&q=80&w=1080\",\"sip\":{\"INR\":{\"minAmount\":1000,\"returns3Y\":20.3}}},{\"fundId\":\"MF008\",\"fundName\":\"Liquid Savings Fund\",\"fundCategory\":\"DEBT\",\"fundType\":\"Liquid\",\"riskLevel\":\"LOW\",\"tags\":[\"low_risk\"],\"iconUrl\":\"https://images.unsplash.com/photo-1518183214770-9cffbec72538?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NTYyMDF8MHwxfHNlYXJjaHwyM3x8bW9uZXl8ZW58MHx8fHwxNzY4MTIyNTQyfDA&ixlib=rb-4.1.0&q=80&w=400\",\"sip\":{\"INR\":{\"minAmount\":100,\"returns3Y\":6.8}}}]}');
  dynamic get fundData => _fundData;
  set fundData(dynamic value) {
    _fundData = value;
  }

  String _amount = '';
  String get amount => _amount;
  set amount(String value) {
    _amount = value;
  }

  List<int> _sipDaysList = [];
  List<int> get sipDaysList => _sipDaysList;
  set sipDaysList(List<int> value) {
    _sipDaysList = value;
  }

  void addToSipDaysList(int value) {
    sipDaysList.add(value);
  }

  void removeFromSipDaysList(int value) {
    sipDaysList.remove(value);
  }

  void removeAtIndexFromSipDaysList(int index) {
    sipDaysList.removeAt(index);
  }

  void updateSipDaysListAtIndex(
    int index,
    int Function(int) updateFn,
  ) {
    sipDaysList[index] = updateFn(_sipDaysList[index]);
  }

  void insertAtIndexInSipDaysList(int index, int value) {
    sipDaysList.insert(index, value);
  }

  int _selectedSipDay = 0;
  int get selectedSipDay => _selectedSipDay;
  set selectedSipDay(int value) {
    _selectedSipDay = value;
  }

  DateTime? _nextSipDay;
  DateTime? get nextSipDay => _nextSipDay;
  set nextSipDay(DateTime? value) {
    _nextSipDay = value;
  }
}
