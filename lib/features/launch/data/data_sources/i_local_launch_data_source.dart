import 'package:space_launches/features/launch/data/dto/stored_launch_dto.dart';

abstract interface class ILocalLaunchDataSource {
  Future<List<StoredLaunchDto>?> getPage({
    required String query,
    required int offset,
    required int limit,
  });

  Future<void> savePage({
    required String query,
    required int offset,
    required int limit,
    required List<StoredLaunchDto> items,
  });

  Future<List<StoredLaunchDto>> getFavorites();

  Future<void> saveFavorites(List<StoredLaunchDto> items);
}
