import 'package:space_launches/features/launch/domain/launch_model.dart';

final class LaunchPageModel {
  const LaunchPageModel({required this.items, required this.fromCache});

  final List<LaunchModel> items;
  final bool fromCache;
}
