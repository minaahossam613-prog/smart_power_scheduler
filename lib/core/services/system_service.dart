import 'dart:io';
import 'package:process_run/shell_run.dart';
import 'package:win32/win32.dart';
import 'package:ffi/ffi.dart';

/// Service for executing system commands and managing Windows power settings
class SystemService {
  static final SystemService _instance = SystemService._internal();
  factory SystemService() => _instance;
  SystemService._internal();

  bool _isPreventingSleep = false;

  /// Executes the specified power action command
  Future<void> executePowerAction(String command) async {
    try {
      final shell = Shell();
      await shell.run(command);
    } catch (e) {
      throw Exception('Failed to execute power action: $e');
    }
  }

  /// Prevents system sleep and screen turn-off
  void preventSleep() {
    if (_isPreventingSleep) return;

    try {
      // Use SetThreadExecutionState to prevent sleep
      final result = SetThreadExecutionState(
        ES_CONTINUOUS | ES_SYSTEM_REQUIRED | ES_DISPLAY_REQUIRED,
      );

      if (result != 0) {
        _isPreventingSleep = true;
      }
    } catch (e) {
      // Fallback: log error but don't crash
      print('Failed to set execution state: $e');
    }
  }

  /// Allows system sleep and screen turn-off
  void allowSleep() {
    if (!_isPreventingSleep) return;

    try {
      // Reset execution state to allow sleep
      SetThreadExecutionState(ES_CONTINUOUS);
      _isPreventingSleep = false;
    } catch (e) {
      print('Failed to reset execution state: $e');
    }
  }

  /// Check if sleep prevention is active
  bool get isPreventingSleep => _isPreventingSleep;

  /// Dispose resources
  void dispose() {
    allowSleep();
  }
}
