import 'package:flutter/material.dart';
import 'scan_room_screen.dart';
import 'scan_history_screen.dart';
import 'missing_assets_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset('assets/trinity_logo.png', height: 32),
            const SizedBox(width: 12),
            const Text("Trinity ITS Home"),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Image.asset('assets/trinity_logo.png', height: 90),
            const SizedBox(height: 20),
            const Text(
              "Select an Option",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF7A0019),
              ),
            ),
            const SizedBox(height: 30),
            _menuButton(
              context,
              "Scan Room & Assets",
              const ScanRoomScreen(),
            ),
            _menuButton(
              context,
              "Scan History",
              const ScanHistoryScreen(),
            ),
            _menuButton(
              context,
              "Missing Assets",
              const MissingAssetsScreen(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _menuButton(BuildContext context, String text, Widget screen) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: SizedBox(
        width: double.infinity,
        height: 50,
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => screen),
            );
          },
          child: Text(text),
        ),
      ),
    );
  }
}
