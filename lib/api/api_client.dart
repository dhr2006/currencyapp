import 'dart:convert';
import 'package:http/http.dart' as http;

// Generated-style API Client
class ApiClient {
  final String apiKey = '37028323745a452c91ffc09a';
  final String baseUrl = 'https://v6.exchangerate-api.com/v6';

  Future<Map<String, dynamic>> getLatestRates(String baseCurrency) async {
    final response = await http.get(
      Uri.parse('$baseUrl/$apiKey/latest/$baseCurrency'),
    );
    if (response.statusCode == 200) {
      return json.decode(response.body);
    }
    throw Exception('Failed to load rates');
  }

  Future<List<String>> getSupportedCurrencies() async {
    final response = await http.get(
      Uri.parse('$baseUrl/$apiKey/codes'),
    );
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return (data['supported_codes'] as List)
          .map((e) => e[0].toString())
          .toList();
    }
    throw Exception('Failed to load currencies');
  }
}