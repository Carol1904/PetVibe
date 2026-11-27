import 'package:flutter/material.dart';
import '../../models/pet.dart';
import '../../shared/pet_mock_data.dart';

class HomeViewModel extends ChangeNotifier {
  final List<Pet> _pets = List<Pet>.from(PetMockData.initialPets);

  List<Pet> get pets => List<Pet>.unmodifiable(_pets);

  void addPet(Pet newPet) {
    _pets.insert(0, newPet);
    notifyListeners();
  }

  void updatePet(Pet updatedPet) {
    final index = _pets.indexWhere((p) => p.id == updatedPet.id);
    if (index != -1) {
      _pets[index] = updatedPet;
      notifyListeners();
    }
  }
}