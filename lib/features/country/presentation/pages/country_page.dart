import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/country_cubit.dart';

class CountryPage extends StatefulWidget {
  const CountryPage({super.key});

  @override
  State<CountryPage> createState() => _CountryPageState();
}

class _CountryPageState extends State<CountryPage> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Country Lookup')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _controller,
              textCapitalization: TextCapitalization.characters,
              decoration: const InputDecoration(
                labelText: 'Country code (e.g. US)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                final code = _controller.text.trim();
                if (code.isNotEmpty) {
                  context.read<CountryCubit>().fetch(code);
                }
              },
              child: const Text('Look up'),
            ),
            const SizedBox(height: 24),
            BlocBuilder<CountryCubit, CountryState>(
              builder: (context, state) {
                return switch (state) {
                  CountryInitial() => const SizedBox.shrink(),
                  CountryLoading() =>
                    const Center(child: CircularProgressIndicator()),
                  CountryLoaded(:final country) => Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${country.emoji}  ${country.name}',
                              style: Theme.of(context).textTheme.headlineSmall,
                            ),
                            if (country.capital != null)
                              Text('Capital: ${country.capital}'),
                            if (country.currency != null)
                              Text('Currency: ${country.currency}'),
                          ],
                        ),
                      ),
                    ),
                  CountryError(:final message) => Text(
                      'Error: $message',
                      style: TextStyle(
                          color: Theme.of(context).colorScheme.error),
                    ),
                };
              },
            ),
          ],
        ),
      ),
    );
  }
}
