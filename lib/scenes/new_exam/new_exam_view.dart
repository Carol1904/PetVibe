import 'package:flutter/material.dart';
import '../../models/exam_record.dart';
import '../../shared/app_colors.dart';
import 'new_exam_view_model.dart';

class NewExamView extends StatefulWidget {
  final NewExamViewModel viewModel;
  final void Function(ExamRecord createdExam) onExamCreated;
  final VoidCallback onCancel;

  const NewExamView({
    super.key,
    required this.viewModel,
    required this.onExamCreated,
    required this.onCancel,
  });

  @override
  State<NewExamView> createState() => _NewExamViewState();
}

class _NewExamViewState extends State<NewExamView> {
  @override
  void initState() {
    super.initState();
    widget.viewModel.addListener(_onViewModelChanged);
  }

  void _onViewModelChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    widget.viewModel.removeListener(_onViewModelChanged);
    super.dispose();
  }

  void _handleSave() {
    final exam = widget.viewModel.saveExam();
    if (exam != null) {
      widget.onExamCreated(exam);
    }
  }

  InputDecoration _inputDecoration({
    required String label,
    required IconData prefixIcon,
    String? hintText,
  }) {
    return InputDecoration(
      labelText: label,
      hintText: hintText,
      prefixIcon: Icon(prefixIcon, color: AppColors.primaryPurple),
      filled: true,
      fillColor: AppColors.softBackground,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.borderLight),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.borderLight),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.primaryPurple, width: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final vm = widget.viewModel;

    return Scaffold(
      backgroundColor: AppColors.softBackground,
      appBar: AppBar(
        backgroundColor: AppColors.primaryPurple,
        foregroundColor: AppColors.cardWhite,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: widget.onCancel,
        ),
        title: const Text(
          'Anexar Exame',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.cardWhite,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.borderLight),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  controller: vm.titleController,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: _inputDecoration(
                    label: 'Título do exame *',
                    prefixIcon: Icons.assignment_outlined,
                    hintText: 'Ex.: Hemograma completo',
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: vm.vetNameController,
                  textCapitalization: TextCapitalization.words,
                  decoration: _inputDecoration(
                    label: 'Veterinário que solicitou *',
                    prefixIcon: Icons.medical_services_outlined,
                    hintText: 'Ex.: Dra. Ana Beatriz',
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: vm.clinicNameController,
                  textCapitalization: TextCapitalization.words,
                  decoration: _inputDecoration(
                    label: 'Clínica onde foi feito *',
                    prefixIcon: Icons.local_hospital_outlined,
                    hintText: 'Ex.: Clínica Saúde Animal',
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: vm.dateController,
                  decoration: _inputDecoration(
                    label: 'Data do exame',
                    prefixIcon: Icons.calendar_today_outlined,
                    hintText: 'Ex.: 27/11/2026',
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: vm.fileNameController,
                  decoration: _inputDecoration(
                    label: 'Arquivo anexado',
                    prefixIcon: Icons.attach_file,
                    hintText: 'Ex.: laudo_sangue.pdf',
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: [
                    ActionChip(
                      label: const Text('laudo_exame.pdf'),
                      backgroundColor: AppColors.softBackground,
                      side: const BorderSide(color: AppColors.lightLilac),
                      onPressed: () => vm.selectSampleFile('laudo_exame.pdf'),
                    ),
                    ActionChip(
                      label: const Text('imagem_raio_x.jpg'),
                      backgroundColor: AppColors.softBackground,
                      side: const BorderSide(color: AppColors.lightLilac),
                      onPressed: () => vm.selectSampleFile('imagem_raio_x.jpg'),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: vm.reasonController,
                  maxLines: 2,
                  decoration: _inputDecoration(
                    label: 'Motivo do exame (opcional)',
                    prefixIcon: Icons.help_outline,
                    hintText: 'Ex.: Check-up preventivo ou investigação de sintoma',
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: vm.vetNotesController,
                  maxLines: 3,
                  decoration: _inputDecoration(
                    label: 'Considerações do veterinário (opcional)',
                    prefixIcon: Icons.comment_outlined,
                    hintText: 'Ex.: Orientações, retorno ou observações clínicas',
                  ),
                ),
                if (vm.errorMessage != null) ...[
                  const SizedBox(height: 12),
                  Text(
                    vm.errorMessage!,
                    style: const TextStyle(
                      color: Colors.redAccent,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
                const SizedBox(height: 22),
                SizedBox(
                  height: 50,
                  child: ElevatedButton(
                    onPressed: _handleSave,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryPurple,
                      foregroundColor: AppColors.cardWhite,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text(
                      'Salvar Exame no Prontuário',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}