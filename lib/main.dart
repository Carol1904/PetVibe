import 'dart:async';
import 'package:flutter/material.dart';
import 'models/exam_record.dart';
import 'models/pet.dart';
import 'scenes/home/home_factory.dart';
import 'scenes/home/home_view_model.dart';
import 'scenes/login/login_factory.dart';
import 'scenes/new_exam/new_exam_factory.dart';
import 'scenes/new_pet/new_pet_factory.dart';
import 'scenes/pet_detail/pet_detail_factory.dart';
import 'scenes/register/register_factory.dart';
import 'scenes/settings/settings_factory.dart';
import 'shared/app_colors.dart';

void main() {
  runApp(const PetVibeApp());
}

class PetVibeApp extends StatelessWidget {
  const PetVibeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PetVibe',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primaryPurple,
          primary: AppColors.primaryPurple,
          secondary: AppColors.mediumPurple,
          surface: AppColors.softBackground,
        ),
        scaffoldBackgroundColor: AppColors.softBackground,
      ),
      home: const _AppRootFlow(),
    );
  }
}

enum _ActivePage {
  pets,
  newPet,
  profile,
  settings,
  petDetail,
  newExam,
}

class _AppRootFlow extends StatefulWidget {
  const _AppRootFlow();

  @override
  State<_AppRootFlow> createState() => _AppRootFlowState();
}

class _AppRootFlowState extends State<_AppRootFlow> {
  final HomeViewModel _homeViewModel = HomeViewModel();
  bool _isAuthenticated = false;
  bool _isRegisterScreen = false;

  _ActivePage _activePage = _ActivePage.pets;
  _ActivePage _previousPageBeforeExam = _ActivePage.pets;
  Pet? _selectedPet;
  Completer<ExamRecord?>? _pendingExamCompleter;

  String _tutorName = 'Ana Caroline';
  String _tutorEmail = 'carol@petvibe.com';
  String _tutorPhone = '(63) 99999-0000';
  String _tutorCity = 'Palmas - TO';

  bool _examRemindersEnabled = true;
  bool _compactCardsEnabled = false;

  void _openHome() {
    setState(() {
      _isAuthenticated = true;
      _isRegisterScreen = false;
      _activePage = _ActivePage.pets;
      _selectedPet = null;
    });
  }

  void _logout() {
    if (_pendingExamCompleter != null && !_pendingExamCompleter!.isCompleted) {
      _pendingExamCompleter!.complete(null);
      _pendingExamCompleter = null;
    }
    setState(() {
      _isAuthenticated = false;
      _isRegisterScreen = false;
      _activePage = _ActivePage.pets;
      _selectedPet = null;
    });
  }

  void _onSelectNavIndex(int index) {
    if (_pendingExamCompleter != null && !_pendingExamCompleter!.isCompleted) {
      _pendingExamCompleter!.complete(null);
      _pendingExamCompleter = null;
    }
    setState(() {
      switch (index) {
        case 0:
          _activePage = _ActivePage.pets;
          _selectedPet = null;
          break;
        case 1:
          _activePage = _ActivePage.newPet;
          break;
        case 2:
          _activePage = _ActivePage.profile;
          break;
        case 3:
          _activePage = _ActivePage.settings;
          break;
      }
    });
  }

  int _currentNavIndex() {
    switch (_activePage) {
      case _ActivePage.pets:
      case _ActivePage.petDetail:
      case _ActivePage.newExam:
        return 0;
      case _ActivePage.newPet:
        return 1;
      case _ActivePage.profile:
        return 2;
      case _ActivePage.settings:
        return 3;
    }
  }

  void _handlePetCreated(Pet pet) {
    _homeViewModel.addPet(pet);
    setState(() {
      _activePage = _ActivePage.pets;
    });
  }

  void _handleOpenPetDetail(Pet pet) {
    setState(() {
      _selectedPet = pet;
      _activePage = _ActivePage.petDetail;
    });
  }

  Future<ExamRecord?> _handleOpenNewExam() {
    if (_pendingExamCompleter != null && !_pendingExamCompleter!.isCompleted) {
      _pendingExamCompleter!.complete(null);
    }
    final completer = Completer<ExamRecord?>();
    _pendingExamCompleter = completer;

    setState(() {
      _previousPageBeforeExam = _activePage;
      _activePage = _ActivePage.newExam;
    });

    return completer.future;
  }

