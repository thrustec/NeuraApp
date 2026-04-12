// lib/services/mock_data.dart

// Bu dosya, gerçek veritabanından (PostgreSQL) gelecek olan verilerin
// SQL şemasına birebir uygun mock karşılıklarını içerir.

// Gerçek implementasyonda bu listeler bir repository/service sınıfından
// HTTP veya doğrudan veritabanı bağlantısıyla doldurulacaktır.

import '../models/patient.dart';
import '../models/comparison_result.dart';
import '../models/agenda_item.dart';

// ---------------------------------------------------------------------------
// HASTALAR
// ---------------------------------------------------------------------------

List<Patient> allPatients = [
  // --- John Doe (hastaId: 1, kullaniciId: 101) ---
  Patient.fromMap(
    {
      'hastaId': 1,
      'kullaniciId': 101,
      'ad': 'John',
      'soyad': 'Doe',
      'hastalikAdi': 'Multipl Skleroz (MS)',
      'aktifMi': true,
      'fotoUrl': null,
    },
    [
      EvaluationDate.fromMap(
        {
          'degerlendirmeId': 1,
          'degerlendirmeTarihi': '2024-12-01T09:00:00',
          'notlar': 'İlk Klinisyen Muayene',
        },
        [
          TestResult.fromMap({
            'testSonucId': 1,
            'testId': 10,
            'testAdi': 'Mini Mental Testi',
            'olculenDeger': 24.0,
            'maxDeger': 30.0,
            'birim': 'Puan',
            'isLowerBetter': false,
          }),
          TestResult.fromMap({
            'testSonucId': 2,
            'testId': 20,
            'testAdi': 'UPDRS Motor',
            'olculenDeger': 24.0,
            'maxDeger': 199.0,
            'birim': 'Puan',
            'isLowerBetter': true,
          }),
          TestResult.fromMap({
            'testSonucId': 3,
            'testId': 30,
            'testAdi': 'EDSS Skoru',
            'olculenDeger': 4.5,
            'maxDeger': 10.0,
            'birim': 'Seviye',
            'isLowerBetter': true,
          }),
        ],
      ),
      EvaluationDate.fromMap(
        {
          'degerlendirmeId': 2,
          'degerlendirmeTarihi': '2024-02-15T10:00:00',
          'notlar': 'Aylık Takip',
        },
        [
          TestResult.fromMap({
            'testSonucId': 4,
            'testId': 10,
            'testAdi': 'Mini Mental Testi',
            'olculenDeger': 26.0,
            'maxDeger': 30.0,
            'birim': 'Puan',
            'isLowerBetter': false,
          }),
          TestResult.fromMap({
            'testSonucId': 5,
            'testId': 20,
            'testAdi': 'UPDRS Motor',
            'olculenDeger': 28.0,
            'maxDeger': 199.0,
            'birim': 'Puan',
            'isLowerBetter': true,
          }),
          TestResult.fromMap({
            'testSonucId': 6,
            'testId': 30,
            'testAdi': 'EDSS Skoru',
            'olculenDeger': 4.0,
            'maxDeger': 10.0,
            'birim': 'Seviye',
            'isLowerBetter': true,
          }),
        ],
      ),
    ],
  ),

  // --- Frank Red (hastaId: 2, kullaniciId: 102) ---
  Patient.fromMap(
    {
      'hastaId': 2,
      'kullaniciId': 102,
      'ad': 'Frank',
      'soyad': 'Red',
      'hastalikAdi': 'Multipl Skleroz (MS)',
      'aktifMi': true,
      'fotoUrl': null,
    },
    [
      EvaluationDate.fromMap(
        {
          'degerlendirmeId': 4,
          'degerlendirmeTarihi': '2024-01-10T08:30:00',
          'notlar': 'Başlangıç Kontrolü',
        },
        [
          TestResult.fromMap({
            'testSonucId': 7,
            'testId': 40,
            'testAdi': 'ALSFRS-R',
            'olculenDeger': 40.0,
            'maxDeger': 48.0,
            'birim': 'Puan',
            'isLowerBetter': false,
          }),
          TestResult.fromMap({
            'testSonucId': 8,
            'testId': 10,
            'testAdi': 'Mini Mental Testi',
            'olculenDeger': 22.0,
            'maxDeger': 30.0,
            'birim': 'Puan',
            'isLowerBetter': false,
          }),
        ],
      ),
      EvaluationDate.fromMap(
        {
          'degerlendirmeId': 5,
          'degerlendirmeTarihi': '2024-12-05T09:00:00',
          'notlar': '6. Ay Değerlendirmesi',
        },
        [
          TestResult.fromMap({
            'testSonucId': 9,
            'testId': 40,
            'testAdi': 'ALSFRS-R',
            'olculenDeger': 38.0,
            'maxDeger': 48.0,
            'birim': 'Puan',
            'isLowerBetter': false,
          }),
          TestResult.fromMap({
            'testSonucId': 10,
            'testId': 10,
            'testAdi': 'Mini Mental Testi',
            'olculenDeger': 20.0,
            'maxDeger': 30.0,
            'birim': 'Puan',
            'isLowerBetter': false,
          }),
        ],
      ),
    ],
  ),

  // --- Lily Rose (hastaId: 3, kullaniciId: 103) ---
  Patient.fromMap(
    {
      'hastaId': 3,
      'kullaniciId': 103,
      'ad': 'Lily',
      'soyad': 'Rose',
      'hastalikAdi': 'Parkinson',
      'aktifMi': true,
      'fotoUrl': null,
    },
    [
      EvaluationDate.fromMap(
        {
          'degerlendirmeId': 6,
          'degerlendirmeTarihi': '2024-02-20T08:00:00',
          'notlar': 'Tanı Testleri',
        },
        [
          TestResult.fromMap({
            'testSonucId': 11,
            'testId': 20,
            'testAdi': 'UPDRS Motor',
            'olculenDeger': 30.0,
            'maxDeger': 199.0,
            'birim': 'Puan',
            'isLowerBetter': true,
          }),
          TestResult.fromMap({
            'testSonucId': 12,
            'testId': 10,
            'testAdi': 'Mini Mental Testi',
            'olculenDeger': 28.0,
            'maxDeger': 30.0,
            'birim': 'Puan',
            'isLowerBetter': false,
          }),
        ],
      ),
      EvaluationDate.fromMap(
        {
          'degerlendirmeId': 7,
          'degerlendirmeTarihi': '2024-03-25T08:00:00',
          'notlar': 'Takip Analizi',
        },
        [
          TestResult.fromMap({
            'testSonucId': 13,
            'testId': 20,
            'testAdi': 'UPDRS Motor',
            'olculenDeger': 35.0,
            'maxDeger': 199.0,
            'birim': 'Puan',
            'isLowerBetter': true,
          }),
          TestResult.fromMap({
            'testSonucId': 14,
            'testId': 10,
            'testAdi': 'Mini Mental Testi',
            'olculenDeger': 27.0,
            'maxDeger': 30.0,
            'birim': 'Puan',
            'isLowerBetter': false,
          }),
        ],
      ),
    ],
  ),
];

