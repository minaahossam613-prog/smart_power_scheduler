import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/timer_entity.dart';
import '../controller/timer_controller.dart';

/// Control buttons widget for timer operations
class ControlButtons extends ConsumerWidget {
  const ControlButtons({super.key});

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
            // Countdown display
            if (timerState.isRunning || timerState.remainingSeconds > 0)
              _buildCountdownDisplay(context, timerState, controller),
            if (timerState.isRunning || timerState.remainingSeconds > 0)
              const SizedBox(height: 20),

            // Control buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (!timerState.isRunning)
                  Expanded(
                    child: _buildButton(
                      context: context,
                      label: 'Start',
                      icon: Icons.play_arrow,
                      onPressed: timerState.hasValidTime
                          ? () => controller.startTimer()
                          : null,
                      backgroundColor: theme.colorScheme.primary,
                      foregroundColor: theme.colorScheme.onPrimary,
                    ),
                  )
                else ...[
                  Expanded(
                    child: _buildButton(
                      context: context,
                      label: timerState.isPaused ? 'Resume' : 'Pause',
                      icon: timerState.isPaused ? Icons.play_arrow : Icons.pause,
                      onPressed: () {
                        if (timerState.isPaused) {
                          controller.resumeTimer();
                        } else {
                          controller.pauseTimer();
                        }
                      },
                      backgroundColor: theme.colorScheme.secondaryContainer,
                      foregroundColor: theme.colorScheme.onSecondaryContainer,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildButton(
                      context: context,
                      label: 'Stop',
                      icon: Icons.stop,
                      onPressed: () => controller.stopTimer(),
                      backgroundColor: theme.colorScheme.errorContainer,
                      foregroundColor: theme.colorScheme.onErrorContainer,
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: _buildButton(
                context: context,
                label: 'Reset',
                icon: Icons.refresh,
                onPressed: () => controller.resetTimer(),
                backgroundColor: theme.colorScheme.surfaceContainerHighest,
                foregroundColor: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCountdownDisplay(
    BuildContext context,
    TimerEntity timerState,
    TimerController controller,
  ) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: timerState.isPaused
            ? theme.colorScheme.errorContainer.withOpacity(0.3)
            : theme.colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            'Time Remaining',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onPrimaryContainer,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            controller.formattedRemainingTime,
            style: theme.textTheme.displayLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.onPrimaryContainer,
              fontSize: 48,
            ),
          ),
          if (timerState.isPaused)
            Text(
              '(Paused)',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.error,
                fontStyle: FontStyle.italic,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildButton({
    required BuildContext context,
    required String label,
    required IconData icon,
    required VoidCallback? onPressed,
    required Color backgroundColor,
    required Color foregroundColor,
  }) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
}
