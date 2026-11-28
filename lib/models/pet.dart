import 'dart:typed_data';
import 'exam_record.dart';

class Pet {
  final String id;
  final String name;
  final String species;
  final String breed;
  final String age;
  final String weight;
  final String photoUrl;
  final Uint8List? photoBytes;
  final List<String> symptomsHistory;
  final List<ExamRecord> exams;

  const Pet({
    required this.id,
    required this.name,
    required this.species,
    required this.breed,
    required this.age,
    required this.weight,
    required this.photoUrl,
    this.photoBytes,
    this.symptomsHistory = const [],
    this.exams = const [],
  });

  Pet copyWith({
    String? id,
    String? name,
    String? species,
    String? breed,
    String? age,
    String? weight,
    String? photoUrl,
    Uint8List? photoBytes,
    List<String>? symptomsHistory,
    List<ExamRecord>? exams,
  }) {
    return Pet(
      id: id ?? this.id,
      name: name ?? this.name,
      species: species ?? this.species,
      breed: breed ?? this.breed,
      age: age ?? this.age,
      weight: weight ?? this.weight,
      photoUrl: photoUrl ?? this.photoUrl,
      photoBytes: photoBytes ?? this.photoBytes,
      symptomsHistory: symptomsHistory ?? this.symptomsHistory,
      exams: exams ?? this.exams,
    );
  }
}