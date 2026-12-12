import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:space_launches/features/launch/domain/launch_model.dart';
import 'package:space_launches/features/launch/presentation/bloc/favorites/favorites_cubit.dart';
import 'package:space_launches/l10n/app_localizations.dart';

class FavoriteButton extends StatelessWidget {
  const FavoriteButton({super.key, required this.launch});

  final LaunchModel launch;

  @override
  Widget build(BuildContext context) {
    final favorite = context.watch<FavoritesCubit>().contains(launch.id);
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    return IconButton(
      onPressed: () async {
        final saved = await context.read<FavoritesCubit>().toggle(launch);
        if (!saved) {
          messenger.showSnackBar(
            SnackBar(content: Text(l10n.favoritesSaveFailed)),
          );
        }
      },
      tooltip: favorite ? l10n.actionRemoveFavorite : l10n.actionAddFavorite,
      icon: Icon(favorite ? Icons.star : Icons.star_border),
    );
  }
}
