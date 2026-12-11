import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:space_launches/common/platform/export_result.dart';
import 'package:space_launches/features/launch/domain/i_favorites_repository.dart';
import 'package:space_launches/features/launch/domain/launch_model.dart';
import 'package:space_launches/features/launch/presentation/bloc/favorites/favorites_state.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  FavoritesCubit(this._repository)
    : super(const FavoritesState(isLoading: true));

  final IFavoritesRepository _repository;

  Future<void> load() async {
    if (state.isSaving) return;
    emit(FavoritesState(items: state.items, isLoading: true));
    try {
      final items = await _repository.getAll();
      emit(FavoritesState(items: items));
    } catch (_) {
      emit(const FavoritesState(loadFailed: true));
    }
  }

  bool contains(String id) => state.items.any((item) => item.id == id);

  Future<bool> toggle(LaunchModel launch) async {
    if (!state.canChange) return false;
    final old = state.items;
    final next = contains(launch.id)
        ? [
            for (final item in old)
              if (item.id != launch.id) item,
          ]
        : [...old, launch];
    emit(FavoritesState(items: old, isSaving: true));
    try {
      await _repository.saveAll(next);
      emit(FavoritesState(items: next));
      return true;
    } catch (_) {
      emit(FavoritesState(items: old));
      return false;
    }
  }

  Future<ExportResult?> export() async {
    if (!state.isReady || state.items.isEmpty) return null;
    return _repository.export(state.items);
  }
}
