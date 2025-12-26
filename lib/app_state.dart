import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
      _isCounting = prefs.getBool('ff_isCounting') ?? _isCounting;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  bool _isEmailUsed = true;
  bool get isEmailUsed => _isEmailUsed;
  set isEmailUsed(bool value) {
    _isEmailUsed = value;
  }

  bool _showMore = true;
  bool get showMore => _showMore;
  set showMore(bool value) {
    _showMore = value;
  }

  bool _showDetails = true;
  bool get showDetails => _showDetails;
  set showDetails(bool value) {
    _showDetails = value;
  }

  bool _isExpanded = true;
  bool get isExpanded => _isExpanded;
  set isExpanded(bool value) {
    _isExpanded = value;
  }

  /// newest.
  ///
  /// oldest
  String _sortOption = 'Newest First';
  String get sortOption => _sortOption;
  set sortOption(String value) {
    _sortOption = value;
  }

  List<String> _selectedCategories = [];
  List<String> get selectedCategories => _selectedCategories;
  set selectedCategories(List<String> value) {
    _selectedCategories = value;
  }

  void addToSelectedCategories(String value) {
    selectedCategories.add(value);
  }

  void removeFromSelectedCategories(String value) {
    selectedCategories.remove(value);
  }

  void removeAtIndexFromSelectedCategories(int index) {
    selectedCategories.removeAt(index);
  }

  void updateSelectedCategoriesAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    selectedCategories[index] = updateFn(_selectedCategories[index]);
  }

  void insertAtIndexInSelectedCategories(int index, String value) {
    selectedCategories.insert(index, value);
  }

  String _status = 'All';
  String get status => _status;
  set status(String value) {
    _status = value;
  }

  bool _isFilterChanged = true;
  bool get isFilterChanged => _isFilterChanged;
  set isFilterChanged(bool value) {
    _isFilterChanged = value;
  }

  bool _isButtonEnabled = true;
  bool get isButtonEnabled => _isButtonEnabled;
  set isButtonEnabled(bool value) {
    _isButtonEnabled = value;
  }

  /// 60 seconds
  int _timerEmail = 60;
  int get timerEmail => _timerEmail;
  set timerEmail(int value) {
    _timerEmail = value;
  }

  bool _isEmailVerified = true;
  bool get isEmailVerified => _isEmailVerified;
  set isEmailVerified(bool value) {
    _isEmailVerified = value;
  }

  bool _isCounting = true;
  bool get isCounting => _isCounting;
  set isCounting(bool value) {
    _isCounting = value;
    prefs.setBool('ff_isCounting', value);
  }

  /// jumlah pertanyaan yang sudah dijawab
  int _answered = 0;
  int get answered => _answered;
  set answered(int value) {
    _answered = value;
  }

  /// jumlah soal dari card pertanyaan
  int _totalQuestion = 20;
  int get totalQuestion => _totalQuestion;
  set totalQuestion(int value) {
    _totalQuestion = value;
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
