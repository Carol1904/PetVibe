import 'package:flutter/material.dart';
import '../../models/exam_record.dart';

class NewExamViewModel extends ChangeNotifier {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController vetNameController = TextEditingController();
  final TextEditingController clinicNameController = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController fileNameController = TextEditingController();
  final TextEditingController reasonController = TextEditingController();
  final TextEditingController vetNotesController = TextEditingController();

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  void selectSampleFile(String sampleName) {
    fileNameController.text = sampleName;
    notifyListeners();
  }

  ExamRecord? saveExam() {
    _errorMessage = null;

    final title = titleController.text.trim();
    final vetName = vetNameController.text.trim();
    final clinicName = clinicNameController.text.trim();
    final date = dateController.text.trim();
    final fileName = fileNameController.text.trim();
    final reason = reasonController.text.trim();
    final vetNotes = vetNotesController.text.trim();

    if (title.isEmpty || vetName.isEmpty || clinicName.isEmpty) {
      _errorMessage = 'Preencha título do exame, veterinário e clínica.';
      notifyListeners();
      return null;
    }

    return ExamRecord(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      vetName: vetName,
      clinicName: clinicName,
      date: date.isEmpty ? '27/11/2026' : date,
      fileName: fileName.isEmpty ? 'exame_anexado.pdf' : fileName,
      reason: reason.isEmpty ? null : reason,
      vetNotes: vetNotes.isEmpty ? null : vetNotes,
    );
  }

  @override
  void dispose() {
    titleController.dispose();
    vetNameController.dispose();
    clinicNameController.dispose();
    dateController.dispose();
    fileNameController.dispose();
    reasonController.dispose();
    vetNotesController.dispose();
    super.dispose();
  }
}