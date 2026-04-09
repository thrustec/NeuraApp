// lib/services/patient_service.dart

import '../models/evaluation_model.dart';
import '../utils/api_constants.dart';
import 'api_client.dart';

class PatientService {
  final ApiClient _client;

  PatientService({ApiClient? client}) : _client = client ?? ApiClient();

  Future<List<Patient>> getAll() async {
    final data = await _client.get(ApiConstants.patients);

    if (data == null) return [];

    List<dynamic> list;
    if (data is List) {
      list = data;
    } else if (data is Map) {
      list = data['data']     as List<dynamic>?
          ?? data['patients'] as List<dynamic>?
          ?? data['hastalar'] as List<dynamic>?
          ?? [];
    } else {
      return [];
    }

    return list
        .whereType<Map<String, dynamic>>()
        .map(Patient.fromJson)
        .toList();
  }
}
