import 'package:space_launches/features/launch/data/dto/stored_launch_dto.dart';
import 'package:space_launches/features/launch/domain/launch_model.dart';

extension LaunchModelStoredMapper on LaunchModel {
  StoredLaunchDto toStored() => StoredLaunchDto(
    id: id,
    name: name,
    status: status.toStored(),
    net: net,
    provider: provider.toStored(),
    rocket: rocket.toStored(),
    mission: mission?.toStored(),
    pad: pad.toStored(),
    imageUrl: imageUrl,
  );
}

extension LaunchStatusModelStoredMapper on LaunchStatusModel {
  StoredLaunchStatusDto toStored() => StoredLaunchStatusDto(
    id: id,
    name: name,
    abbrev: abbrev,
    description: description,
  );
}

extension LaunchProviderModelStoredMapper on LaunchProviderModel {
  StoredLaunchProviderDto toStored() =>
      StoredLaunchProviderDto(id: id, name: name, type: type);
}

extension RocketConfigurationModelStoredMapper on RocketConfigurationModel {
  StoredRocketConfigurationDto toStored() => StoredRocketConfigurationDto(
    id: id,
    name: name,
    fullName: fullName,
    variant: variant,
  );
}

extension MissionModelStoredMapper on MissionModel {
  StoredMissionDto toStored() => StoredMissionDto(
    id: id,
    name: name,
    description: description,
    type: type,
    orbit: orbit?.toStored(),
  );
}

extension OrbitModelStoredMapper on OrbitModel {
  StoredOrbitDto toStored() => StoredOrbitDto(name: name, abbrev: abbrev);
}

extension LaunchPadModelStoredMapper on LaunchPadModel {
  StoredLaunchPadDto toStored() => StoredLaunchPadDto(
    id: id,
    name: name,
    latitude: latitude,
    longitude: longitude,
    location: location.toStored(),
  );
}

extension PadLocationModelStoredMapper on PadLocationModel {
  StoredPadLocationDto toStored() =>
      StoredPadLocationDto(id: id, name: name, countryCode: countryCode);
}

extension StoredLaunchDtoMapper on StoredLaunchDto {
  LaunchModel toModel() => LaunchModel(
    id: id,
    name: name,
    status: status.toModel(),
    net: net,
    provider: provider.toModel(),
    rocket: rocket.toModel(),
    mission: mission?.toModel(),
    pad: pad.toModel(),
    imageUrl: imageUrl,
  );
}

extension StoredLaunchStatusDtoMapper on StoredLaunchStatusDto {
  LaunchStatusModel toModel() => LaunchStatusModel(
    id: id,
    name: name,
    abbrev: abbrev,
    description: description,
  );
}

extension StoredLaunchProviderDtoMapper on StoredLaunchProviderDto {
  LaunchProviderModel toModel() =>
      LaunchProviderModel(id: id, name: name, type: type);
}

extension StoredRocketConfigurationDtoMapper on StoredRocketConfigurationDto {
  RocketConfigurationModel toModel() => RocketConfigurationModel(
    id: id,
    name: name,
    fullName: fullName,
    variant: variant,
  );
}

extension StoredMissionDtoMapper on StoredMissionDto {
  MissionModel toModel() => MissionModel(
    id: id,
    name: name,
    description: description,
    type: type,
    orbit: orbit?.toModel(),
  );
}

extension StoredOrbitDtoMapper on StoredOrbitDto {
  OrbitModel toModel() => OrbitModel(name: name, abbrev: abbrev);
}

extension StoredLaunchPadDtoMapper on StoredLaunchPadDto {
  LaunchPadModel toModel() => LaunchPadModel(
    id: id,
    name: name,
    latitude: latitude,
    longitude: longitude,
    location: location.toModel(),
  );
}

extension StoredPadLocationDtoMapper on StoredPadLocationDto {
  PadLocationModel toModel() =>
      PadLocationModel(id: id, name: name, countryCode: countryCode);
}
