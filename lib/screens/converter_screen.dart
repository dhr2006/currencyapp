// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/currency_providers.dart';
import '../models/conversion_request.dart';

class ConverterScreen extends ConsumerStatefulWidget {
  const ConverterScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<ConverterScreen> createState() => _ConverterScreenState();
}

class _ConverterScreenState extends ConsumerState<ConverterScreen> {
  final _controller = TextEditingController(text: '1');
  String _from = 'USD';
  String _to = 'INR';
  ConversionRequest? _request;

  @override
  Widget build(BuildContext context) {
    final currenciesAsync = ref.watch(currenciesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Currency Converter')),
      body: currenciesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, s) => Center(child: Text('Error: $e')),
        data: (currencies) => Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              TextField(
                controller: _controller,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Amount',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: _from,
                      decoration: const InputDecoration(
                        labelText: 'From',
                        border: OutlineInputBorder(),
                      ),
                      items: currencies
                          .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                          .toList(),
                      onChanged: (v) => setState(() => _from = v!),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: _to,
                      decoration: const InputDecoration(
                        labelText: 'To',
                        border: OutlineInputBorder(),
                      ),
                      items: currencies
                          .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                          .toList(),
                      onChanged: (v) => setState(() => _to = v!),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  final amount = double.tryParse(_controller.text) ?? 0;
                  setState(() {
                    _request = ConversionRequest(
                      from: _from,
                      to: _to,
                      amount: amount,
                    );
                  });
                },
                child: const Text('Convert'),
              ),
              const SizedBox(height: 30),
              if (_request != null)
                Consumer(
                  builder: (context, ref, child) {
                    final async = ref.watch(conversionProvider(_request!));
                    return async.when(
                      loading: () => const CircularProgressIndicator(),
                      error: (e, s) => Text('Error: $e'),
                      data: (result) => Card(
                        color: Colors.purple,
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Text(
                            '${result.toStringAsFixed(2)} $_to',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }
}