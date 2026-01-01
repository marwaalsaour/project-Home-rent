import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class TestConnectionScreen extends StatefulWidget {
  const TestConnectionScreen({super.key});

  @override
  State<TestConnectionScreen> createState() => _TestConnectionScreenState();
}

class _TestConnectionScreenState extends State<TestConnectionScreen> {
  String _result = "Testing...";

  Future<void> _testConnection() async {
    const String baseUrl = "http://192.168.50.178:8000/api";
    try {
      final response = await http.get(Uri.parse("$baseUrl/login"));
      if (response.statusCode == 200) {
        setState(() => _result = "✅ Connected successfully:\n${response.body}");
      } else {
        setState(() => _result = "⚠️ Server error: ${response.statusCode}");
      }
    } catch (e) {
      setState(() => _result = "❌ Connection failed: $e");
    }
  }

  @override
  void initState() {
    super.initState();
    _testConnection();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Test Connection")),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Text(_result, textAlign: TextAlign.center),
        ),
      ),
    );
  }
}
