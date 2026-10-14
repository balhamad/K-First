import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

void main() {
  runApp(const MaterialApp(home: ConnectionCheckPage()));
}

class ConnectionCheckPage extends StatefulWidget {
  const ConnectionCheckPage({super.key});

  @override
  State<ConnectionCheckPage> createState() => _ConnectionCheckPageState();
}

class _ConnectionCheckPageState extends State<ConnectionCheckPage> {
  late Future<void> _future;

  @override
  void initState() {
    super.initState();
    _future = _checkConnection();
  }

  Future<void> _checkConnection() async {
    await dotenv.load(fileName: '.env');
    final supabaseUrl = dotenv.env['SUPABASE_URL']?.trim();
    final supabasePublishableKey =
        dotenv.env['SUPABASE_PUBLISHABLE_KEY']?.trim();

    if (supabaseUrl == null ||
        supabaseUrl.isEmpty ||
        supabasePublishableKey == null ||
        supabasePublishableKey.isEmpty) {
      throw StateError('Set SUPABASE_URL and SUPABASE_PUBLISHABLE_KEY.');
    }

    final response = await http
        .get(
          Uri.parse('$supabaseUrl/auth/v1/settings'),
          headers: {'apikey': supabasePublishableKey},
        )
        .timeout(const Duration(seconds: 15));

    if (response.statusCode != 200) {
      throw Exception(
        'Supabase Auth returned HTTP ${response.statusCode}: ${response.body}',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Supabase connection')),
      body: FutureBuilder<void>(
        future: _future,
        builder: (context, snapshot) {
          final isLoading = snapshot.connectionState == ConnectionState.waiting;
          final error = snapshot.hasError ? snapshot.error.toString() : null;
          final isConnected = !isLoading && error == null;
          final color = isLoading
              ? Theme.of(context).colorScheme.primary
              : isConnected
                  ? Colors.green
                  : Theme.of(context).colorScheme.error;

          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (isLoading)
                    const CircularProgressIndicator()
                  else
                    Icon(
                      isConnected ? Icons.cloud_done : Icons.cloud_off,
                      color: color,
                      size: 64,
                    ),
                  const SizedBox(height: 16),
                  Text(
                    isLoading
                        ? 'Checking Supabase connection...'
                        : isConnected
                            ? 'Supabase Auth is reachable'
                            : 'Supabase Auth check failed',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: color,
                    ),
                  ),
                  if (error != null) ...[
                    const SizedBox(height: 12),
                    Text(error, textAlign: TextAlign.center),
                    const SizedBox(height: 8),
                    const Text(
                      'This check does not create a user or access database '
                      'tables. Verify the URL, publishable key, and network.',
                      textAlign: TextAlign.center,
                    ),
                  ],
                  const SizedBox(height: 24),
                  OutlinedButton.icon(
                    onPressed: isLoading
                        ? null
                        : () {
                            setState(() {
                              _future = _checkConnection();
                            });
                          },
                    icon: const Icon(Icons.refresh),
                    label: const Text('Check again'),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}