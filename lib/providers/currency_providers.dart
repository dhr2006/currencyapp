import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../api/api_client.dart';
import '../models/conversion_request.dart';

final apiClientProvider = Provider((ref) => ApiClient());

final currenciesProvider = FutureProvider<List<String>>((ref) async {
  final client = ref.watch(apiClientProvider);
  return await client.getSupportedCurrencies();
});

final conversionProvider = FutureProvider.family<double, ConversionRequest>(
  (ref, request) async {
    final client = ref.watch(apiClientProvider);
    final data = await client.getLatestRates(request.from);
    final rate = data['conversion_rates'][request.to];
    return request.amount * rate;
  },
);