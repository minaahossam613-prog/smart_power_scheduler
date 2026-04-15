import '../../../../core/constants/power_actions.dart';

/// Timer entity representing the domain model for timer data
class TimerEntity {
  final int hours;
  final int minutes;
  final int remainingSeconds;
  final bool isRunning;
  final bool isPaused;
  final PowerAction selectedAction;
  final bool preventSleep;
  final bool preventScreenOff;

  const TimerEntity({
    this.hours = 0,
    this.minutes = 0,
    this.remainingSeconds = 0,
    this.isRunning = false,
    this.isPaused = false,
    this.selectedAction = PowerAction.shutdown,
    this.preventSleep = false,
    this.preventScreenOff = false,
  });

  /// Get total initial duration in seconds
  int get totalDuration => (hours * 3600) + (minutes * 60);

  /// Check if timer has valid time input
  bool get hasValidTime => hours >= 0 && minutes >= 0 && (hours > 0 || minutes > 0);

  /// Calculate progress percentage (0.0 to 1.0)
  double get progress {
    final total = totalDuration;
    if (total == 0) return 0.0;
    return remainingSeconds / total;
  }

  TimerEntity copyWith({
    int? hours,
    int? minutes,
    int? remainingSeconds,
    bool? isRunning,
    bool? isPaused,
    PowerAction? selectedAction,
    bool? preventSleep,
    bool? preventScreenOff,
  }) {
    return TimerEntity(
      hours: hours ?? this.hours,
      minutes: minutes ?? this.minutes,
      remainingSeconds: remainingSeconds ?? this.remainingSeconds,
      isRunning: isRunning ?? this.isRunning,
      isPaused: isPaused ?? this.isPaused,
      selectedAction: selectedAction ?? this.selectedAction,
      preventSleep: preventSleep ?? this.preventSleep,
      preventScreenOff: preventScreenOff ?? this.preventScreenOff,
    );
  }
}
