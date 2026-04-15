import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../core/constants/power_actions.dart';
import '../../domain/entities/timer_entity.dart';
import '../controller/timer_controller.dart';

/// Action selector widget for choosing power action
class ActionSelector extends ConsumerWidget {
  const ActionSelector({super.key});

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
              'Power Action',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            ...PowerAction.values.map((action) => _buildActionTile(
                  context: context,
                  action: action,
                  isSelected: timerState.selectedAction == action,
                  onTap: () => controller.setPowerAction(action),
                )),
          ],
        ),
      ),
    );
  }

  Widget _buildActionTile({
    required BuildContext context,
    required PowerAction action,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);

    return RadioListTile<PowerAction>(
      title: Text(
        action.displayName,
        style: theme.textTheme.bodyLarge?.copyWith(
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      subtitle: Text(
        action.description,
        style: theme.textTheme.bodySmall,
      ),
      value: action,
      groupValue: isSelected ? action : null,
      onChanged: (_) => onTap(),
      activeColor: theme.colorScheme.primary,
      contentPadding: EdgeInsets.zero,
    );
  }
}
