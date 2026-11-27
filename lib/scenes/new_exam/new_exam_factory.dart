import 'package:flutter/material.dart';
import '../../models/exam_record.dart';
import 'new_exam_view.dart';
import 'new_exam_view_model.dart';

class NewExamFactory {
  static Widget create({
    required void Function(ExamRecord createdExam) onExamCreated,
    required VoidCallback onCancel,
  }) {
    final viewModel = NewExamViewModel();
    return NewExamView(
      viewModel: viewModel,
      onExamCreated: onExamCreated,
      onCancel: onCancel,
    );
  }
}