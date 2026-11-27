import 'dart:io';
import 'package:flutter/material.dart';
import '../../models/exam_record.dart';
import '../../models/pet.dart';
import '../../shared/app_colors.dart';
import 'pet_detail_view_model.dart';

class PetDetailView extends StatefulWidget {
  final PetDetailViewModel viewModel;
  final Future<ExamRecord?> Function() onRequestAddExam;
  final void Function(Pet updatedPet) onBack;

  const PetDetailView({
    super.key,
    required this.viewModel,
    required this.onRequestAddExam,
    required this.onBack,
  });

  @override
  State<PetDetailView> createState() => _PetDetailViewState();
}

class _PetDetailViewState extends State<PetDetailView> {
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

  Future<void> _handleAddExam() async {
    final exam = await widget.onRequestAddExam();
    if (exam != null) {
      widget.viewModel.addExam(exam);
    }
  }

  Widget _buildHeaderPhoto(Pet pet) {
    final isAsset = pet.photoUrl.startsWith('assets/');
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: isAsset
          ? Image.asset(
              pet.photoUrl,
              width: 96,
              height: 96,
              fit: BoxFit.cover,
            )
          : Image.file(
              File(pet.photoUrl),
              width: 96,
              height: 96,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Container(
                width: 96,
                height: 96,
                color: AppColors.softBackground,
                child: const Icon(Icons.pets, color: AppColors.primaryPurple, size: 38),
              ),
            ),
    );
  }

  Widget _buildExamCard(ExamRecord exam) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardWhite,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.assignment_turned_in, color: AppColors.primaryPurple, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  exam.title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
              ),
              Text(
                exam.date,
                style: const TextStyle(fontSize: 12, color: AppColors.textMuted),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Veterinário: ${exam.vetName}',
            style: const TextStyle(fontSize: 13, color: AppColors.textDark),
          ),
          Text(
            'Clínica: ${exam.clinicName}',
            style: const TextStyle(fontSize: 13, color: AppColors.textMuted),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.softBackground,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.lightLilac),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.attach_file, size: 15, color: AppColors.primaryPurple),
                const SizedBox(width: 6),
                Text(
                  exam.fileName,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryPurple,
                  ),
                ),
              ],
            ),
          ),
          if (exam.reason != null) ...[
            const SizedBox(height: 10),
            const Text(
              'Motivo do exame:',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
            ),
            Text(
              exam.reason!,
              style: const TextStyle(fontSize: 13, color: AppColors.textMuted),
            ),
          ],
          if (exam.vetNotes != null) ...[
            const SizedBox(height: 8),
            const Text(
              'Considerações do veterinário:',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
            ),
            Text(
              exam.vetNotes!,
              style: const TextStyle(fontSize: 13, color: AppColors.textMuted),
            ),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pet = widget.viewModel.pet;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          widget.onBack(pet);
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.softBackground,
        appBar: AppBar(
          backgroundColor: AppColors.primaryPurple,
          foregroundColor: AppColors.cardWhite,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => widget.onBack(pet),
          ),
          title: Text(
            'Prontuário • ${pet.name}',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        floatingActionButton: FloatingActionButton.extended(
          backgroundColor: AppColors.primaryPurple,
          foregroundColor: AppColors.cardWhite,
          onPressed: _handleAddExam,
          icon: const Icon(Icons.upload_file),
          label: const Text('Anexar Exame', style: TextStyle(fontWeight: FontWeight.bold)),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 95),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.cardWhite,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.borderLight),
                ),
                child: Row(
                  children: [
                    _buildHeaderPhoto(pet),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            pet.name,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textDark,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${pet.species} • ${pet.breed}',
                            style: const TextStyle(fontSize: 14, color: AppColors.textMuted),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Idade: ${pet.age}  |  Peso: ${pet.weight}',
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: AppColors.primaryPurple,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Histórico de Consultas, Sintomas e Observações',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.cardWhite,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.borderLight),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: widget.viewModel.symptomInputController,
                            decoration: InputDecoration(
                              hintText: 'Registrar consulta, sintoma ou data...',
                              filled: true,
                              fillColor: AppColors.softBackground,
                              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(color: AppColors.borderLight),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(color: AppColors.borderLight),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        IconButton.filled(
                          style: IconButton.styleFrom(
                            backgroundColor: AppColors.primaryPurple,
                            foregroundColor: AppColors.cardWhite,
                          ),
                          onPressed: widget.viewModel.addSymptomOrVisitNote,
                          icon: const Icon(Icons.add),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    if (pet.symptomsHistory.isEmpty)
                      const Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Nenhum registro de consulta ou sintoma adicionado.',
                          style: TextStyle(color: AppColors.textMuted, fontSize: 13),
                        ),
                      )
                    else
                      ...pet.symptomsHistory.map(
                        (item) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Padding(
                                padding: EdgeInsets.only(top: 5),
                                child: Icon(Icons.circle, size: 7, color: AppColors.mediumPurple),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  item,
                                  style: const TextStyle(fontSize: 13, color: AppColors.textDark),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Exames Anexados (${pet.exams.length})',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),
              const SizedBox(height: 10),
              if (pet.exams.isEmpty)
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.cardWhite,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: AppColors.borderLight),
                  ),
                  child: const Text(
                    'Nenhum exame anexado ainda. Toque em "Anexar Exame" para adicionar o primeiro.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.textMuted, fontSize: 13),
                  ),
                )
              else
                ...pet.exams.map(_buildExamCard),
            ],
          ),
        ),
      ),
    );
  }
}