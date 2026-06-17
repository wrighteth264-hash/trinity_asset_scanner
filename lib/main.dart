import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'screens/login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://bftlkzrgpvccmibaxmea.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImJmdGxrenJncHZjY21pYmF4bWVhIiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODE2NjMxMjEsImV4cCI6MjA5NzIzOTEyMX0.HDpxa0Qtl6CbpQuYt3HdfgJZ-r2rN5h4mjQRF912LFI',
  );

  runApp(const TrinityAssetScanner());
}

class TrinityAssetScanner extends StatelessWidget {
  const TrinityAssetScanner({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Trinity Asset Scanner',
      theme: ThemeData(
        primaryColor: const Color(0xFF7A0019),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF7A0019),
          primary: const Color(0xFF7A0019),
          secondary: const Color(0xFF4A4A4A),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF7A0019),
          foregroundColor: Colors.white,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF7A0019),
            foregroundColor: Colors.white,
            textStyle: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ),
      home: const LoginScreen(),
    );
  }
}
