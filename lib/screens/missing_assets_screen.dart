import 'package:flutter/material.dart';
import '../data/supabase_service.dart';

class MissingAssetsScreen extends StatelessWidget {
  const MissingAssetsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset('assets/trinity_logo.png', height: 32),
            const SizedBox(width: 12),
            const Text("Missing Assets"),
          ],
        ),
      ),
      body: FutureBuilder(
        future: SupabaseService.getMissingAssets(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text("Error loading missing assets"));
          }

          final assets = snapshot.data ?? [];

          if (assets.isEmpty) {
            return const Center(
              child: Text(
                "No missing assets",
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            );
          }

          return ListView.builder(
            itemCount: assets.length,
            itemBuilder: (context, i) {
              final a = assets[i];
              return ListTile(
                title: Text("Asset: ${a['asset_tag']}"),
                subtitle: Text("Room ID: ${a['room_id'] ?? 'Unknown'}"),
              );
            },
          );
        },
      ),
    );
  }
}
