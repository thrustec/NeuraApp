
// ─────────── Auth Response ───────────

class AuthResponse {
  final int? userId;
  final String? adSoyad;
  final String? eposta;
  final String? rolAdi;
  final int? rolId;
  final String accessToken;
  final String refreshToken;

  const AuthResponse({
    this.userId,
    this.adSoyad,
    this.eposta,
    this.rolAdi,
    this.rolId,
    this.accessToken = '',
    this.refreshToken = '',
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    // Supabase RPC get_login_user dönen format:
    // { basarili: true, kullanici: { kullaniciId, ad, soyad, tamAd, eposta, rol, rolId } }
    final kullanici = json['kullanici'] as Map<String, dynamic>?;
    final tokens = json['tokens'] as Map<String, dynamic>?;

    return AuthResponse(
      userId: kullanici?['kullaniciId'] as int? ?? json['userId'] as int?,
      adSoyad: kullanici?['tamAd'] as String? ?? json['adSoyad'] as String?,
      eposta: kullanici?['eposta'] as String? ?? json['eposta'] as String?,
      rolAdi: kullanici?['rol'] as String? ?? json['rolAdi'] as String?,
      rolId: kullanici?['rolId'] as int? ?? json['rolId'] as int?,
      accessToken: tokens?['accessToken'] as String? ?? json['accessToken'] as String? ?? '',
      refreshToken: tokens?['refreshToken'] as String? ?? json['refreshToken'] as String? ?? '',
    );
  }
}

// ─────────── Extensions ───────────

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

  factory Patient.fromJson(Map<String, dynamic> json) {
    return Patient(
      id: json['hastaId'] as int? ?? json['id'] as int? ?? 0,
      doctorId: json['klinisyenId'] as int? ?? json['doctorId'] as int? ?? 0,
      ad: json['ad'] as String? ?? '',
      soyad: json['soyad'] as String? ?? '',
      eposta: json['eposta'] as String?,
    );
  }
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

  /// Supabase'den gelen JSON'ı parse et
  factory Evaluation.fromJson(Map<String, dynamic> json) {
    // notlar alanından parse: symptoms, diagnosis notes etc.
    final rawNotlar = json['notlar'] as String? ?? '';
    final rawSymptoms = json['symptoms'] as List<dynamic>?;

    return Evaluation(
      id: json['degerlendirmeId'] as int? ?? json['evaluationId'] as int? ?? json['id'] as int?,
      doctorId: json['klinisyenId'] as int? ?? json['doctorId'] as int? ?? 0,
      hastaId: json['hastaId'] as int? ?? 0,
      hastaAdSoyad: json['hastaAdSoyad'] as String? ?? '',
      sigaraDurumId: json['sigaraDurumId'] as int?,
      diagnosis: json['diagnosis'] as String? ?? json['hikaye'] as String? ?? '',
      demographicsNote: json['demographicsNote'] as String? ?? json['klinisyenNotlari'] as String? ?? '',
      symptoms: rawSymptoms != null
          ? rawSymptoms.map((e) => e.toString()).toList()
          : <String>[],
      symptomsNote: json['symptomsNote'] as String? ?? '',
      diseaseNote: json['diseaseNote'] as String? ?? '',
      functionalsNote: json['functionalsNote'] as String? ?? '',
      clinicType: json['clinicType'] as String? ?? '',
      olusturmaTarihi: json['degerlendirmeTarihi'] != null
          ? DateTime.tryParse(json['degerlendirmeTarihi'].toString()) ?? DateTime.now()
          : json['olusturmaTarihi'] != null
          ? DateTime.tryParse(json['olusturmaTarihi'].toString()) ?? DateTime.now()
          : DateTime.now(),
      guncellemeTarihi: json['guncellemeTarihi'] != null
          ? DateTime.tryParse(json['guncellemeTarihi'].toString())
          : null,
    );
  }

  /// Yeni kayıt oluşturmak için Supabase PostgREST body
  Map<String, dynamic> toCreateJson() {
    return {
      'hastaId': hastaId,
      'klinisyenId': doctorId,
      'sigaraDurumId': sigaraDurumId,
      'notlar': notlar,
      'hikaye': diagnosis,
      'klinisyenNotlari': demographicsNote,
      'degerlendirmeTarihi': DateTime.now().toIso8601String(),
    };
  }

  /// Güncelleme için Supabase PostgREST body
  Map<String, dynamic> toUpdateJson() {
    return {
      'sigaraDurumId': sigaraDurumId,
      'notlar': notlar,
      'hikaye': diagnosis,
      'klinisyenNotlari': demographicsNote,
    };
  }

  /// Notlar alanı — symptoms + notes birleşik
  String get notlar {
    final parts = <String>[];
    if (symptomsNote.isNotEmpty) parts.add('Semptomlar: $symptomsNote');
    if (diseaseNote.isNotEmpty) parts.add('Hastalık: $diseaseNote');
    if (functionalsNote.isNotEmpty) parts.add('Fonksiyonel: $functionalsNote');
    return parts.join('\n');
  }
}