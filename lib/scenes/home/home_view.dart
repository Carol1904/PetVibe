import 'dart:io';
import 'package:flutter/material.dart';
import '../../models/pet.dart';
import '../../shared/app_colors.dart';
import 'home_coordinator.dart';
import 'home_view_model.dart';

class HomeView extends StatefulWidget {
  final HomeViewModel viewModel;
  final HomeCoordinator coordinator;

  const HomeView({
    super.key,
    required this.viewModel,
    required this.coordinator,
  });

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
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

  Widget _buildPetAvatar(Pet pet) {
    final isAsset = pet.photoUrl.startsWith('assets/');
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: isAsset
          ? Image.asset(
              pet.photoUrl,
              width: 78,
              height: 78,
              fit: BoxFit.cover,
            )
          : Image.file(
              File(pet.photoUrl),
              width: 78,
              height: 78,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Container(
                width: 78,
                height: 78,
                color: AppColors.softBackground,
                child: const Icon(Icons.pets, color: AppColors.primaryPurple, size: 32),
              ),
            ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pets = widget.viewModel.pets;

    return Scaffold(
      backgroundColor: AppColors.softBackground,
      appBar: AppBar(
        backgroundColor: AppColors.primaryPurple,
        foregroundColor: AppColors.cardWhite,
        elevation: 0,
        title: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: AppColors.cardWhite,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Image.asset('assets/images/logo_paws.png', fit: BoxFit.contain),
            ),
            const SizedBox(width: 10),
            const Text(
              'Meus Pets',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Sair',
            icon: const Icon(Icons.logout),
            onPressed: widget.coordinator.logout,
          ),
        ],
      ),
      body: pets.isEmpty
          ? const Center(
              child: Text(
                'Nenhum pet cadastrado ainda.',
                style: TextStyle(color: AppColors.textMuted, fontSize: 16),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 18, 16, 90),
              itemCount: pets.length,
              separatorBuilder: (_, _) => const SizedBox(height: 14),
              itemBuilder: (context, index) {
                final pet = pets[index];
                return InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () => widget.coordinator.openPetDetail(pet),
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.cardWhite,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppColors.borderLight),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primaryPurple.withValues(alpha: 0.06),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        _buildPetAvatar(pet),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    pet.name,
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.textDark,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                    decoration: BoxDecoration(
                                      color: AppColors.softBackground,
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(color: AppColors.lightLilac),
                                    ),
                                    child: Text(
                                      pet.species,
                                      style: const TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.primaryPurple,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${pet.breed} • ${pet.age}',
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: AppColors.textMuted,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  const Icon(Icons.monitor_weight_outlined, size: 15, color: AppColors.mediumPurple),
                                  const SizedBox(width: 4),
                                  Text(
                                    pet.weight,
                                    style: const TextStyle(fontSize: 12, color: AppColors.textMuted),
                                  ),
                                  const SizedBox(width: 12),
                                  const Icon(Icons.description_outlined, size: 15, color: AppColors.mediumPurple),
                                  const SizedBox(width: 4),
                                  Text(
                                    '${pet.exams.length} exame(s)',
                                    style: const TextStyle(fontSize: 12, color: AppColors.textMuted),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.chevron_right, color: AppColors.primaryPurple),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.primaryPurple,
        foregroundColor: AppColors.cardWhite,
        onPressed: widget.coordinator.openAddPet,
        icon: const Icon(Icons.add),
        label: const Text('Novo Pet', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }
}
