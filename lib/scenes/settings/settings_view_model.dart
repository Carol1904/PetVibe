import 'package:flutter/material.dart';

class SettingsViewModel extends ChangeNotifier {
  bool _examRemindersEnabled;
  bool _compactCardsEnabled;
  final ValueChanged<bool>? onChangedReminders;
  final ValueChanged<bool>? onChangedCompactCards;

  SettingsViewModel(
    this._examRemindersEnabled,
    this._compactCardsEnabled, {
    this.onChangedReminders,
    this.onChangedCompactCards,
  });

  bool get examRemindersEnabled => _examRemindersEnabled;
  bool get compactCardsEnabled => _compactCardsEnabled;

  void setExamRemindersEnabled(bool value) {
    if (_examRemindersEnabled == value) return;
    _examRemindersEnabled = value;
    onChangedReminders?.call(value);
    notifyListeners();
  }

  void setCompactCardsEnabled(bool value) {
    if (_compactCardsEnabled == value) return;
    _compactCardsEnabled = value;
    onChangedCompactCards?.call(value);
    notifyListeners();
  }
}