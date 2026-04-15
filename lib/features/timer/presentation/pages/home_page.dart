import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../shared/widgets/theme_selector.dart';
import '../widgets/action_selector.dart';
import '../widgets/control_buttons.dart';
import '../widgets/timer_input.dart';

/// Home page for the Smart Power Scheduler app
class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Icon(
              Icons.power_settings_new,
              color: theme.colorScheme.onPrimary,
            ),
            const SizedBox(width: 8),
            const Text(AppConstants.appName),
          ],
        ),
        centerTitle: true,
        elevation: 0,
        actions: const [
          ThemeSelector(),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Timer input section
                const TimerInput(),
                const SizedBox(height: 16),

                // Power action selector
                const ActionSelector(),
                const SizedBox(height: 16),

                // Control buttons and countdown
                const ControlButtons(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
