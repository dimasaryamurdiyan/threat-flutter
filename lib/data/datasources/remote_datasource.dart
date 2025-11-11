import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:threat/data/models/alert_model.dart';

abstract class RemoteDataSource {
  Future<List<AlertModel>> getAlerts();
}

class RemoteDataSourceImpl implements RemoteDataSource {
  final http.Client client;
  static const String baseUrl = 'https://ochi-mockup.itsecasia.dev';

  RemoteDataSourceImpl({required this.client});

  @override
  Future<List<AlertModel>> getAlerts() async {
    try {
      final response = await client.get(
        Uri.parse('$baseUrl/status'),
        headers: {
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body);
        return jsonList.map((json) => AlertModel.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load alerts: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to fetch alerts: $e');
    }
  }
}