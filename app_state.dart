import 'package:flutter/material.dart'
    show ChangeNotifier, Color, Colors, VoidCallback;
import '/backend/api_requests/api_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';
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

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _authToken = prefs.getString('ff_authToken') ?? _authToken;
    });
    _safeInit(() {
      _activeCycleId = prefs.getString('ff_activeCycleId') ?? _activeCycleId;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  String _capturedMeterPhoto = '';
  String get capturedMeterPhoto => _capturedMeterPhoto;
  set capturedMeterPhoto(String value) {
    _capturedMeterPhoto = value;
  }

  String _meterReading = '';
  String get meterReading => _meterReading;
  set meterReading(String value) {
    _meterReading = value;
  }

  bool _isPhotoCaptured = false;
  bool get isPhotoCaptured => _isPhotoCaptured;
  set isPhotoCaptured(bool value) {
    _isPhotoCaptured = value;
  }

  bool _isSaving = false;
  bool get isSaving => _isSaving;
  set isSaving(bool value) {
    _isSaving = value;
  }

  String _authToken = '';
  String get authToken => _authToken;
  set authToken(String value) {
    _authToken = value;
    prefs.setString('ff_authToken', value);
  }

  String _loggedInUsername = '';
  String get loggedInUsername => _loggedInUsername;
  set loggedInUsername(String value) {
    _loggedInUsername = value;
  }

  String _loggedInName = '';
  String get loggedInName => _loggedInName;
  set loggedInName(String value) {
    _loggedInName = value;
  }

  String _loggedInRole = '';
  String get loggedInRole => _loggedInRole;
  set loggedInRole(String value) {
    _loggedInRole = value;
  }

  String _loginToken = '';
  String get loginToken => _loginToken;
  set loginToken(String value) {
    _loginToken = value;
  }

  List<dynamic> _assignedSocieties = [];
  List<dynamic> get assignedSocieties => _assignedSocieties;
  set assignedSocieties(List<dynamic> value) {
    _assignedSocieties = value;
  }

  void addToAssignedSocieties(dynamic value) {
    assignedSocieties.add(value);
  }

  void removeFromAssignedSocieties(dynamic value) {
    assignedSocieties.remove(value);
  }

  void removeAtIndexFromAssignedSocieties(int index) {
    assignedSocieties.removeAt(index);
  }

  void updateAssignedSocietiesAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    assignedSocieties[index] = updateFn(_assignedSocieties[index]);
  }

  void insertAtIndexInAssignedSocieties(int index, dynamic value) {
    assignedSocieties.insert(index, value);
  }

  String _selectedSocietyId = '';
  String get selectedSocietyId => _selectedSocietyId;
  set selectedSocietyId(String value) {
    _selectedSocietyId = value;
  }

  String _selectedSocietyName = '';
  String get selectedSocietyName => _selectedSocietyName;
  set selectedSocietyName(String value) {
    _selectedSocietyName = value;
  }

  List<dynamic> _customerList = [];
  List<dynamic> get customerList => _customerList;
  set customerList(List<dynamic> value) {
    _customerList = value;
  }

  void addToCustomerList(dynamic value) {
    customerList.add(value);
  }

  void removeFromCustomerList(dynamic value) {
    customerList.remove(value);
  }

  void removeAtIndexFromCustomerList(int index) {
    customerList.removeAt(index);
  }

  void updateCustomerListAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    customerList[index] = updateFn(_customerList[index]);
  }

  void insertAtIndexInCustomerList(int index, dynamic value) {
    customerList.insert(index, value);
  }

  List<dynamic> _pendingCustomersList = [];
  List<dynamic> get pendingCustomersList => _pendingCustomersList;
  set pendingCustomersList(List<dynamic> value) {
    _pendingCustomersList = value;
  }

  void addToPendingCustomersList(dynamic value) {
    pendingCustomersList.add(value);
  }

  void removeFromPendingCustomersList(dynamic value) {
    pendingCustomersList.remove(value);
  }

  void removeAtIndexFromPendingCustomersList(int index) {
    pendingCustomersList.removeAt(index);
  }

  void updatePendingCustomersListAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    pendingCustomersList[index] = updateFn(_pendingCustomersList[index]);
  }

  void insertAtIndexInPendingCustomersList(int index, dynamic value) {
    pendingCustomersList.insert(index, value);
  }

  String _activeCycleId = '';
  String get activeCycleId => _activeCycleId;
  set activeCycleId(String value) {
    _activeCycleId = value;
    prefs.setString('ff_activeCycleId', value);
  }

  String _selectedImportBatchId = '';
  String get selectedImportBatchId => _selectedImportBatchId;
  set selectedImportBatchId(String value) {
    _selectedImportBatchId = value;
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
