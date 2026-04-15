import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/timer_entity.dart';
import '../controller/timer_controller.dart';

/// Prevention settings widget for sleep and screen options
class PreventionSettings extends ConsumerWidget {
  const PreventionSettings({super.key});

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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Prevention Settings',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Active while timer is running',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 12),
            SwitchListTile(
              title: const Text('Prevent System Sleep'),
              subtitle: const Text('Keep computer awake while timer runs'),
              value: timerState.preventSleep,
              onChanged: (_) => controller.togglePreventSleep(),
              contentPadding: EdgeInsets.zero,
              activeColor: theme.colorScheme.primary,
            ),
            const Divider(height: 1),
            SwitchListTile(
              title: const Text('Prevent Screen Turn-off'),
              subtitle: const Text('Keep screen on while timer runs'),
              value: timerState.preventScreenOff,
              onChanged: (_) => controller.togglePreventScreenOff(),
              contentPadding: EdgeInsets.zero,
              activeColor: theme.colorScheme.primary,
            ),
          ],
        ),
      ),
    );
  }
}
