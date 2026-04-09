import 'dart:async';
import 'package:flutter/material.dart';
import '../models/evaluation_model.dart';

class EvaluationProvider extends ChangeNotifier {
  EvaluationProvider({required int doctorId}) : _currentDoctorId = doctorId;

  int _currentDoctorId;
  int get currentDoctorId => _currentDoctorId;

  void setDoctorId(int doctorId) {
    if (_currentDoctorId == doctorId) return;
    _currentDoctorId = doctorId;
    clearSelection();
    clearFilter();
    notifyListeners();
  }

  LoadStatus listStatus = LoadStatus.idle;
  LoadStatus formStatus = LoadStatus.idle;

  bool get isListLoading => listStatus == LoadStatus.loading;
  bool get isFormLoading => formStatus == LoadStatus.loading;

  String? listError;
  String? formError;

  int? filterHastaId;
  Evaluation? selected;

  final List<Patient> _allPatients = [
    const Patient(
      id: 1,
      doctorId: 1001,
      ad: 'John',
      soyad: 'Doe',
      eposta: 'john@demo.com',
    ),
    const Patient(
      id: 2,
      doctorId: 1001,
      ad: 'Ayşe',
      soyad: 'Kaya',
      eposta: 'ayse@demo.com',
    ),
    const Patient(
      id: 3,
      doctorId: 1001,
      ad: 'Aslı',
      soyad: 'Demir',
      eposta: 'asli@demo.com',
    ),
    const Patient(
      id: 4,
      doctorId: 2002,
      ad: 'Mehmet',
      soyad: 'Yılmaz',
      eposta: 'mehmet@demo.com',
    ),
  ];

  final Map<int, PatientProfile> _profiles = {
    1: const PatientProfile(
      patientId: 1,
      fullName: 'John Doe',
      diagnosis: 'MS (Multiple Sclerosis)',
      height: '178',
      weight: '82',
      birthDate: '12.04.1985',
      education: 'Bachelor\'s',
      maritalStatus: 'Married',
      occupation: 'Software Engineer',
      location: 'Istanbul',
      medicalHistory:
      'Diagnosed with RRMS in 2020. Two relapses since diagnosis. Currently on disease-modifying therapy.',
      caregiver: 'Spouse',
      dominantSide: 'Right',
      complaintDate: '01.06.2020',
      smokingId: 2,
    ),
    2: const PatientProfile(
      patientId: 2,
      fullName: 'Ayşe Kaya',
      diagnosis: 'Parkinson\'s Disease',
      height: '165',
      weight: '61',
      birthDate: '03.01.1996',
      education: 'Master\'s',
      maritalStatus: 'Single',
      occupation: 'Designer',
      location: 'Istanbul / Kadıköy',
      medicalHistory: 'Patient reports tremor and mild balance issues.',
      caregiver: 'Mother',
      dominantSide: 'Right',
      complaintDate: '16.05.2023',
      smokingId: 3,
    ),
    3: const PatientProfile(
      patientId: 3,
      fullName: 'Aslı Demir',
      diagnosis: 'Diabetes',
      height: '170',
      weight: '70',
      birthDate: '18.11.1992',
      education: 'Bachelor\'s',
      maritalStatus: 'Married',
      occupation: 'Teacher',
      location: 'Ankara',
      medicalHistory: 'Type 2 diabetes follow-up with regular medication use.',
      caregiver: 'Husband',
      dominantSide: 'Left',
      complaintDate: '08.02.2022',
      smokingId: 2,
    ),
    4: const PatientProfile(
      patientId: 4,
      fullName: 'Mehmet Yılmaz',
      diagnosis: 'Alzheimer\'s Disease',
      height: '174',
      weight: '76',
      birthDate: '27.09.1961',
      education: 'High School',
      maritalStatus: 'Married',
      occupation: 'Retired',
      location: 'Bursa',
      medicalHistory: 'Short-term memory complaints and orientation issues.',
      caregiver: 'Daughter',
      dominantSide: 'Right',
      complaintDate: '10.08.2024',
      smokingId: 3,
    ),
  };

  final List<Evaluation> _store = [];
  bool _seeded = false;

  List<Patient> get doctorPatients =>
      _allPatients.where((p) => p.doctorId == _currentDoctorId).toList();

