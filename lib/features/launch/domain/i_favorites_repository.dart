import 'package:space_launches/common/platform/export_result.dart';
import 'package:space_launches/features/launch/domain/launch_model.dart';

abstract interface class IFavoritesRepository {
  Future<List<LaunchModel>> getAll();

  Future<void> saveAll(List<LaunchModel> launches);

  Future<ExportResult> export(List<LaunchModel> launches);
}
