import 'package:flutter/material.dart';
import '../data/supabase_service.dart';

class ScanHistoryScreen extends StatelessWidget {
  const ScanHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset('assets/trinity_logo.png', height: 32),
            const SizedBox(width: 12),
            const Text("Scan History"),
          ],
        ),
      ),
      body: FutureBuilder(
        future: SupabaseService.getScanHistory(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text("Error loading history"));
          }

          final logs = snapshot.data ?? [];

          if (logs.isEmpty) {
            return const Center(
              child: Text(
                "No scan history yet",
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            );
          }

          return ListView.builder(
            itemCount: logs.length,
            itemBuilder: (context, i) {
              final log = logs[i];
              return ListTile(
                title: Text("Asset: ${log['asset_tag']}"),
                subtitle: Text("Room: ${log['room_code']}"),
                trailing: Text(log['scanned_at'] ?? ""),
              );
            },
          );
        },
      ),
    );
  }
}
