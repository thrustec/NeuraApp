# NeuraApp — Clinical Evaluation Flutter Module

NeuraApp REST API'sine bağlı, **Bearer Token** auth destekli  
klinik değerlendirme (Değerlendirmeler) modülü.

---

## 📁 Dosya Yapısı

```
lib/
├── main.dart                                    # Entry point + Provider setup + Splash
├── utils/
│   ├── api_constants.dart                       # Tüm endpoint URL'leri
│   └── token_storage.dart                       # SharedPreferences token saklama
├── models/
│   └── evaluation_model.dart                    # Evaluation, Patient, SigaraDurum, AuthResponse
├── services/
│   ├── api_client.dart                          # HTTP client + Bearer token injection
│   ├── auth_service.dart                        # Login, logout, token yönetimi
│   ├── evaluation_service.dart                  # CRUD — /api/evaluations
│   └── patient_service.dart                     # GET /api/patients
├── providers/
│   ├── auth_provider.dart                       # Auth state
│   └── evaluation_provider.dart                 # Evaluation state (list, create, update)
├── screens/
│   ├── login_screen.dart                        # Login ekranı
│   └── clinical_evaluation/
│       ├── evaluation_list_screen.dart          # Önceki değerlendirmeler listesi
│       └── evaluation_form_screen.dart          # Kaydet / Güncelle formu
└── widgets/
    └── app_theme.dart                           # Renkler, tipografi, ortak widget'lar
```

---

## 🔌 Gerçek API Eşleşmesi

| Flutter Servisi         | Method | Endpoint                          | Body / Params                          |
|------------------------|--------|-----------------------------------|----------------------------------------|
| `AuthService.login`    | POST   | `/api/auth/login`                 | `{ eposta, sifre }`                    |
| `EvaluationService.getAll` | GET | `/api/evaluations`              | Bearer Token header                    |
| `EvaluationService.getByPatient` | GET | `/api/evaluations/hasta/:id` | —                              |
| `EvaluationService.create` | POST | `/api/evaluations`             | `{ hastaId, sigaraDurumId, notlar }`   |
| `EvaluationService.update` | PUT  | `/api/evaluations/:id`         | `{ notlar }` (+ diğer alanlar)         |
| `PatientService.getAll` | GET   | `/api/patients`                  | Bearer Token header                    |

---

## 🚀 Kurulum

### 1. Bağımlılıkları yükle
```bash
flutter pub get
```

### 2. Base URL (Android emulator için)
`lib/utils/api_constants.dart`:
```dart
static const String baseUrl = 'http://10.0.2.2:3000';
// Fiziksel cihaz: 'http://192.168.1.X:3000'
```

### 3. Projeye entegre et
Dosyaları mevcut Flutter projenizin `lib/` klasörüne kopyalayın.  
`main.dart`'taki `MultiProvider` bloğunu kendi `main.dart`'ınıza ekleyin.

### 4. Çalıştır
```bash
# API'yi başlat
npm run dev   # → localhost:3000

# Flutter uygulamasını çalıştır
flutter run
```

---

## 🔐 Auth Akışı

```
LoginScreen
  └─► POST /api/auth/login { eposta, sifre }
        └─► response.tokens.accessToken
              └─► SharedPreferences'a kaydet
                    └─► Her istekte Authorization: Bearer <token>
```

Token varsa splash ekranı direkt `EvaluationListScreen`'e yönlendirir.

---

## 📋 Form Alanları

API'nin beklediği alanlar (`POST /api/evaluations`):x

| Alan           | Tip    | Zorunlu | Açıklama            |
|----------------|--------|---------|---------------------|
| `hastaId`      | int    | ✅       | Hasta dropdown'dan seçilir |
| `sigaraDurumId`| int    | ❌       | 1=Hiç, 2=Eski, 3=Aktif |
| `notlar`       | string | ✅       | Değerlendirme notları |

`PUT /api/evaluations/:id` için sadece `{ notlar }` gönderilir  
(genişletmek için `toUpdateJson()` metoduna alan ekleyin).

---

## ⚠️ Önemli Notlar

- `usesCleartextTraffic="true"` → sadece geliştirme için. Production'da kaldırın.
- `SigaraDurum.defaults` → ID'ler API'nizdeki gerçek kayıtlarla eşleşmeli.
- Hasta listesi boşsa form, `hastaId`'yi manuel giriş olarak da kabul edebilir.
