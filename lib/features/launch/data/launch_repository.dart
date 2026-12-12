import 'package:space_launches/common/network/load_exception.dart';
import 'package:space_launches/features/launch/data/data_sources/i_launch_data_source.dart';
import 'package:space_launches/features/launch/data/data_sources/i_local_launch_data_source.dart';
import 'package:space_launches/features/launch/data/mappers/launch_mapper.dart';
import 'package:space_launches/features/launch/data/mappers/stored_launch_mapper.dart';
import 'package:space_launches/features/launch/domain/agency_model.dart';
import 'package:space_launches/features/launch/domain/i_launch_repository.dart';
import 'package:space_launches/features/launch/domain/launch_model.dart';
import 'package:space_launches/features/launch/domain/launch_page_model.dart';
import 'package:space_launches/features/launch/domain/pad_model.dart';

final class LaunchRepository implements ILaunchRepository {
  const LaunchRepository(this._dataSource, this._localDataSource);

  final ILaunchDataSource _dataSource;
  final ILocalLaunchDataSource _localDataSource;

  @override
  Future<LaunchPageModel> getLaunches({
    required int offset,
    required int limit,
  }) => _loadLaunches(offset: offset, limit: limit, query: '');

  @override
  Future<LaunchPageModel> searchLaunches(
    String query, {
    required int offset,
    required int limit,
  }) => _loadLaunches(offset: offset, limit: limit, query: query.trim());

  @override
  Future<LaunchModel?> getLaunch(String id) =>
      _nullIfNotFound(() async => (await _dataSource.getLaunch(id)).toModel());

  @override
  Future<AgencyModel?> getAgency(int id) =>
      _nullIfNotFound(() async => (await _dataSource.getAgency(id)).toModel());

  @override
  Future<PadModel?> getPad(int id) =>
      _nullIfNotFound(() async => (await _dataSource.getPad(id)).toModel());

  Future<LaunchPageModel> _loadLaunches({
    required int offset,
    required int limit,
    required String query,
  }) async {
    try {
      final page = await _dataSource.getLaunches(
        offset: offset,
        limit: limit,
        search: query.isEmpty ? null : query,
      );
      final items = [for (final dto in page.results) dto.toModel()];
      await _savePage(query: query, offset: offset, limit: limit, items: items);
      return LaunchPageModel(items: items, fromCache: false);
    } on NoConnectionException catch (error) {
      return _loadFromCache(error, query: query, offset: offset, limit: limit);
    } on TimeoutLoadException catch (error) {
      return _loadFromCache(error, query: query, offset: offset, limit: limit);
    }
  }

  Future<void> _savePage({
    required String query,
    required int offset,
    required int limit,
    required List<LaunchModel> items,
  }) async {
    try {
      await _localDataSource.savePage(
        query: query,
        offset: offset,
        limit: limit,
        items: [for (final item in items) item.toStored()],
      );
    } catch (_) {
      return;
    }
  }

  Future<LaunchPageModel> _loadFromCache(
    LoadException error, {
    required String query,
    required int offset,
    required int limit,
  }) async {
    final cached = await _localDataSource.getPage(
      query: query,
      offset: offset,
      limit: limit,
    );
    if (cached == null) throw error;
    return LaunchPageModel(
      items: [for (final dto in cached) dto.toModel()],
      fromCache: true,
    );
  }

  Future<T?> _nullIfNotFound<T>(Future<T> Function() load) async {
    try {
      return await load();
    } on NotFoundException {
      return null;
    }
  }
}
