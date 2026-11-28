import 'package:flutter/material.dart';
import '../../models/pet.dart';
import 'home_coordinator.dart';
import 'home_view.dart';
import 'home_view_model.dart';

class HomeFactory {
  static Widget create({
    required HomeViewModel viewModel,
    void Function(Pet pet)? onOpenPetDetail,
    VoidCallback? onAddPet,
    VoidCallback? onOpenTutorProfile,
    VoidCallback? onLogout,
  }) {
    return Builder(
      builder: (context) {
        final coordinator = HomeCoordinator(
          context: context,
          onOpenPetDetail: onOpenPetDetail,
          onAddPet: onAddPet,
          onOpenTutorProfile: onOpenTutorProfile,
          onLogout: onLogout,
        );
        return HomeView(
          viewModel: viewModel,
          coordinator: coordinator,
        );
      },
    );
  }
}