  PatientProfile? getProfile(int patientId) => _profiles[patientId];

  List<Patient> searchDoctorPatients(String query) {
    final normalized = query.trim().toLowerCase();
    final patients = doctorPatients;

    if (normalized.isEmpty) return patients;

    return patients.where((p) {
      final fullName = p.adSoyad.toLowerCase();
      final email = (p.eposta ?? '').toLowerCase();
      return fullName.contains(normalized) || email.contains(normalized);
    }).toList();
  }

  Future<Patient?> addPatientWithProfile({
    required String ad,
    required String soyad,
    String? eposta,
    required String diagnosis,
    required String height,
    required String weight,
    required String birthDate,
    required String education,
    required String maritalStatus,
    required String occupation,
    required String location,
    required String medicalHistory,
    required String caregiver,
    required String dominantSide,
    required String complaintDate,
    int? smokingId,
  }) async {
    try {
      formStatus = LoadStatus.loading;
      formError = null;
      notifyListeners();

      await Future.delayed(const Duration(milliseconds: 250));

      final nextPatientId = _allPatients.isEmpty
          ? 1
          : (_allPatients.map((p) => p.id).reduce((a, b) => a > b ? a : b) + 1);

      final patient = Patient(
        id: nextPatientId,
        doctorId: _currentDoctorId,
        ad: ad.trim(),
        soyad: soyad.trim(),
        eposta: (eposta == null || eposta.trim().isEmpty) ? null : eposta.trim(),
      );

      _allPatients.add(patient);

      _profiles[nextPatientId] = PatientProfile(
        patientId: nextPatientId,
        fullName: patient.adSoyad,
        diagnosis: diagnosis.trim(),
        height: height.trim(),
        weight: weight.trim(),
        birthDate: birthDate.trim(),
        education: education.trim(),
        maritalStatus: maritalStatus.trim(),
        occupation: occupation.trim(),
        location: location.trim(),
        medicalHistory: medicalHistory.trim(),
        caregiver: caregiver.trim(),
        dominantSide: dominantSide.trim().isEmpty ? 'Right' : dominantSide.trim(),
        complaintDate: complaintDate.trim(),
        smokingId: smokingId,
      );

      formStatus = LoadStatus.success;
      notifyListeners();
      return patient;
    } catch (_) {
      formStatus = LoadStatus.error;
      formError = 'Patient save failed.';
      notifyListeners();
      return null;
    }
  }

  List<Evaluation> get evaluations {
    final own = _store.where((e) => e.doctorId == _currentDoctorId).toList();

    if (filterHastaId != null) {
      return own.where((e) => e.hastaId == filterHastaId).toList()
        ..sort((a, b) => b.olusturmaTarihi.compareTo(a.olusturmaTarihi));
    }

    own.sort((a, b) => b.olusturmaTarihi.compareTo(a.olusturmaTarihi));
    return own;
  }

  void _seedMockEvaluationsIfNeeded() {
    if (_seeded) return;
    _seeded = true;

    final now = DateTime.now();

    _store.addAll([
      Evaluation(
        id: 1,
        doctorId: 1001,
        hastaId: 1,
        hastaAdSoyad: 'John Doe',
        sigaraDurumId: 2,
        diagnosis: 'MS (Multiple Sclerosis)',
        demographicsNote:
        'Diagnosed with RRMS in 2020. Two relapses since diagnosis. Currently on disease-modifying therapy.',
        symptoms: const ['Fatigue', 'Balance issues', 'Numbness'],
        symptomsNote:
        'Motor: Mild balance difficulty\nSensory: Intermittent numbness\nOther: Fatigue during the day',
        diseaseNote: 'MS, Parkinson, Diabetes, Alzheimer sections were reviewed.',
        functionalsNote: 'Hoehn & Yahr: 2\nBDSS: 0',
        clinicType: 'Neurology',
        olusturmaTarihi: now.subtract(const Duration(days: 2)),
      ),
      Evaluation(
        id: 2,
        doctorId: 1001,
        hastaId: 2,
        hastaAdSoyad: 'Ayşe Kaya',
        sigaraDurumId: 3,
        diagnosis: 'Parkinson\'s Disease',
        demographicsNote: 'Patient reports tremor and mild balance issues.',
        symptoms: const ['Tremor', 'Rigidity', 'Bradykinesia'],
        symptomsNote:
        'Motor: Resting tremor and rigidity\nOther: Mild balance concerns',
        diseaseNote: 'Parkinson\'s disease follow-up was recorded.',
        functionalsNote: 'Hoehn & Yahr: 2\nBDSS: 0',
        clinicType: 'Movement Disorders',
        olusturmaTarihi: now.subtract(const Duration(days: 1)),
      ),
    ]);
  }

