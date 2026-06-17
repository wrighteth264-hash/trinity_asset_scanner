import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  static final _db = Supabase.instance.client;

  // ------------------------------------------------------------
  // SAVE SCAN
  // ------------------------------------------------------------
  static Future<void> saveScan({
    required String roomCode,
    required String assetTag,
  }) async {
    try {
      // Insert into scan_logs
      await _db.from('scan_logs').insert({
        'room_code': roomCode,
        'asset_tag': assetTag,
        'scanned_by': 'Technician',
      });

      print("✅ scan_logs insert OK");
    } catch (e) {
      print("❌ ERROR inserting into scan_logs: $e");
    }

    try {
      // Convert roomCode to int for room_id
      int? roomId = int.tryParse(roomCode);

      await _db
          .from('assets')
          .update({
            'room_id': roomId,
            'last_scanned_at': DateTime.now().toIso8601String(),
            'last_scanned_by': 'Technician',
          })
          .eq('asset_tag', assetTag);

      print("✅ assets update OK");
    } catch (e) {
      print("❌ ERROR updating assets: $e");
    }
  }

  // ------------------------------------------------------------
  // GET SCAN HISTORY
  // ------------------------------------------------------------
  static Future<List<dynamic>> getScanHistory() async {
    try {
      final data = await _db
          .from('scan_logs')
          .select()
          .order('scanned_at', ascending: false);

      return data;
    } catch (e) {
      print("❌ ERROR loading scan history: $e");
      return [];
    }
  }

  // ------------------------------------------------------------
  // GET MISSING ASSETS
  // ------------------------------------------------------------
  static Future<List<dynamic>> getMissingAssets() async {
    try {
      final data = await _db
          .from('assets')
          .select()
          .isFilter('last_scanned_at', null);

      return data;
    } catch (e) {
      print("❌ ERROR loading missing assets: $e");
      return [];
    }
  }

  // ------------------------------------------------------------
  // GET NEVER SCANNED ASSETS (optional)
  // ------------------------------------------------------------
  static Future<List<dynamic>> getNeverScanned() async {
    try {
      final data = await _db
          .from('assets')
          .select()
          .isFilter('last_scanned_at', null);

      return data;
    } catch (e) {
      print("❌ ERROR loading never scanned: $e");
      return [];
    }
  }
}
