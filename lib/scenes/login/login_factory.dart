import 'package:flutter/material.dart';
import 'login_view.dart';
import 'login_view_model.dart';

class LoginFactory {
  static Widget create({
    required VoidCallback onLoginSuccess,
    required VoidCallback onNavigateToRegister,
  }) {
    final viewModel = LoginViewModel();
    return LoginView(
      viewModel: viewModel,
      onLoginSuccess: onLoginSuccess,
      onNavigateToRegister: onNavigateToRegister,
    );
  }
}