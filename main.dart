import 'dart:convert';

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
  late Future<List<Map<String, dynamic>>> _future;

  @override
  void initState() {
    super.initState();
    _future = _fetchUsers();
  }

  Future<List<Map<String, dynamic>>> _fetchUsers() async {
    if (!dotenv.isInitialized) {
      await dotenv.load(fileName: '.env');
    }

    final supabaseUrl = dotenv.env['SUPABASE_URL']?.trim();
    final supabasePublishableKey = dotenv.env['SUPABASE_PUBLISHABLE_KEY']
        ?.trim();

    if (supabaseUrl == null ||
        supabaseUrl.isEmpty ||
        supabasePublishableKey == null ||
        supabasePublishableKey.isEmpty) {
      throw StateError('Set SUPABASE_URL and SUPABASE_PUBLISHABLE_KEY.');
    }

    final response = await http
        .get(
          Uri.parse('$supabaseUrl/rest/v1/User?select=*'),
          headers: {
            'apikey': supabasePublishableKey,
            'Authorization': 'Bearer $supabasePublishableKey',
          },
        )
        .timeout(const Duration(seconds: 15));

    if (response.statusCode != 200) {
      throw Exception(
        'Supabase User query returned HTTP ${response.statusCode}: '
        '${response.body}',
      );
    }

    final rows = jsonDecode(response.body);
    if (rows is! List) {
      throw const FormatException('Supabase returned an unexpected response.');
    }

    return rows.map((row) => Map<String, dynamic>.from(row as Map)).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Supabase User table'),
        actions: [
          IconButton(
            onPressed: _refresh,
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  'Could not read the User table:\n${snapshot.error}',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          final rows = snapshot.data!;
          if (rows.isEmpty) {
            return const Center(
              child: Text('Connected. The User table is empty.'),
            );
          }

          return ListView.builder(
            itemCount: rows.length,
            itemBuilder: (context, index) => Card(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  const JsonEncoder.withIndent('  ').convert(rows[index]),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  void _refresh() {
    setState(() => _future = _fetchUsers());
  }
}
