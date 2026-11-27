import 'package:flutter/material.dart';
import '../../models/exam_record.dart';
import '../../models/pet.dart';

class PetDetailViewModel extends ChangeNotifier {
  Pet _pet;
  Pet get pet => _pet;

  final TextEditingController symptomInputController = TextEditingController();

  PetDetailViewModel(this._pet);

  void addExam(ExamRecord exam) {
    final updatedExams = <ExamRecord>[exam, ..._pet.exams];
    _pet = _pet.copyWith(exams: updatedExams);
    notifyListeners();
  }

  void addSymptomOrVisitNote() {
    final text = symptomInputController.text.trim();
    if (text.isEmpty) return;

    final updatedHistory = <String>[text, ..._pet.symptomsHistory];
    _pet = _pet.copyWith(symptomsHistory: updatedHistory);
    symptomInputController.clear();
    notifyListeners();
  }

  @override
  void dispose() {
    symptomInputController.dispose();
    super.dispose();
  }
}