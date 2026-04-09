
extension PatientProfileX on PatientProfile {
  String get smokingLabel {
    if (smokingId == null) return '';

    for (final item in SigaraDurum.defaults) {
      if (item.id == smokingId) return item.ad;
    }

    return '';
  }
}

enum LoadStatus { idle, loading, success, error }

class Patient {
  final int id;
  final int doctorId;
  final String ad;
  final String soyad;
  final String? eposta;

  const Patient({
    required this.id,
    required this.doctorId,
    required this.ad,
    required this.soyad,
    this.eposta,
  });

  String get adSoyad => '$ad $soyad';
}

class SigaraDurum {
  final int id;
  final String ad;

  const SigaraDurum({
    required this.id,
    required this.ad,
  });

  static const defaults = <SigaraDurum>[
    SigaraDurum(id: 1, ad: 'Smoker'),
    SigaraDurum(id: 2, ad: 'Non-smoker'),
    SigaraDurum(id: 3, ad: 'Former smoker'),
  ];
}

class PatientProfile {
  final int patientId;
  final String fullName;
  final String diagnosis;
  final String height;
  final String weight;
  final String birthDate;
  final String education;
  final String maritalStatus;
  final String occupation;
  final String location;
  final String medicalHistory;
  final String caregiver;
  final String dominantSide;
  final String complaintDate;
  final int? smokingId;

  const PatientProfile({
    required this.patientId,
    required this.fullName,
    required this.diagnosis,
    required this.height,
    required this.weight,
    required this.birthDate,
    required this.education,
    required this.maritalStatus,
    required this.occupation,
    required this.location,
    required this.medicalHistory,
    required this.caregiver,
    required this.dominantSide,
    required this.complaintDate,
    this.smokingId,
  });
}

class Evaluation {
  final int? id;
  final int doctorId;
  final int hastaId;
  final String hastaAdSoyad;
  final int? sigaraDurumId;
  final String diagnosis;
  final String demographicsNote;
  final List<String> symptoms;
  final String symptomsNote;
  final String diseaseNote;
  final String functionalsNote;
  final String clinicType;
  final DateTime olusturmaTarihi;
  final DateTime? guncellemeTarihi;

  const Evaluation({
    this.id,
    required this.doctorId,
    required this.hastaId,
    required this.hastaAdSoyad,
    required this.sigaraDurumId,
    required this.diagnosis,
    required this.demographicsNote,
    required this.symptoms,
    required this.symptomsNote,
    required this.diseaseNote,
    required this.functionalsNote,
    required this.clinicType,
    required this.olusturmaTarihi,
    this.guncellemeTarihi,
  });

  Evaluation copyWith({
    int? id,
    int? doctorId,
    int? hastaId,
    String? hastaAdSoyad,
    int? sigaraDurumId,
    String? diagnosis,
    String? demographicsNote,
    List<String>? symptoms,
    String? symptomsNote,
    String? diseaseNote,
    String? functionalsNote,
    String? clinicType,
    DateTime? olusturmaTarihi,
    DateTime? guncellemeTarihi,
  }) {
    return Evaluation(
      id: id ?? this.id,
      doctorId: doctorId ?? this.doctorId,
      hastaId: hastaId ?? this.hastaId,
      hastaAdSoyad: hastaAdSoyad ?? this.hastaAdSoyad,
      sigaraDurumId: sigaraDurumId ?? this.sigaraDurumId,
      diagnosis: diagnosis ?? this.diagnosis,
      demographicsNote: demographicsNote ?? this.demographicsNote,
      symptoms: symptoms ?? this.symptoms,
      symptomsNote: symptomsNote ?? this.symptomsNote,
      diseaseNote: diseaseNote ?? this.diseaseNote,
      functionalsNote: functionalsNote ?? this.functionalsNote,
      clinicType: clinicType ?? this.clinicType,
      olusturmaTarihi: olusturmaTarihi ?? this.olusturmaTarihi,
      guncellemeTarihi: guncellemeTarihi ?? this.guncellemeTarihi,
    );
  }

  bool get hasSymptoms => symptoms.isNotEmpty;
}