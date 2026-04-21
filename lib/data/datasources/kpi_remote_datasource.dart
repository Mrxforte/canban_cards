import 'dart:convert';
import 'package:http/http.dart' as http;
import '../dto/kpi_dto.dart';

abstract class KpiRemoteDataSource {
  Future<List<KpiDto>> getKpis();
}

class KpiRemoteDataSourceImpl implements KpiRemoteDataSource {
  final http.Client client;

  KpiRemoteDataSourceImpl({required this.client});

  @override
  Future<List<KpiDto>> getKpis() async {
    final response = await client.get(
      Uri.parse('https://kpi-drive.ru/api/kpis'),
    ); // Assume endpoint

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.map((json) => KpiDto.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load KPIs');
    }
  }
}
