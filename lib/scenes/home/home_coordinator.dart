import 'package:flutter/material.dart';
import '../../models/pet.dart';

class HomeCoordinator {
  final BuildContext context;
  final void Function(Pet pet)? onOpenPetDetail;
  final VoidCallback? onAddPet;
  final VoidCallback? onOpenTutorProfile;
  final VoidCallback? onLogout;

  const HomeCoordinator({
    required this.context,
    this.onOpenPetDetail,
    this.onAddPet,
    this.onOpenTutorProfile,
    this.onLogout,
  });

  void openPetDetail(Pet pet) {
    if (onOpenPetDetail != null) {
      onOpenPetDetail!(pet);
    }
  }

  void openAddPet() {
    if (onAddPet != null) {
      onAddPet!();
    }
  }

  void openTutorProfile() {
    if (onOpenTutorProfile != null) {
      onOpenTutorProfile!();
    }
  }

  void logout() {
    if (onLogout != null) {
      onLogout!();
    }
  }
}