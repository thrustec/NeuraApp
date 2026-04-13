import '../models/evaluation_model.dart';
import '../utils/api_constants.dart';
import 'api_client.dart';

class EvaluationService {
  final ApiClient _client;

  EvaluationService({ApiClient? client}) : _client = client ?? ApiClient();

  Future<List<Evaluation>> getAll() async {
    final data = await _client.get(
      '${ApiConstants.evaluations}?order=degerlendirmeTarihi.desc',
    );
    return _parseList(data);
  }

  Future<List<Evaluation>> getByPatient(int hastaId) async {
    final data = await _client.get(ApiConstants.evaluationsByPatient(hastaId));
    return _parseList(data);
  }

  Future<List<Evaluation>> getByDoctor(int klinisyenId) async {
    final data = await _client.get(
      '${ApiConstants.evaluations}?klinisyenId=eq.$klinisyenId&order=degerlendirmeTarihi.desc',
    );
    return _parseList(data);
  }

  Future<Evaluation> create(Evaluation evaluation) async {
    final data = await _client.post(
      ApiConstants.evaluations,
      evaluation.toCreateJson(),
    );

    // PostgREST returns array with Prefer: return=representation
    if (data is List && data.isNotEmpty) {
      return _parseSingle(data[0] as Map<String, dynamic>);
    }
    if (data is Map<String, dynamic>) {
      return _parseSingle(data);
    }
    return evaluation;
  }

  Future<Evaluation> update(int id, Evaluation evaluation) async {
    final data = await _client.put(
      ApiConstants.evaluationById(id),
      evaluation.toUpdateJson(),
    );

    if (data is List && data.isNotEmpty) {
      return _parseSingle(data[0] as Map<String, dynamic>);
    }
    if (data is Map<String, dynamic>) {
      return _parseSingle(data);
    }
    return evaluation;
  }

  Future<void> deleteById(int id) async {
    await _client.delete(ApiConstants.evaluationById(id));
  }

  List<Evaluation> _parseList(dynamic data) {
    if (data == null) return [];

    List<dynamic> list;
    if (data is List) {
      list = data;
    } else if (data is Map) {
      list = data['data'] as List<dynamic>?
          ?? data['evaluations'] as List<dynamic>?
          ?? data['degerlendirmeler'] as List<dynamic>?
          ?? [];
    } else {
      return [];
    }

    return list
        .whereType<Map<String, dynamic>>()
        .map(Evaluation.fromJson)
        .toList();
  }

  Evaluation _parseSingle(Map<String, dynamic> data) {
    final obj = data['data'] as Map<String, dynamic>?
        ?? data['evaluation'] as Map<String, dynamic>?
        ?? data;
    return Evaluation.fromJson(obj);
  }
}