// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stored_launch_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoredLaunchDto _$StoredLaunchDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('StoredLaunchDto', json, ($checkedConvert) {
      final val = StoredLaunchDto(
        id: $checkedConvert('id', (v) => v as String),
        name: $checkedConvert('name', (v) => v as String),
        status: $checkedConvert(
          'status',
          (v) => StoredLaunchStatusDto.fromJson(v as Map<String, dynamic>),
        ),
        net: $checkedConvert('net', (v) => v as String),
        provider: $checkedConvert(
          'provider',
          (v) => StoredLaunchProviderDto.fromJson(v as Map<String, dynamic>),
        ),
        rocket: $checkedConvert(
          'rocket',
          (v) =>
              StoredRocketConfigurationDto.fromJson(v as Map<String, dynamic>),
        ),
        mission: $checkedConvert(
          'mission',
          (v) => v == null
              ? null
              : StoredMissionDto.fromJson(v as Map<String, dynamic>),
        ),
        pad: $checkedConvert(
          'pad',
          (v) => StoredLaunchPadDto.fromJson(v as Map<String, dynamic>),
        ),
        imageUrl: $checkedConvert('imageUrl', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$StoredLaunchDtoToJson(StoredLaunchDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'status': instance.status.toJson(),
      'net': instance.net,
      'provider': instance.provider.toJson(),
      'rocket': instance.rocket.toJson(),
      'mission': instance.mission?.toJson(),
      'pad': instance.pad.toJson(),
      'imageUrl': instance.imageUrl,
    };

StoredLaunchStatusDto _$StoredLaunchStatusDtoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('StoredLaunchStatusDto', json, ($checkedConvert) {
  final val = StoredLaunchStatusDto(
    id: $checkedConvert('id', (v) => (v as num).toInt()),
    name: $checkedConvert('name', (v) => v as String),
    abbrev: $checkedConvert('abbrev', (v) => v as String),
    description: $checkedConvert('description', (v) => v as String),
  );
  return val;
});

Map<String, dynamic> _$StoredLaunchStatusDtoToJson(
  StoredLaunchStatusDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'abbrev': instance.abbrev,
  'description': instance.description,
};

StoredLaunchProviderDto _$StoredLaunchProviderDtoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('StoredLaunchProviderDto', json, ($checkedConvert) {
  final val = StoredLaunchProviderDto(
    id: $checkedConvert('id', (v) => (v as num).toInt()),
    name: $checkedConvert('name', (v) => v as String),
    type: $checkedConvert('type', (v) => v as String),
  );
  return val;
});

Map<String, dynamic> _$StoredLaunchProviderDtoToJson(
  StoredLaunchProviderDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'type': instance.type,
};

StoredRocketConfigurationDto _$StoredRocketConfigurationDtoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('StoredRocketConfigurationDto', json, ($checkedConvert) {
  final val = StoredRocketConfigurationDto(
    id: $checkedConvert('id', (v) => (v as num).toInt()),
    name: $checkedConvert('name', (v) => v as String),
    fullName: $checkedConvert('fullName', (v) => v as String),
    variant: $checkedConvert('variant', (v) => v as String),
  );
  return val;
});

Map<String, dynamic> _$StoredRocketConfigurationDtoToJson(
  StoredRocketConfigurationDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'fullName': instance.fullName,
  'variant': instance.variant,
};

StoredMissionDto _$StoredMissionDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('StoredMissionDto', json, ($checkedConvert) {
      final val = StoredMissionDto(
        id: $checkedConvert('id', (v) => (v as num).toInt()),
        name: $checkedConvert('name', (v) => v as String),
        description: $checkedConvert('description', (v) => v as String),
        type: $checkedConvert('type', (v) => v as String),
        orbit: $checkedConvert(
          'orbit',
          (v) => v == null
              ? null
              : StoredOrbitDto.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$StoredMissionDtoToJson(StoredMissionDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'type': instance.type,
      'orbit': instance.orbit?.toJson(),
    };

StoredOrbitDto _$StoredOrbitDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('StoredOrbitDto', json, ($checkedConvert) {
      final val = StoredOrbitDto(
        name: $checkedConvert('name', (v) => v as String),
        abbrev: $checkedConvert('abbrev', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$StoredOrbitDtoToJson(StoredOrbitDto instance) =>
    <String, dynamic>{'name': instance.name, 'abbrev': instance.abbrev};

StoredLaunchPadDto _$StoredLaunchPadDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('StoredLaunchPadDto', json, ($checkedConvert) {
      final val = StoredLaunchPadDto(
        id: $checkedConvert('id', (v) => (v as num).toInt()),
        name: $checkedConvert('name', (v) => v as String),
        latitude: $checkedConvert('latitude', (v) => v as String),
        longitude: $checkedConvert('longitude', (v) => v as String),
        location: $checkedConvert(
          'location',
          (v) => StoredPadLocationDto.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$StoredLaunchPadDtoToJson(StoredLaunchPadDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'location': instance.location.toJson(),
    };

StoredPadLocationDto _$StoredPadLocationDtoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('StoredPadLocationDto', json, ($checkedConvert) {
  final val = StoredPadLocationDto(
    id: $checkedConvert('id', (v) => (v as num).toInt()),
    name: $checkedConvert('name', (v) => v as String),
    countryCode: $checkedConvert('countryCode', (v) => v as String),
  );
  return val;
});

Map<String, dynamic> _$StoredPadLocationDtoToJson(
  StoredPadLocationDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'countryCode': instance.countryCode,
};
