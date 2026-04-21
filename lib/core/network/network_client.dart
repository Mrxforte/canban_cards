import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants/app_constants.dart';
import '../errors/failures.dart';
import '../utils/logger.dart';

class NetworkClient {
  final http.Client client;

  NetworkClient(this.client);

  Future<Map<String, dynamic>> post(
    String endpoint,
    Map<String, dynamic> data,
  ) async {
    try {
      final url = Uri.parse('${AppConstants.baseUrl}$endpoint');
      final headers = {
        'Authorization': 'Bearer ${AppConstants.bearerToken}',
        'Content-Type': 'application/x-www-form-urlencoded',
      };

      final body = data.entries
          .map((e) => '${e.key}=${Uri.encodeComponent(e.value.toString())}')
          .join('&');

      Logger.log('POST $url with body: $body');

      final response = await client.post(url, headers: headers, body: body);

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw ServerFailure('Server error: ${response.statusCode}');
      }
    } catch (e) {
      Logger.error('Network error', e);
      throw NetworkFailure('Network error: $e');
    }
  }
}
