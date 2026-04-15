import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../core/constants/app_constants.dart';
import '../../domain/entities/timer_entity.dart';
import '../controller/timer_controller.dart';

/// Timer input widget for hours and minutes
class TimerInput extends ConsumerWidget {
  const TimerInput({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final timerState = ref.watch(timerControllerProvider);
    final controller = ref.read(timerControllerProvider.notifier);
    final theme = Theme.of(context);

    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              'Set Timer',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Hours input
                _buildTimeInput(
                  context: context,
                  label: 'Hours',
                  value: timerState.hours,
                  onChanged: (value) => controller.setHours(value),
                  enabled: !timerState.isRunning,
                ),
                const SizedBox(width: 16),
                Text(
                  ':',
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 16),
                // Minutes input
                _buildTimeInput(
                  context: context,
                  label: 'Minutes',
                  value: timerState.minutes,
                  onChanged: (value) => controller.setMinutes(value),
                  enabled: !timerState.isRunning,
                  maxValue: AppConstants.maxMinutes,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeInput({
    required BuildContext context,
    required String label,
    required int value,
    required void Function(int) onChanged,
    bool enabled = true,
    int maxValue = 99,
  }) {
    final theme = Theme.of(context);

    return Column(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: enabled
                ? theme.colorScheme.surfaceContainerHighest
                : theme.colorScheme.surfaceContainerHighest.withOpacity(0.5),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: theme.colorScheme.outline,
              width: 2,
            ),
          ),
          child: Center(
            child: TextField(
              enabled: enabled,
              textAlign: TextAlign.center,
              style: theme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(2),
              ],
              controller: TextEditingController(
                text: value.toString().padLeft(2, '0'),
              ),
              onChanged: (text) {
                final parsed = int.tryParse(text) ?? 0;
                if (parsed <= maxValue) {
                  onChanged(parsed);
                }
              },
              decoration: const InputDecoration(
                border: InputBorder.none,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
