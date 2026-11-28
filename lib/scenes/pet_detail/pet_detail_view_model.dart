import 'package:flutter/material.dart';
import '../../models/exam_record.dart';
import '../../models/pet.dart';

class PetDetailViewModel extends ChangeNotifier {
  Pet _pet;
  Pet get pet => _pet;

  final TextEditingController symptomInputController = TextEditingController();
  final TextEditingController searchController = TextEditingController();

  String _searchQuery = '';
  String get searchQuery => _searchQuery;

  PetDetailViewModel(this._pet);

  List<ExamRecord> get filteredExams {
    final query = _searchQuery.trim().toLowerCase();
    if (query.isEmpty) {
      return _pet.exams;
    }

    return _pet.exams.where((exam) {
      final matchesTitle = exam.title.toLowerCase().contains(query);
      final matchesVet = exam.vetName.toLowerCase().contains(query);
      final matchesClinic = exam.clinicName.toLowerCase().contains(query);
      final matchesDate = exam.date.toLowerCase().contains(query);
      final matchesFile = exam.fileName.toLowerCase().contains(query);
      final matchesReason =
          exam.reason != null && exam.reason!.toLowerCase().contains(query);
      final matchesNotes =
          exam.vetNotes != null && exam.vetNotes!.toLowerCase().contains(query);

      return matchesTitle ||
          matchesVet ||
          matchesClinic ||
          matchesDate ||
          matchesFile ||
          matchesReason ||
          matchesNotes;
    }).toList();
  }

  void updateSearchQuery(String value) {
    if (_searchQuery == value) return;
    _searchQuery = value;
    notifyListeners();
  }

  void clearSearch() {
    if (searchController.text.isNotEmpty) {
      searchController.clear();
    }
    if (_searchQuery.isEmpty) return;
    _searchQuery = '';
    notifyListeners();
  }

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
    searchController.dispose();
    super.dispose();
  }
}