  void _handleExamCreated(ExamRecord exam) {
    final currentPet = _selectedPet;
    Pet? updatedPet;

    if (currentPet != null) {
      final updatedExams = List<ExamRecord>.from(currentPet.exams)..add(exam);
      updatedPet = currentPet.copyWith(exams: updatedExams);
      _homeViewModel.updatePet(updatedPet);
    }

    final completer = _pendingExamCompleter;
    _pendingExamCompleter = null;
    if (completer != null && !completer.isCompleted) {
      completer.complete(exam);
    }

    setState(() {
      if (updatedPet != null) {
        _selectedPet = updatedPet;
      }
      _activePage = _previousPageBeforeExam == _ActivePage.petDetail
          ? _ActivePage.petDetail
          : _ActivePage.pets;
    });
  }

  void _handleCancelNewExam() {
    final completer = _pendingExamCompleter;
    _pendingExamCompleter = null;
    if (completer != null && !completer.isCompleted) {
      completer.complete(null);
    }

    setState(() {
      _activePage = _selectedPet != null
          ? _ActivePage.petDetail
          : _ActivePage.pets;
    });
  }

  @override
  void dispose() {
    if (_pendingExamCompleter != null && !_pendingExamCompleter!.isCompleted) {
      _pendingExamCompleter!.complete(null);
    }
    _homeViewModel.dispose();
    super.dispose();
  }

  Widget _buildCurrentPage() {
    switch (_activePage) {
      case _ActivePage.pets:
        return HomeFactory.create(
          viewModel: _homeViewModel,
          onLogout: _logout,
          onAddPet: () => _onSelectNavIndex(1),
          onOpenPetDetail: _handleOpenPetDetail,
          onOpenTutorProfile: () => _onSelectNavIndex(2),
        );

      case _ActivePage.newPet:
        return NewPetFactory.create(
          onPetCreated: _handlePetCreated,
          onCancel: () => setState(() => _activePage = _ActivePage.pets),
        );

      case _ActivePage.profile:
        return _TutorProfilePage(
          homeViewModel: _homeViewModel,
          name: _tutorName,
          email: _tutorEmail,
          phone: _tutorPhone,
          city: _tutorCity,
          onSaveProfile: (name, email, phone, city) {
            setState(() {
              _tutorName = name;
              _tutorEmail = email;
              _tutorPhone = phone;
              _tutorCity = city;
            });
          },
        );

      case _ActivePage.settings:
        return SettingsFactory.create(
          examRemindersEnabled: _examRemindersEnabled,
          compactCardsEnabled: _compactCardsEnabled,
          onChangedReminders: (value) =>
              setState(() => _examRemindersEnabled = value),
          onChangedCompactCards: (value) =>
              setState(() => _compactCardsEnabled = value),
          onLogout: _logout,
        );

      case _ActivePage.petDetail:
        final pet = _selectedPet;
        if (pet == null) {
          return HomeFactory.create(
            viewModel: _homeViewModel,
            onLogout: _logout,
            onAddPet: () => _onSelectNavIndex(1),
            onOpenPetDetail: _handleOpenPetDetail,
            onOpenTutorProfile: () => _onSelectNavIndex(2),
          );
        }
        return PetDetailFactory.create(
          pet: pet,
          onRequestAddExam: _handleOpenNewExam,
          onBack: (resultPet) {
            _homeViewModel.updatePet(resultPet);
            setState(() {
              _selectedPet = null;
              _activePage = _ActivePage.pets;
            });
          },
        );

      case _ActivePage.newExam:
        return NewExamFactory.create(
          onExamCreated: _handleExamCreated,
          onCancel: _handleCancelNewExam,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_isAuthenticated) {
      if (_isRegisterScreen) {
        return RegisterFactory.create(
          onRegisterSuccess: _openHome,
          onNavigateToLogin: () => setState(() => _isRegisterScreen = false),
        );
      }
      return LoginFactory.create(
        onLoginSuccess: _openHome,
        onNavigateToRegister: () => setState(() => _isRegisterScreen = true),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.softBackground,
      body: _buildCurrentPage(),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentNavIndex(),
        onDestinationSelected: _onSelectNavIndex,
        backgroundColor: AppColors.cardWhite,
        indicatorColor: AppColors.lightLilac.withValues(alpha: 0.45),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.pets_outlined),
            selectedIcon: Icon(Icons.pets, color: AppColors.primaryPurple),
            label: 'Pets',
          ),
          NavigationDestination(
            icon: Icon(Icons.add_circle_outline),
            selectedIcon: Icon(Icons.add_circle, color: AppColors.primaryPurple),
            label: 'Novo Pet',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person, color: AppColors.primaryPurple),
            label: 'Perfil',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings, color: AppColors.primaryPurple),
            label: 'Configurações',
          ),
        ],
      ),
    );
  }
}

class _TutorProfilePage extends StatefulWidget {
  final HomeViewModel homeViewModel;
  final String name;
  final String email;
  final String phone;
  final String city;
  final void Function(String name, String email, String phone, String city)
      onSaveProfile;

