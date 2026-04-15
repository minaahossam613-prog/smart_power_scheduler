import '../../../../../core/constants/power_actions.dart';

/// Timer model for data layer (JSON serialization)
class TimerModel {
  final int hours;
  final int minutes;
  final String action;
  final bool preventSleep;
  final bool preventScreenOff;

  TimerModel({
    required this.hours,
    required this.minutes,
    required this.action,
    required this.preventSleep,
    required this.preventScreenOff,
  });

  factory TimerModel.fromJson(Map<String, dynamic> json) {
    return TimerModel(
      hours: json['hours'] as int,
      minutes: json['minutes'] as int,
      action: json['action'] as String,
      preventSleep: json['preventSleep'] as bool,
      preventScreenOff: json['preventScreenOff'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'hours': hours,
      'minutes': minutes,
      'action': action,
      'preventSleep': preventSleep,
      'preventScreenOff': preventScreenOff,
    };
  }

  PowerAction get powerAction {
    return PowerAction.values.firstWhere(
      (e) => e.name == action,
      orElse: () => PowerAction.shutdown,
    );
  }
}
