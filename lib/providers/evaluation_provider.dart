import 'dart:async';
import 'package:flutter/material.dart';
import '../models/evaluation_model.dart';
import '../services/evaluation_service.dart';
import '../services/patient_service.dart';

class EvaluationProvider extends ChangeNotifier {
  EvaluationProvider({required int doctorId}) : _currentDoctorId = doctorId;

  final EvaluationService _evalService = EvaluationService();
  final PatientService _patientService = PatientService();

  int _currentDoctorId;
  int get currentDoctorId => _currentDoctorId;

  void setDoctorId(int doctorId) {
    if (_currentDoctorId == doctorId) return;
    _currentDoctorId = doctorId;
    clearSelection();
    clearFilter();
    _patients.clear();
    _store.clear();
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

  final List<Patient> _patients = [];
  final Map<int, PatientProfile> _profiles = {};
  final List<Evaluation> _store = [];

  List<Patient> get doctorPatients => _patients.toList();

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

      // TODO: Supabase'e kullanici + hasta kaydı oluştur
      // Şimdilik lokal listeye ekle (UI çalışsın diye)
      final nextPatientId = _patients.isEmpty
          ? 1
          : (_patients.map((p) => p.id).reduce((a, b) => a > b ? a : b) + 1);

      final patient = Patient(
        id: nextPatientId,
        doctorId: _currentDoctorId,
        ad: ad.trim(),
        soyad: soyad.trim(),
        eposta: (eposta == null || eposta.trim().isEmpty) ? null : eposta.trim(),
      );

      _patients.add(patient);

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

  Future<void> loadEvaluations() async {
    try {
      listStatus = LoadStatus.loading;
      listError = null;
      notifyListeners();

      // Supabase'den değerlendirmeleri çek
      final results = await _evalService.getByDoctor(_currentDoctorId);
      _store
        ..clear()
        ..addAll(results);

      // Hastaları da yükle
      if (_patients.isEmpty) {
        try {
          final pts = await _patientService.getAll();
          _patients
            ..clear()
            ..addAll(pts);
        } catch (_) {
          // Hasta listesi yüklenemezse devam et
        }
      }

      listStatus = LoadStatus.success;
      notifyListeners();
    } catch (e) {
      listStatus = LoadStatus.error;
      listError = 'Evaluations could not be loaded: $e';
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

      final created = await _evalService.create(
        evaluation.copyWith(doctorId: _currentDoctorId),
      );

      // Hasta adını bul
      final patient = _patients.firstWhere(
            (p) => p.id == evaluation.hastaId,
        orElse: () => Patient(
          id: evaluation.hastaId,
          doctorId: _currentDoctorId,
          ad: 'Hasta',
          soyad: '#${evaluation.hastaId}',
        ),
      );

      _store.add(created.copyWith(
        doctorId: _currentDoctorId,
        hastaAdSoyad: patient.adSoyad,
      ));

      formStatus = LoadStatus.success;
      notifyListeners();
      return true;
    } catch (e) {
      formStatus = LoadStatus.error;
      formError = 'Save failed: $e';
      notifyListeners();
      return false;
    }
  }

  Future<bool> update(int id, Evaluation updated) async {
    try {
      formStatus = LoadStatus.loading;
      formError = null;
      notifyListeners();

      final result = await _evalService.update(id, updated);

      final index = _store.indexWhere((e) => e.id == id);
      if (index != -1) {
        final patient = _patients.firstWhere(
              (p) => p.id == updated.hastaId,
          orElse: () => Patient(
            id: updated.hastaId,
            doctorId: _currentDoctorId,
            ad: 'Hasta',
            soyad: '#${updated.hastaId}',
          ),
        );
        _store[index] = result.copyWith(
          doctorId: _currentDoctorId,
          hastaAdSoyad: patient.adSoyad,
        );
      }

      formStatus = LoadStatus.success;
      notifyListeners();
      return true;
    } catch (e) {
      formStatus = LoadStatus.error;
      formError = 'Update failed: $e';
      notifyListeners();
      return false;
    }
  }

  Future<bool> delete(int id) async {
    try {
      listError = null;

      await _evalService.deleteById(id);

      _store.removeWhere((e) => e.id == id);

      if (selected?.id == id) {
        selected = null;
      }

      notifyListeners();
      return true;
    } catch (e) {
      listError = 'Delete failed: $e';
      notifyListeners();
      return false;
    }
  }
}