import 'dart:io';

mixin Logger {
  static final String _logFileName = 'voting_log.txt';

  void log(String message) {
    String logEntry = "[LOG] $message";
    print(logEntry);
    
    // Write to file
    try {
      File file = File(_logFileName);
      DateTime now = DateTime.now();
      String timestamp = "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} ${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}:${now.second.toString().padLeft(2, '0')}";
      String fileEntry = "[$timestamp] $message\n";
      file.writeAsStringSync(fileEntry, mode: FileMode.append);
    } catch (e) {
      print("[ERROR] Failed to write to log file: $e");
    }
  }
}