  const _TutorProfilePage({
    required this.homeViewModel,
    required this.name,
    required this.email,
    required this.phone,
    required this.city,
    required this.onSaveProfile,
  });

  @override
  State<_TutorProfilePage> createState() => _TutorProfilePageState();
}

class _TutorProfilePageState extends State<_TutorProfilePage> {
  late String _name;
  late String _email;
  late String _phone;
  late String _city;

  @override
  void initState() {
    super.initState();
    _name = widget.name;
    _email = widget.email;
    _phone = widget.phone;
    _city = widget.city;
  }

  Future<void> _showEditDialog() async {
    final nameController = TextEditingController(text: _name);
    final emailController = TextEditingController(text: _email);
    final phoneController = TextEditingController(text: _phone);
    final cityController = TextEditingController(text: _city);

    final saved = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text(
            'Editar Perfil do Tutor',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: 'Nome completo'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: emailController,
                  decoration: const InputDecoration(labelText: 'E-mail'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: phoneController,
                  decoration: const InputDecoration(labelText: 'Telefone'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: cityController,
                  decoration: const InputDecoration(labelText: 'Cidade/UF'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: const Text('Salvar'),
            ),
          ],
        );
      },
    );

    if (saved == true && mounted) {
      final newName = nameController.text.trim().isEmpty
          ? _name
          : nameController.text.trim();
      final newEmail = emailController.text.trim().isEmpty
          ? _email
          : emailController.text.trim();
      final newPhone = phoneController.text.trim().isEmpty
          ? _phone
          : phoneController.text.trim();
      final newCity = cityController.text.trim().isEmpty
          ? _city
          : cityController.text.trim();

      setState(() {
        _name = newName;
        _email = newEmail;
        _phone = newPhone;
        _city = newCity;
      });
      widget.onSaveProfile(newName, newEmail, newPhone, newCity);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Perfil do tutor atualizado!')),
      );
    }

    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    cityController.dispose();
  }

  Widget _infoTile(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: AppColors.softBackground,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.lightLilac),
            ),
            child: Icon(icon, color: AppColors.primaryPurple, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textMuted,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textDark,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pets = widget.homeViewModel.pets;
    final totalExams = pets.fold<int>(0, (acc, pet) => acc + pet.exams.length);

    return Scaffold(
      backgroundColor: AppColors.softBackground,
      appBar: AppBar(
        backgroundColor: AppColors.primaryPurple,
        foregroundColor: AppColors.cardWhite,
        centerTitle: true,
        title: const Text(
          'Perfil do Tutor',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            tooltip: 'Editar Perfil',
            icon: const Icon(Icons.edit_outlined),
            onPressed: _showEditDialog,
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppColors.cardWhite,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: AppColors.borderLight),
                ),
                child: Column(
                  children: [
                    Container(
                      width: 92,
                      height: 92,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.softBackground,
                        border: Border.all(
                          color: AppColors.primaryPurple,
                          width: 2,
                        ),
                      ),
                      child: const Icon(
                        Icons.person,
                        size: 48,
                        color: AppColors.primaryPurple,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      _name,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.softBackground,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.lightLilac),
                      ),
                      child: const Text(
                        'Tutor Responsável',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primaryPurple,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            children: [
                              Text(
                                '${pets.length}',
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.primaryPurple,
                                ),
                              ),
                              const Text(
                                'Pets',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppColors.textMuted,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: 1,
                          height: 32,
                          color: AppColors.borderLight,
                        ),
                        Expanded(
                          child: Column(
                            children: [
                              Text(
                                '$totalExams',
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.primaryPurple,
                                ),
                              ),
                              const Text(
                                'Exames',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppColors.textMuted,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 28),
                    _infoTile(Icons.email_outlined, 'E-mail', _email),
                    _infoTile(Icons.phone_outlined, 'Telefone', _phone),
                    _infoTile(Icons.location_on_outlined, 'Localização', _city),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: _showEditDialog,
                        icon: const Icon(Icons.edit),
                        label: const Text('Editar dados do tutor'),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.cardWhite,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: AppColors.borderLight),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Pets sob seus cuidados',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 10),
                    if (pets.isEmpty)
                      const Text(
                        'Nenhum pet cadastrado até o momento.',
                        style: TextStyle(color: AppColors.textMuted),
                      )
                    else
                      ...pets.map(
                        (pet) => ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: const CircleAvatar(
                            backgroundColor: AppColors.softBackground,
                            child: Icon(
                              Icons.pets,
                              color: AppColors.primaryPurple,
                              size: 20,
                            ),
                          ),
                          title: Text(
                            pet.name,
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          subtitle: Text('${pet.species} • ${pet.breed}'),
                          trailing: Text(
                            '${pet.exams.length} exame(s)',
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.textMuted,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}