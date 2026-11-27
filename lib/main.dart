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

class _AppRootFlow extends StatefulWidget {
  const _AppRootFlow();

  @override
  State<_AppRootFlow> createState() => _AppRootFlowState();
}

class _AppRootFlowState extends State<_AppRootFlow> {
  final HomeViewModel _homeViewModel = HomeViewModel();
  bool _isAuthenticated = false;
  bool _isRegisterScreen = false;

  void _openHome() {
    setState(() {
      _isAuthenticated = true;
      _isRegisterScreen = false;
    });
  }

  void _logout() {
    setState(() {
      _isAuthenticated = false;
      _isRegisterScreen = false;
    });
  }

  Future<void> _openNewPet(BuildContext context) async {
    final createdPet = await Navigator.of(context).push<Pet>(
      MaterialPageRoute(
        builder: (_) => NewPetFactory.create(
          onPetCreated: (pet) => Navigator.of(context).pop(pet),
          onCancel: () => Navigator.of(context).pop(),
        ),
      ),
    );

    if (createdPet != null) {
      _homeViewModel.addPet(createdPet);
    }
  }

  Future<ExamRecord?> _openNewExam(BuildContext context) {
    return Navigator.of(context).push<ExamRecord>(
      MaterialPageRoute(
        builder: (_) => NewExamFactory.create(
          onExamCreated: (exam) => Navigator.of(context).pop(exam),
          onCancel: () => Navigator.of(context).pop(),
        ),
      ),
    );
  }

  Future<void> _openPetDetail(BuildContext context, Pet pet) async {
    final updatedPet = await Navigator.of(context).push<Pet>(
      MaterialPageRoute(
        builder: (_) => PetDetailFactory.create(
          pet: pet,
          onRequestAddExam: () => _openNewExam(context),
          onBack: (resultPet) => Navigator.of(context).pop(resultPet),
        ),
      ),
    );

    if (updatedPet != null) {
      _homeViewModel.updatePet(updatedPet);
    }
  }

  @override
  void dispose() {
    _homeViewModel.dispose();
    super.dispose();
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

    return HomeFactory.create(
      viewModel: _homeViewModel,
      onLogout: _logout,
      onAddPet: () => _openNewPet(context),
      onOpenPetDetail: (pet) => _openPetDetail(context, pet),
    );
  }
}