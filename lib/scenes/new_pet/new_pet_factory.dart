import 'package:flutter/material.dart';
import '../../models/pet.dart';
import 'new_pet_view.dart';
import 'new_pet_view_model.dart';

class NewPetFactory {
  static Widget create({
    required void Function(Pet createdPet) onPetCreated,
    required VoidCallback onCancel,
  }) {
    final viewModel = NewPetViewModel();
    return NewPetView(
      viewModel: viewModel,
      onPetCreated: onPetCreated,
      onCancel: onCancel,
    );
  }
}