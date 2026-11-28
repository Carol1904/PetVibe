import 'package:flutter/material.dart';
import 'settings_view.dart';
import 'settings_view_model.dart';

class SettingsFactory {
  static Widget create({
    required bool examRemindersEnabled,
    required bool compactCardsEnabled,
    ValueChanged<bool>? onChangedReminders,
    ValueChanged<bool>? onChangedCompactCards,
    required VoidCallback onLogout,
  }) {
    final viewModel = SettingsViewModel(
      examRemindersEnabled,
      compactCardsEnabled,
      onChangedReminders: onChangedReminders,
      onChangedCompactCards: onChangedCompactCards,
    );

    return SettingsView(
      viewModel: viewModel,
      onLogout: onLogout,
    );
  }
}