import 'package:space_launches/features/launch/domain/agency_model.dart';
import 'package:space_launches/features/launch/domain/launch_model.dart';
import 'package:space_launches/features/launch/domain/launch_page_model.dart';
import 'package:space_launches/features/launch/domain/pad_model.dart';

abstract interface class ILaunchRepository {
  Future<LaunchPageModel> getLaunches({
    required int offset,
    required int limit,
  });

  Future<LaunchPageModel> searchLaunches(
    String query, {
    required int offset,
    required int limit,
  });

  Future<LaunchModel?> getLaunch(String id);

  Future<AgencyModel?> getAgency(int id);

  Future<PadModel?> getPad(int id);
}
