import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/power_actions.dart';
import '../../../../core/services/system_service.dart';
import '../../../../core/utils/time_utils.dart';
import '../../domain/entities/timer_entity.dart';

/// Timer controller state notifier
class TimerController extends StateNotifier<TimerEntity> {
  Timer? _timer;
  final SystemService _systemService;
  bool _notificationShown = false;

  TimerController() : _systemService = SystemService(), super(const TimerEntity()) {
    // Initialize with default values
    state = const TimerEntity(
      hours: 0,
      minutes: 0,
      selectedAction: PowerAction.shutdown,
    );
  }

  /// Set hours input
  void setHours(int hours) {
    if (hours < 0 || hours > AppConstants.maxHours) return;
    state = state.copyWith(hours: hours);
  }

  /// Set minutes input
  void setMinutes(int minutes) {
    if (minutes < 0 || minutes > AppConstants.maxMinutes) return;
    state = state.copyWith(minutes: minutes);
  }

  /// Set power action
  void setPowerAction(PowerAction action) {
    state = state.copyWith(selectedAction: action);
  }

  /// Toggle prevent sleep
  void togglePreventSleep() {
    state = state.copyWith(preventSleep: !state.preventSleep);
  }

  /// Toggle prevent screen off
  void togglePreventScreenOff() {
    state = state.copyWith(preventScreenOff: !state.preventScreenOff);
  }

  /// Start the timer
  void startTimer() {
    if (!state.hasValidTime) return;
    if (state.isRunning) return;

    final totalSeconds = state.totalDuration;

    state = state.copyWith(
      isRunning: true,
      isPaused: false,
      remainingSeconds: totalSeconds,
    );

    _notificationShown = false;

    // Apply prevention settings if enabled
    _applyPreventionSettings();

    // Start countdown timer
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _onTick();
    });
  }

  /// Handle timer tick
  void _onTick() {
    if (state.remainingSeconds <= 1) {
      _timerComplete();
    } else {
      final newRemaining = state.remainingSeconds - 1;

      // Check for notification trigger
      if (newRemaining == AppConstants.notificationBeforeSeconds && !_notificationShown) {
        _notificationShown = true;
        _showNotification();
      }

      state = state.copyWith(remainingSeconds: newRemaining);
    }
  }

  /// Show notification before timer completes
  void _showNotification() {
    // Could integrate with local notifications here
    debugPrint('Timer will complete in 1 minute');
  }

  /// Timer completed - execute power action
  Future<void> _timerComplete() async {
    _stopTimer();
    state = state.copyWith(remainingSeconds: 0);

    try {
      await _systemService.executePowerAction(state.selectedAction.command);
    } catch (e) {
      debugPrint('Failed to execute power action: $e');
    }
  }

  /// Stop the timer
  void stopTimer() {
    _stopTimer();
    state = state.copyWith(isRunning: false, isPaused: false);
  }

  /// Pause the timer
  void pauseTimer() {
    if (!state.isRunning || state.isPaused) return;
    _timer?.cancel();
    state = state.copyWith(isPaused: true);
    _removePreventionSettings();
  }

  /// Resume the timer
  void resumeTimer() {
    if (!state.isRunning || !state.isPaused) return;
    state = state.copyWith(isPaused: false);
    _applyPreventionSettings();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _onTick();
    });
  }

  /// Reset the timer
  void resetTimer() {
    _stopTimer();
    _notificationShown = false;
    state = state.copyWith(
      isRunning: false,
      isPaused: false,
      remainingSeconds: 0,
    );
  }

  /// Stop timer internal
  void _stopTimer() {
    _timer?.cancel();
    _timer = null;
    _removePreventionSettings();
  }

  /// Apply prevention settings
  void _applyPreventionSettings() {
    if (state.preventSleep || state.preventScreenOff) {
      _systemService.preventSleep();
    }
  }

  /// Remove prevention settings
  void _removePreventionSettings() {
    _systemService.allowSleep();
  }

  /// Get formatted remaining time
  String get formattedRemainingTime {
    return TimeUtils.formatDuration(state.remainingSeconds);
  }

  @override
  void dispose() {
    _stopTimer();
    _systemService.dispose();
    super.dispose();
  }
}

/// Provider for the timer controller
final timerControllerProvider = StateNotifierProvider<TimerController, TimerEntity>((ref) {
  return TimerController();
});
