import 'package:flutter/material.dart';
import 'package:space_launches/l10n/app_localizations.dart';

class LaunchHomeScreen extends StatelessWidget {
  const LaunchHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: Center(
        child: Text(
          AppLocalizations.of(context).selectLaunchHint,
          style: theme.textTheme.titleMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
