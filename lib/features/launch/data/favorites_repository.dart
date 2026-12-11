import 'dart:convert';

import 'package:space_launches/common/platform/file_export.dart';
import 'package:space_launches/features/launch/data/data_sources/i_local_launch_data_source.dart';
import 'package:space_launches/features/launch/data/mappers/stored_launch_mapper.dart';
import 'package:space_launches/features/launch/domain/i_favorites_repository.dart';
import 'package:space_launches/features/launch/domain/launch_model.dart';

final class FavoritesRepository implements IFavoritesRepository {
  const FavoritesRepository(this._localDataSource);

  final ILocalLaunchDataSource _localDataSource;

  static const String _fileName = 'space_launches_favorites.json';

  @override
  Future<List<LaunchModel>> getAll() async {
    final items = await _localDataSource.getFavorites();
    return [for (final item in items) item.toModel()];
  }

  @override
  Future<void> saveAll(List<LaunchModel> launches) => _localDataSource
      .saveFavorites([for (final launch in launches) launch.toStored()]);

  @override
  Future<ExportResult> export(List<LaunchModel> launches) {
    final content =
        '${const JsonEncoder.withIndent('  ').convert([for (final launch in launches) launch.toStored().toJson()])}\n';
    return exportTextFile(content, _fileName);
  }
}
