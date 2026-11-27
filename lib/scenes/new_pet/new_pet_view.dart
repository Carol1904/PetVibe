import 'package:flutter/material.dart';
import '../../models/pet.dart';
import '../../shared/app_colors.dart';
import 'new_pet_view_model.dart';

class NewPetView extends StatefulWidget {
  final NewPetViewModel viewModel;
  final void Function(Pet createdPet) onPetCreated;
  final VoidCallback onCancel;

  const NewPetView({
    super.key,
    required this.viewModel,
    required this.onPetCreated,
    required this.onCancel,
  });

  @override
  State<NewPetView> createState() => _NewPetViewState();
}

class _NewPetViewState extends State<NewPetView> {
  final List<String> _speciesOptions = ['Cachorro', 'Gato', 'Outro'];

  final _photoPresets = [
    {'label': 'Foto 1', 'path': 'assets/images/zeus.jpg'},
    {'label': 'Foto 2', 'path': 'assets/images/luna.jpg'},
  ];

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
    final pet = widget.viewModel.savePet();
    if (pet != null) {
      widget.onPetCreated(pet);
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
          'Cadastrar Pet',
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
                const Text(
                  'Escolha uma foto de identificação',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: _photoPresets.map((preset) {
                    final path = preset['path']!;
                    final label = preset['label']!;
                    final isSelected = vm.selectedPhoto == path;
                    return Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: () => vm.setSelectedPhoto(path),
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: isSelected
                                  ? AppColors.primaryPurple
                                  : AppColors.borderLight,
                              width: isSelected ? 2.5 : 1,
                            ),
                          ),
                          child: Column(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.asset(
                                  path,
                                  width: 68,
                                  height: 68,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                label,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: isSelected
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                  color: isSelected
                                      ? AppColors.primaryPurple
                                      : AppColors.textMuted,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 18),
                TextField(
                  controller: vm.nameController,
                  textCapitalization: TextCapitalization.words,
                  decoration: _inputDecoration(
                    label: 'Nome do pet',
                    prefixIcon: Icons.pets,
                    hintText: 'Ex.: Thor, Mel...',
                  ),
                ),
                const SizedBox(height: 14),
                DropdownButtonFormField<String>(
                  initialValue: vm.species,
                  decoration: _inputDecoration(
                    label: 'Espécie',
                    prefixIcon: Icons.category_outlined,
                  ),
                  items: _speciesOptions
                      .map((item) => DropdownMenuItem(value: item, child: Text(item)))
                      .toList(),
                  onChanged: (value) {
                    if (value != null) vm.setSpecies(value);
                  },
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: vm.breedController,
                  textCapitalization: TextCapitalization.words,
                  decoration: _inputDecoration(
                    label: 'Raça',
                    prefixIcon: Icons.badge_outlined,
                    hintText: 'Ex.: Golden Retriever, SRD...',
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: vm.ageController,
                        decoration: _inputDecoration(
                          label: 'Idade',
                          prefixIcon: Icons.cake_outlined,
                          hintText: 'Ex.: 2 anos',
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: vm.weightController,
                        decoration: _inputDecoration(
                          label: 'Peso',
                          prefixIcon: Icons.monitor_weight_outlined,
                          hintText: 'Ex.: 14,5 kg',
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: vm.symptomController,
                  maxLines: 2,
                  decoration: _inputDecoration(
                    label: 'Sintoma ou observação inicial (opcional)',
                    prefixIcon: Icons.notes_outlined,
                    hintText: 'Ex.: Consulta inicial de rotina',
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
                      'Salvar Pet',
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