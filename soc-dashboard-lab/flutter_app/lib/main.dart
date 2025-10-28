import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SOC Dashboard',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const AlertsPage(),
    );
  }
}

class AlertsPage extends StatefulWidget {
  const AlertsPage({super.key});

  @override
  State<AlertsPage> createState() => _AlertsPageState();
}

class _AlertsPageState extends State<AlertsPage> {
  bool loading = true;
  String? error;
  List<dynamic> alerts = [];

  @override
  void initState() {
    super.initState();
    fetchAlerts();
  }

  Future<void> fetchAlerts() async {
    setState(() { loading = true; error = null; });
    try {
      // Adjust the URL/port if you changed the backend port
      final res = await http.get(Uri.parse('http://localhost:8000/api/alerts'));
      if (res.statusCode == 200) {
        final data = json.decode(res.body);
        setState(() {
          alerts = data['alerts'] ?? [];
          loading = false;
        });
      } else {
        setState(() {
          error = 'HTTP ${res.statusCode}: ${res.reasonPhrase}';
          loading = false;
        });
      }
    } catch (e) {
      setState(() { error = e.toString(); loading = false; });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SOC Alerts'),
        actions: [
          IconButton(onPressed: fetchAlerts, icon: const Icon(Icons.refresh))
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: loading
            ? const Center(child: CircularProgressIndicator())
            : error != null
                ? Center(child: Text(error!))
                : ListView.separated(
                    itemCount: alerts.length,
                    separatorBuilder: (_, __) => const Divider(),
                    itemBuilder: (context, i) {
                      final a = alerts[i];
                      final text = a.toString();
                      return ListTile(
                        title: Text('Alert #${i + 1}'),
                        subtitle: Text(text, maxLines: 3, overflow: TextOverflow.ellipsis),
                        onTap: () {
                          showDialog(
                            context: context,
                            builder: (_) => AlertDialog(
                              title: Text('Alert #${i + 1}'),
                              content: SingleChildScrollView(child: Text(text)),
                              actions: [
                                TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close'))
                              ],
                            ),
                          );
                        },
                      );
                    },
                  ),
      ),
    );
  }
}