// ---------------------------------------------------------------------------
// AJANDA ÖĞELERİ (toplantilar)
// ---------------------------------------------------------------------------


final List<AgendaItem> patientAgendaMock = [
  // --- John Doe (hastaId: 1) ---
  AgendaItem.fromMap({
    'toplantiId': 101,
    'hastaId': 1,
    // Pazartesi = dayIndex 0
    'baslangicZamani': '2025-01-06T09:00:00',
    'baslik': 'Sabah Egzersizi',
    'durum': 'Planlandı',
    'kategori': 'Egzersiz',
    'notlar': 'Günlük mobilite ve esneme hareketleri.',
    'tamamlandiMi': true,
  }),
  AgendaItem.fromMap({
    'toplantiId': 102,
    'hastaId': 1,
    // Pazartesi = dayIndex 0
    'baslangicZamani': '2025-01-06T11:30:00',
    'baslik': 'Dr. Ahmet Yılmaz',
    'durum': 'Planlandı',
    'kategori': 'Randevu',
    'notlar': 'Klinik muayene ve ilaç kontrolü.',
    'tamamlandiMi': false,
  }),
  AgendaItem.fromMap({
    'toplantiId': 103,
    'hastaId': 1,
    // Perşembe = dayIndex 3
    'baslangicZamani': '2025-01-09T14:00:00',
    'baslik': 'Bilişsel Test',
    'durum': 'Beklemede',
    'kategori': 'Değerlendirme',
    'notlar': 'Haftalık dikkat ve odaklanma oyunu.',
    'tamamlandiMi': false,
  }),

  // --- Frank Red (hastaId: 2) ---
  AgendaItem.fromMap({
    'toplantiId': 201,
    'hastaId': 2,
    // Salı = dayIndex 1
    'baslangicZamani': '2025-01-07T10:00:00',
    'baslik': 'Fizyoterapi',
    'durum': 'Planlandı',
    'kategori': 'Terapi',
    'notlar': 'Kas güçlendirme seansı.',
    'tamamlandiMi': false,
  }),
  AgendaItem.fromMap({
    'toplantiId': 202,
    'hastaId': 2,
    // Cuma = dayIndex 4
    'baslangicZamani': '2025-01-10T14:00:00',
    'baslik': 'Beslenme Danışmanlığı',
    'durum': 'Planlandı',
    'kategori': 'Diyet',
    'notlar': 'Öğün planlaması.',
    'tamamlandiMi': false,
  }),

  // --- Lily Rose (hastaId: 3) ---
  AgendaItem.fromMap({
    'toplantiId': 301,
    'hastaId': 3,
    // Çarşamba = dayIndex 2
    'baslangicZamani': '2025-01-08T08:30:00',
    'baslik': 'Denge Yürüyüşü',
    'durum': 'Planlandı',
    'kategori': 'Egzersiz',
    'notlar': 'Parkur çalışması.',
    'tamamlandiMi': false,
  }),
  AgendaItem.fromMap({
    'toplantiId': 302,
    'hastaId': 3,
    // Cumartesi = dayIndex 5
    'baslangicZamani': '2025-01-11T16:00:00',
    'baslik': 'Bilişsel Oyunlar',
    'durum': 'Planlandı',
    'kategori': 'Zihin',
    'notlar': 'Hafıza güçlendirme.',
    'tamamlandiMi': false,
  }),
];