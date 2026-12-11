import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:space_launches/common/platform/export_result.dart';
import 'package:space_launches/common/widgets/app_scaffold.dart';
import 'package:space_launches/features/launch/presentation/bloc/favorites/favorites_cubit.dart';
import 'package:space_launches/features/launch/presentation/bloc/favorites/favorites_state.dart';
import 'package:space_launches/features/launch/presentation/view/widgets/favorite_button.dart';
import 'package:space_launches/features/launch/presentation/view/widgets/launch_card.dart';
import 'package:space_launches/l10n/app_localizations.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  Future<void> _export(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context);
    final result = await context.read<FavoritesCubit>().export();
    if (result == null) return;
    final message = switch (result) {
      SavedTo(:final path) => l10n.exportSavedTo(path),
      Downloaded() => l10n.exportDownloaded,
      NotSupported() => l10n.exportNotSupported,
      ExportFailed(:final reason) => l10n.exportFailed(reason),
    };
    messenger.showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return BlocBuilder<FavoritesCubit, FavoritesState>(
      builder: (context, state) => AppScaffold(
        actions: [
          IconButton(
            onPressed:
                state.isReady && state.items.isNotEmpty && !state.isSaving
                ? () => _export(context)
                : null,
            tooltip: l10n.actionExportFavorites,
            icon: const Icon(Icons.file_download),
          ),
        ],
        body: switch (state) {
          FavoritesState(isLoading: true) => const Center(
            child: CircularProgressIndicator(),
          ),
          FavoritesState(loadFailed: true) => Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 12,
              children: [
                Text(l10n.favoritesLoadFailed),
                FilledButton(
                  onPressed: () => context.read<FavoritesCubit>().load(),
                  child: Text(l10n.actionRetry),
                ),
              ],
            ),
          ),
          FavoritesState(items: []) => Center(child: Text(l10n.favoritesEmpty)),
          FavoritesState(:final items) => ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final launch = items[index];
              return LaunchCard(
                key: ValueKey(launch.id),
                launch: launch,
                trailing: FavoriteButton(launch: launch),
              );
            },
          ),
        },
      ),
    );
  }
}
