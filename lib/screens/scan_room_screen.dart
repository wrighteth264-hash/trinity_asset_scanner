import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../data/supabase_service.dart';
import 'home_screen.dart';

class ScanRoomScreen extends StatefulWidget {
  const ScanRoomScreen({super.key});

  @override
  State<ScanRoomScreen> createState() => _ScanRoomScreenState();
}

class _ScanRoomScreenState extends State<ScanRoomScreen> {
  String? currentRoom;

  void _handleCode(String code) async {
    if (code.length == 5) {
      setState(() => currentRoom = code);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Room set: $code")),
      );
    } else if (code.length == 7 && currentRoom != null) {
      await SupabaseService.saveScan(
        roomCode: currentRoom!,
        assetTag: code,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Asset $code logged")),
      );
    }
  }

  void _showManualEntryDialog() {
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Enter Tag Manually"),
          content: TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: "Enter 5-digit room or 7-digit asset",
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                final value = controller.text.trim();
                Navigator.pop(context);
                _handleCode(value);
              },
              child: const Text("Submit"),
            ),
          ],
        );
      },
    );
  }

  void _finishRoom() {
    if (currentRoom == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("No room selected")),
      );
      return;
    }

    final room = currentRoom!;
    setState(() => currentRoom = null);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Finished room $room")),
    );

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset('assets/trinity_logo.png', height: 32),
            const SizedBox(width: 12),
            const Text("Scan Room & Assets"),
          ],
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 10),
          Text(
            currentRoom == null
                ? "Scan a 5-digit room code"
                : "Room: $currentRoom",
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF7A0019),
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: MobileScanner(
              onDetect: (capture) {
                final code = capture.barcodes.first.rawValue;
                if (code != null) _handleCode(code);
              },
            ),
          ),
          TextButton(
            onPressed: _showManualEntryDialog,
            child: const Text(
              "Enter Tag Manually",
              style: TextStyle(
                color: Color(0xFF7A0019),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: _finishRoom,
              child: const Text("Finish Room"),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