  Future<void> loadEvaluations() async {
    try {
      listStatus = LoadStatus.loading;
      listError = null;
      notifyListeners();

      _seedMockEvaluationsIfNeeded();
      await Future.delayed(const Duration(milliseconds: 200));

      listStatus = LoadStatus.success;
      notifyListeners();
    } catch (_) {
      listStatus = LoadStatus.error;
      listError = 'Evaluations could not be loaded.';
      notifyListeners();
    }
  }

  Future<void> refresh() async {
    await loadEvaluations();
  }

  void select(Evaluation evaluation) {
    selected = evaluation;
    notifyListeners();
  }

  void clearSelection() {
    selected = null;
    notifyListeners();
  }

  void clearFilter() {
    filterHastaId = null;
    notifyListeners();
  }

  void setFilterHastaId(int? value) {
    filterHastaId = value;
    notifyListeners();
  }

  void resetFormStatus() {
    formStatus = LoadStatus.idle;
    formError = null;
    notifyListeners();
  }

  Future<bool> create(Evaluation evaluation) async {
    try {
      formStatus = LoadStatus.loading;
      formError = null;
      notifyListeners();

      await Future.delayed(const Duration(milliseconds: 250));

      final newId = _store.isEmpty
          ? 1
          : (_store.map((e) => e.id ?? 0).reduce((a, b) => a > b ? a : b) + 1);

      final patient = doctorPatients.firstWhere(
            (p) => p.id == evaluation.hastaId,
        orElse: () => throw Exception('Patient not found for current doctor'),
      );

      _store.add(
        evaluation.copyWith(
          id: newId,
          doctorId: _currentDoctorId,
          hastaAdSoyad: patient.adSoyad,
          olusturmaTarihi: DateTime.now(),
          guncellemeTarihi: null,
        ),
      );

      formStatus = LoadStatus.success;
      notifyListeners();
      return true;
    } catch (_) {
      formStatus = LoadStatus.error;
      formError = 'Save failed.';
      notifyListeners();
      return false;
    }
  }

  Future<bool> update(int id, Evaluation updated) async {
    try {
      formStatus = LoadStatus.loading;
      formError = null;
      notifyListeners();

      await Future.delayed(const Duration(milliseconds: 250));

      final index = _store.indexWhere(
            (e) => e.id == id && e.doctorId == _currentDoctorId,
      );

      if (index == -1) {
        formStatus = LoadStatus.error;
        formError = 'Record not found.';
        notifyListeners();
        return false;
      }

      final patient = doctorPatients.firstWhere(
            (p) => p.id == updated.hastaId,
        orElse: () => throw Exception('Patient not found for current doctor'),
      );

      final original = _store[index];

      _store[index] = updated.copyWith(
        id: id,
        doctorId: _currentDoctorId,
        hastaAdSoyad: patient.adSoyad,
        olusturmaTarihi: original.olusturmaTarihi,
        guncellemeTarihi: DateTime.now(),
      );

      formStatus = LoadStatus.success;
      notifyListeners();
      return true;
    } catch (_) {
      formStatus = LoadStatus.error;
      formError = 'Update failed.';
      notifyListeners();
      return false;
    }
  }

  Future<bool> delete(int id) async {
    try {
      listError = null;
      await Future.delayed(const Duration(milliseconds: 180));

      final before = _store.length;
      _store.removeWhere(
            (e) => e.id == id && e.doctorId == _currentDoctorId,
      );

      if (selected?.id == id) {
        selected = null;
      }

      if (_store.length == before) {
        listError = 'Record not found.';
        notifyListeners();
        return false;
      }

      notifyListeners();
      return true;
    } catch (_) {
      listError = 'Delete failed.';
      notifyListeners();
      return false;
    }
  }
}