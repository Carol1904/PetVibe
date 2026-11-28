import 'dart:typed_data';
import 'package:flutter/material.dart';
import '../../models/pet.dart';

class NewPetViewModel extends ChangeNotifier {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController breedController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController weightController = TextEditingController();
  final TextEditingController symptomController = TextEditingController();

  String _species = 'Cachorro';
  String get species => _species;

  String _selectedPhoto = 'assets/images/zeus.jpg';
  String get selectedPhoto => _selectedPhoto;

  Uint8List? _selectedPhotoBytes;
  Uint8List? get selectedPhotoBytes => _selectedPhotoBytes;

  String? _uploadedPhotoLabel;
  String? get uploadedPhotoLabel => _uploadedPhotoLabel;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  void setSpecies(String value) {
    _species = value;
    notifyListeners();
  }

  void setSelectedPhoto(String photoPath) {
    _selectedPhoto = photoPath;
    _selectedPhotoBytes = null;
    _uploadedPhotoLabel = null;
    notifyListeners();
  }

  void setUploadedPhoto({
    required Uint8List bytes,
    required String label,
  }) {
    _selectedPhotoBytes = bytes;
    _uploadedPhotoLabel = label;
    _selectedPhoto = 'uploaded://$label';
    notifyListeners();
  }

  Pet? savePet() {
    _errorMessage = null;

    final name = nameController.text.trim();
    final breed = breedController.text.trim();
    final age = ageController.text.trim();
    final weight = weightController.text.trim();
    final symptom = symptomController.text.trim();

    if (name.isEmpty || breed.isEmpty || age.isEmpty || weight.isEmpty) {
      _errorMessage = 'Preencha nome, raça, idade e peso do pet.';
      notifyListeners();
      return null;
    }

    final symptomsList = <String>[];
    if (symptom.isNotEmpty) {
      symptomsList.add(symptom);
    }

    return Pet(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      species: _species,
      breed: breed,
      age: age,
      weight: weight,
      photoUrl: _selectedPhoto,
      photoBytes: _selectedPhotoBytes,
      symptomsHistory: symptomsList,
      exams: const [],
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    breedController.dispose();
    ageController.dispose();
    weightController.dispose();
    symptomController.dispose();
    super.dispose();
  }
}