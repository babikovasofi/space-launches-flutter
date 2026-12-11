import 'package:space_launches/features/launch/domain/launch_model.dart';

final class FavoritesState {
  const FavoritesState({
    this.items = const [],
    this.isLoading = false,
    this.loadFailed = false,
    this.isSaving = false,
  });

  final List<LaunchModel> items;
  final bool isLoading;
  final bool loadFailed;
  final bool isSaving;

  bool get isReady => !isLoading && !loadFailed;

  bool get canChange => isReady && !isSaving;
}
