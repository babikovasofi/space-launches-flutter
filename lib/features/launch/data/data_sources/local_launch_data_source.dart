import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:space_launches/features/launch/data/data_sources/i_local_launch_data_source.dart';
import 'package:space_launches/features/launch/data/dto/stored_launch_dto.dart';

final class LocalLaunchDataSource implements ILocalLaunchDataSource {
  LocalLaunchDataSource(this._preferences);

  final SharedPreferencesAsync _preferences;

  static const String _favoritesKey = 'favorites';

  String _pageKey(String query, int offset, int limit) => query.isEmpty
      ? 'page_${offset}_$limit'
      : 'search_${Uri.encodeComponent(query)}_${offset}_$limit';

  @override
  Future<List<StoredLaunchDto>?> getPage({
    required String query,
    required int offset,
    required int limit,
  }) => _readList(_pageKey(query, offset, limit));

  @override
  Future<void> savePage({
    required String query,
    required int offset,
    required int limit,
    required List<StoredLaunchDto> items,
  }) => _writeList(_pageKey(query, offset, limit), items);

  @override
  Future<List<StoredLaunchDto>> getFavorites() async =>
      await _readList(_favoritesKey) ?? [];

  @override
  Future<void> saveFavorites(List<StoredLaunchDto> items) =>
      _writeList(_favoritesKey, items);

  Future<List<StoredLaunchDto>?> _readList(String key) async {
    try {
      final raw = await _preferences.getString(key);
      if (raw == null) return null;
      final json = jsonDecode(raw) as List<dynamic>;
      return [
        for (final item in json)
          StoredLaunchDto.fromJson(item as Map<String, dynamic>),
      ];
    } catch (_) {
      return null;
    }
  }

  Future<void> _writeList(String key, List<StoredLaunchDto> items) =>
      _preferences.setString(
        key,
        jsonEncode([for (final item in items) item.toJson()]),
      );
}
