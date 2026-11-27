import 'package:flutter/material.dart';
import 'register_view.dart';
import 'register_view_model.dart';

class RegisterFactory {
  static Widget create({
    required VoidCallback onRegisterSuccess,
    required VoidCallback onNavigateToLogin,
  }) {
    final viewModel = RegisterViewModel();
    return RegisterView(
      viewModel: viewModel,
      onRegisterSuccess: onRegisterSuccess,
      onNavigateToLogin: onNavigateToLogin,
    );
  }
}