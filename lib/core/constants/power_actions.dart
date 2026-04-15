/// Power action types
enum PowerAction {
  shutdown,
  restart,
  sleep,
}

extension PowerActionExtension on PowerAction {
  String get displayName {
    switch (this) {
      case PowerAction.shutdown:
        return 'Shutdown';
      case PowerAction.restart:
        return 'Restart';
      case PowerAction.sleep:
        return 'Sleep';
    }
  }

  String get command {
    switch (this) {
      case PowerAction.shutdown:
        return 'shutdown /s /t 0';
      case PowerAction.restart:
        return 'shutdown /r /t 0';
      case PowerAction.sleep:
        return 'rundll32.exe powrprof.dll,SetSuspendState 0,1,0';
    }
  }

  String get description {
    switch (this) {
      case PowerAction.shutdown:
        return 'Turn off your computer completely';
      case PowerAction.restart:
        return 'Restart your computer';
      case PowerAction.sleep:
        return 'Put your computer to sleep mode';
    }
  }
}
