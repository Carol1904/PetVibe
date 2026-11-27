class ExamRecord {
  final String id;
  final String title;
  final String vetName;
  final String clinicName;
  final String date;
  final String fileName;
  final String? reason;
  final String? vetNotes;

  const ExamRecord({
    required this.id,
    required this.title,
    required this.vetName,
    required this.clinicName,
    required this.date,
    required this.fileName,
    this.reason,
    this.vetNotes,
  });
}