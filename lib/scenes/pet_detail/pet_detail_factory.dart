import 'package:flutter/material.dart';
import '../../models/exam_record.dart';
import '../../models/pet.dart';
import 'pet_detail_view.dart';
import 'pet_detail_view_model.dart';

class PetDetailFactory {
  static Widget create({
    required Pet pet,
    required Future<ExamRecord?> Function() onRequestAddExam,
    required void Function(Pet updatedPet) onBack,
  }) {
    final viewModel = PetDetailViewModel(pet);
    return PetDetailView(
      viewModel: viewModel,
      onRequestAddExam: onRequestAddExam,
      onBack: onBack,
    );
  }
}