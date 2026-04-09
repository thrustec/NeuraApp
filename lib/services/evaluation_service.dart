import '../models/evaluation_model.dart';
import '../utils/api_constants.dart';
import 'api_client.dart';

class EvaluationService {
  static const bool useMock = true;

  final ApiClient _client;

  EvaluationService({ApiClient? client}) : _client = client ?? ApiClient();

  List<Evaluation> _mockEvaluations() {
    final now = DateTime.now();
    return [
      Evaluation.fromJson({
        'evaluationId': 101,
        'id': 101,
        'hastaId': 1,
        'hastaAdSoyad': 'Ayşe Kaya',
        'sigaraDurumId': 1,
        'notlar': 'İlk mock değerlendirme',
        'olusturmaTarihi': now.toIso8601String(),
      }),
      Evaluation.fromJson({
        'evaluationId': 102,
        'id': 102,
        'hastaId': 1,
        'hastaAdSoyad': 'Ayşe Kaya',
        'sigaraDurumId': 2,
        'notlar': 'İkinci mock değerlendirme',
        'olusturmaTarihi': now.subtract(const Duration(days: 3)).toIso8601String(),
      }),
      Evaluation.fromJson({
        'evaluationId': 103,
        'id': 103,
        'hastaId': 2,
        'hastaAdSoyad': 'Mehmet Demir',
        'sigaraDurumId': 3,
        'notlar': 'Farklı hasta için mock kayıt',
        'olusturmaTarihi': now.subtract(const Duration(days: 7)).toIso8601String(),
      }),
    ];
  }

  Future<List<Evaluation>> getAll() async {
    if (useMock) {
      await Future.delayed(const Duration(milliseconds: 500));
      return _mockEvaluations();
    }

    final data = await _client.get(ApiConstants.evaluations);
    return _parseList(data);
  }

  Future<List<Evaluation>> getByPatient(int hastaId) async {
    if (useMock) {
      await Future.delayed(const Duration(milliseconds: 400));
      return _mockEvaluations().where((e) => e.hastaId == hastaId).toList();
    }

    final data = await _client.get(ApiConstants.evaluationsByPatient(hastaId));
    return _parseList(data);
  }

  Future<Evaluation> create(Evaluation evaluation) async {
    if (useMock) {
      await Future.delayed(const Duration(milliseconds: 500));
      return Evaluation.fromJson({
        'evaluationId': 999,
        'id': 999,
        'hastaId': evaluation.hastaId,
        'hastaAdSoyad': 'Mock Hasta',
        'sigaraDurumId': evaluation.sigaraDurumId,
        'notlar': evaluation.notlar,
        'olusturmaTarihi': DateTime.now().toIso8601String(),
      });
    }

    final data = await _client.post(
      ApiConstants.evaluations,
      evaluation.toCreateJson(),
    ) as Map<String, dynamic>;

    return _parseSingle(data);
  }

  Future<Evaluation> update(int id, Evaluation evaluation) async {
    if (useMock) {
      await Future.delayed(const Duration(milliseconds: 500));
      return Evaluation.fromJson({
        'evaluationId': id,
        'id': id,
        'hastaId': evaluation.hastaId,
        'hastaAdSoyad': 'Mock Hasta',
        'sigaraDurumId': evaluation.sigaraDurumId,
        'notlar': evaluation.notlar,
        'olusturmaTarihi': DateTime.now().toIso8601String(),
      });
    }

    final data = await _client.put(
      ApiConstants.evaluationById(id),
      evaluation.toUpdateJson(),
    ) as Map<String, dynamic>;

    return _parseSingle(data);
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