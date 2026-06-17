import 'dart:io';
import 'package:path_provider/path_provider.dart';

class ExportService {
  static Future<File> _writeCsv(String name, List<List<String>> rows) async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/$name.csv');

    final csv = rows.map((r) => r.join(',')).join('\n');
    return file.writeAsString(csv);
  }

  // ------------------------------------------------------------
  // Missing Assets Export
  // ------------------------------------------------------------
  static Future<File> exportMissingAssets(List<Map<String, dynamic>> data) {
    final rows = [
      ["Asset Tag", "Room"],
      ...data.map((d) => [
            d['asset_tag'].toString(),
            d['room_code'].toString(),
          ]),
    ];
    return _writeCsv("missing_assets", rows);
  }

  // ------------------------------------------------------------
  // Never Scanned Export
  // ------------------------------------------------------------
  static Future<File> exportNeverScanned(List<Map<String, dynamic>> data) {
    final rows = [
      ["Asset Tag", "Room"],
      ...data.map((d) => [
            d['asset_tag'].toString(),
            d['room_code'].toString(),
          ]),
    ];
    return _writeCsv("never_scanned", rows);
  }

  // ------------------------------------------------------------
  // Scan History Export
  // ------------------------------------------------------------
  static Future<File> exportScanHistory(List<Map<String, dynamic>> data) {
    final rows = [
      ["Asset Tag", "Room", "Technician", "Timestamp"],
      ...data.map((d) => [
            d['asset_tag'].toString(),
            d['room_code'].toString(),
            d['scanned_by'].toString(),
            d['scanned_at'].toString(),
          ]),
    ];
    return _writeCsv("scan_history", rows);
  }
}
