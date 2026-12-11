import 'package:json_annotation/json_annotation.dart';

part 'stored_launch_dto.g.dart';

@JsonSerializable(createToJson: true, explicitToJson: true)
class StoredLaunchDto {
  const StoredLaunchDto({
    required this.id,
    required this.name,
    required this.status,
    required this.net,
    required this.provider,
    required this.rocket,
    required this.mission,
    required this.pad,
    required this.imageUrl,
  });

  factory StoredLaunchDto.fromJson(Map<String, dynamic> json) =>
      _$StoredLaunchDtoFromJson(json);

  final String id;
  final String name;
  final StoredLaunchStatusDto status;
  final String net;
  final StoredLaunchProviderDto provider;
  final StoredRocketConfigurationDto rocket;
  final StoredMissionDto? mission;
  final StoredLaunchPadDto pad;
  final String? imageUrl;

  Map<String, dynamic> toJson() => _$StoredLaunchDtoToJson(this);
}

@JsonSerializable(createToJson: true, explicitToJson: true)
class StoredLaunchStatusDto {
  const StoredLaunchStatusDto({
    required this.id,
    required this.name,
    required this.abbrev,
    required this.description,
  });

  factory StoredLaunchStatusDto.fromJson(Map<String, dynamic> json) =>
      _$StoredLaunchStatusDtoFromJson(json);

  final int id;
  final String name;
  final String abbrev;
  final String description;

  Map<String, dynamic> toJson() => _$StoredLaunchStatusDtoToJson(this);
}

@JsonSerializable(createToJson: true, explicitToJson: true)
class StoredLaunchProviderDto {
  const StoredLaunchProviderDto({
    required this.id,
    required this.name,
    required this.type,
  });

  factory StoredLaunchProviderDto.fromJson(Map<String, dynamic> json) =>
      _$StoredLaunchProviderDtoFromJson(json);

  final int id;
  final String name;
  final String type;

  Map<String, dynamic> toJson() => _$StoredLaunchProviderDtoToJson(this);
}

@JsonSerializable(createToJson: true, explicitToJson: true)
class StoredRocketConfigurationDto {
  const StoredRocketConfigurationDto({
    required this.id,
    required this.name,
    required this.fullName,
    required this.variant,
  });

  factory StoredRocketConfigurationDto.fromJson(Map<String, dynamic> json) =>
      _$StoredRocketConfigurationDtoFromJson(json);

  final int id;
  final String name;
  final String fullName;
  final String variant;

  Map<String, dynamic> toJson() => _$StoredRocketConfigurationDtoToJson(this);
}

@JsonSerializable(createToJson: true, explicitToJson: true)
class StoredMissionDto {
  const StoredMissionDto({
    required this.id,
    required this.name,
    required this.description,
    required this.type,
    required this.orbit,
  });

  factory StoredMissionDto.fromJson(Map<String, dynamic> json) =>
      _$StoredMissionDtoFromJson(json);

  final int id;
  final String name;
  final String description;
  final String type;
  final StoredOrbitDto? orbit;

  Map<String, dynamic> toJson() => _$StoredMissionDtoToJson(this);
}

@JsonSerializable(createToJson: true, explicitToJson: true)
class StoredOrbitDto {
  const StoredOrbitDto({required this.name, required this.abbrev});

  factory StoredOrbitDto.fromJson(Map<String, dynamic> json) =>
      _$StoredOrbitDtoFromJson(json);

  final String name;
  final String abbrev;

  Map<String, dynamic> toJson() => _$StoredOrbitDtoToJson(this);
}

@JsonSerializable(createToJson: true, explicitToJson: true)
class StoredLaunchPadDto {
  const StoredLaunchPadDto({
    required this.id,
    required this.name,
    required this.latitude,
    required this.longitude,
    required this.location,
  });

  factory StoredLaunchPadDto.fromJson(Map<String, dynamic> json) =>
      _$StoredLaunchPadDtoFromJson(json);

  final int id;
  final String name;
  final String latitude;
  final String longitude;
  final StoredPadLocationDto location;

  Map<String, dynamic> toJson() => _$StoredLaunchPadDtoToJson(this);
}

@JsonSerializable(createToJson: true, explicitToJson: true)
class StoredPadLocationDto {
  const StoredPadLocationDto({
    required this.id,
    required this.name,
    required this.countryCode,
  });

  factory StoredPadLocationDto.fromJson(Map<String, dynamic> json) =>
      _$StoredPadLocationDtoFromJson(json);

  final int id;
  final String name;
  final String countryCode;

  Map<String, dynamic> toJson() => _$StoredPadLocationDtoToJson(this);
}
