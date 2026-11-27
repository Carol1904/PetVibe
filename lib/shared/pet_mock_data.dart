import '../models/pet.dart';
import '../models/exam_record.dart';

class PetMockData {
  static List<Pet> initialPets = [
    const Pet(
      id: '1',
      name: 'Zeus',
      species: 'Cachorro',
      breed: 'Husky Siberiano',
      age: '6 anos',
      weight: '26,5 kg',
      photoUrl: 'assets/images/zeus.jpg',
      symptomsHistory: [
        '15/10/2026 - Check-up anual e atualização de vacinas (V10 e Antirrábica)',
        '12/08/2026 - Leve sensibilidade articular após corrida; recomendado condroprotetor',
      ],
      exams: [
        ExamRecord(
          id: 'ex_101',
          title: 'Hemograma Completo e Bioquímico',
          vetName: 'Dra. Mariana Costa',
          clinicName: 'Clínica Veterinária VetLife',
          date: '15/10/2026',
          fileName: 'hemograma_zeus_out2026.pdf',
          reason: 'Exame de rotina anual para acompanhamento pré-vacinal.',
          vetNotes: 'Todos os parâmetros hematológicos e renais dentro da normalidade. Excelente condição física.',
        ),
        ExamRecord(
          id: 'ex_102',
          title: 'Raio-X Coxofemoral',
          vetName: 'Dr. Rafael Mendes',
          clinicName: 'Centro Diagnóstico PetCare',
          date: '14/08/2026',
          fileName: 'rx_coxofemoral_zeus.pdf',
          reason: 'Avaliação preventiva das articulações pelo porte e idade.',
          vetNotes: 'Articulações preservadas, sem sinais de displasia. Manter atividade física moderada.',
        ),
      ],
    ),
    const Pet(
      id: '2',
      name: 'Luna',
      species: 'Gato',
      breed: 'SRD (Tricolor)',
      age: '3 anos',
      weight: '4,2 kg',
      photoUrl: 'assets/images/luna.jpg',
      symptomsHistory: [
        '03/11/2026 - Consulta de rotina e vermifugação semestral',
        '20/05/2026 - Episódio isolado de bola de pelo; ajustada dieta úmida',
      ],
      exams: [
        ExamRecord(
          id: 'ex_201',
          title: 'Ultrassonografia Abdominal',
          vetName: 'Dra. Camila Alves',
          clinicName: 'Hospital Veterinário Felinos & Cia',
          date: '03/11/2026',
          fileName: 'usg_abdominal_luna_nov2026.pdf',
          reason: 'Check-up preventivo renal e urinário comum em felinos.',
          vetNotes: 'Rins e bexiga com arquitetura preservada, sem presença de cálculos ou sedimento.',
        ),
      ],
    ),
  ];
}