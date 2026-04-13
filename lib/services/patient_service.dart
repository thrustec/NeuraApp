// lib/services/patient_service.dart

import '../models/evaluation_model.dart';
import '../utils/api_constants.dart';
import 'api_client.dart';

class PatientService {
  final ApiClient _client;

  PatientService({ApiClient? client}) : _client = client ?? ApiClient();

  /// Tüm hastaları getir (kullanicilar join ile ad/soyad/eposta alır)
  Future<List<Patient>> getAll() async {
    // PostgREST: hastalar tablosundan select, kullanicilar ile embed
    final data = await _client.get(
      '${ApiConstants.patients}?select=hastaId,kullaniciId,kullanicilar!inner(ad,soyad,eposta)&order=hastaId.asc',
    );

    if (data == null) return [];

    List<dynamic> list;
    if (data is List) {
      list = data;
    } else {
      return [];
    }

    return list.whereType<Map<String, dynamic>>().map((json) {
      final k = json['kullanicilar'] as Map<String, dynamic>? ?? {};
      return Patient(
        id: json['hastaId'] as int? ?? 0,
        doctorId: 0, // klinisyen bilgisi degerlendirmeler'de
        ad: k['ad'] as String? ?? '',
        soyad: k['soyad'] as String? ?? '',
        eposta: k['eposta'] as String?,
      );
    }).toList();
  }

  /// Belirli klinisyenin hastalarını getir (degerlendirmeler üzerinden)
  Future<List<Patient>> getByDoctor(int klinisyenId) async {
    // klinisyenin değerlendirme yaptığı hastaları bul
    final data = await _client.get(
      '${ApiConstants.evaluations}?klinisyenId=eq.$klinisyenId&select=hastaId&order=hastaId.asc',
    );

    if (data == null || data is! List || data.isEmpty) {
      // Fallback: tüm hastaları döndür
      return getAll();
    }

    // Benzersiz hastaId'leri topla
    final hastaIds = <int>{};
    for (final row in data) {
      if (row is Map<String, dynamic>) {
        final id = row['hastaId'] as int?;
        if (id != null) hastaIds.add(id);
      }
    }

    if (hastaIds.isEmpty) return getAll();

    // İlgili hastaları çek
    final idsFilter = hastaIds.map((id) => 'hastaId.eq.$id').join(',');
    final patientData = await _client.get(
      '${ApiConstants.patients}?or=($idsFilter)&select=hastaId,kullaniciId,kullanicilar!inner(ad,soyad,eposta)',
    );

    if (patientData == null || patientData is! List) return [];

    return patientData.whereType<Map<String, dynamic>>().map((json) {
      final k = json['kullanicilar'] as Map<String, dynamic>? ?? {};
      return Patient(
        id: json['hastaId'] as int? ?? 0,
        doctorId: klinisyenId,
        ad: k['ad'] as String? ?? '',
        soyad: k['soyad'] as String? ?? '',
        eposta: k['eposta'] as String?,
      );
    }).toList();
  }

  /// Yeni hasta oluştur
  Future<Patient?> createPatient({
    required int kullaniciId,
    int? cinsiyetId,
    int? medeniDurumId,
    int? egitimDurumId,
    int? meslekId,
    int? sigaraDurumId,
    int? baskinId,
    String? dogumTarihi,
    String? telefonNo,
    String? adres,
    String? boy,
    String? kilo,
  }) async {
    final body = <String, dynamic>{
      'kullaniciId': kullaniciId,
    };
    if (cinsiyetId != null) body['cinsiyetId'] = cinsiyetId;
    if (medeniDurumId != null) body['medeniDurumId'] = medeniDurumId;
    if (egitimDurumId != null) body['egitimDurumId'] = egitimDurumId;
    if (meslekId != null) body['meslekId'] = meslekId;
    if (sigaraDurumId != null) body['sigaraDurumId'] = sigaraDurumId;
    if (baskinId != null) body['baskinId'] = baskinId;
    if (dogumTarihi != null) body['dogumTarihi'] = dogumTarihi;
    if (telefonNo != null) body['telefonNo'] = telefonNo;
    if (adres != null) body['adres'] = adres;
    if (boy != null) body['boy'] = double.tryParse(boy);
    if (kilo != null) body['kilo'] = double.tryParse(kilo);

    final data = await _client.post(ApiConstants.patients, body);

    if (data is List && data.isNotEmpty) {
      final json = data[0] as Map<String, dynamic>;
      return Patient(
        id: json['hastaId'] as int? ?? 0,
        doctorId: 0,
        ad: '',
        soyad: '',
      );
    }
    return null;
  }
}
