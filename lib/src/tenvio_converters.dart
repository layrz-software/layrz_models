part of '../layrz_models.dart';

/// [TenvioPhotos] is the former name of [TenvioOrderPhotos] in `layrz_sdk`.
///
/// Behaviour differences: `urls` is now `List<String>` and `packagedId` is now `packageId`.
@Deprecated('Use TenvioOrderPhotos from layrz_sdk instead')
typedef TenvioPhotos = TenvioOrderPhotos;

const _tenvioConverterDeprecation = 'Now, uses the native converter from json_serializable and @JsonEnum decorator';

@Deprecated(_tenvioConverterDeprecation)
class TenvioDestinationTypeConverter implements JsonConverter<TenvioDestinationType, String> {
  @Deprecated(_tenvioConverterDeprecation)
  const TenvioDestinationTypeConverter();

  @override
  TenvioDestinationType fromJson(String json) =>
      TenvioDestinationType.fromJson(json) ?? (throw Exception('Unknown TenvioDestinationType: $json'));

  @override
  String toJson(TenvioDestinationType object) => object.toJson();
}

@Deprecated(_tenvioConverterDeprecation)
class TenvioDestinationTypeOrNullConverter implements JsonConverter<TenvioDestinationType?, String?> {
  @Deprecated(_tenvioConverterDeprecation)
  const TenvioDestinationTypeOrNullConverter();

  @override
  TenvioDestinationType? fromJson(String? json) => json == null
      ? null
      : TenvioDestinationType.fromJson(json) ?? (throw Exception('Unknown TenvioDestinationType: $json'));

  @override
  String? toJson(TenvioDestinationType? object) => object?.toJson();
}

@Deprecated(_tenvioConverterDeprecation)
class TenvioDispatchGuideStatusConverter implements JsonConverter<TenvioDispatchGuideStatus, String> {
  @Deprecated(_tenvioConverterDeprecation)
  const TenvioDispatchGuideStatusConverter();

  @override
  TenvioDispatchGuideStatus fromJson(String json) => TenvioDispatchGuideStatus.fromJson(json);

  @override
  String toJson(TenvioDispatchGuideStatus object) => object.toJson();
}

@Deprecated(_tenvioConverterDeprecation)
class TenvioDispatchGuideStatusOrNullConverter implements JsonConverter<TenvioDispatchGuideStatus?, String?> {
  @Deprecated(_tenvioConverterDeprecation)
  const TenvioDispatchGuideStatusOrNullConverter();

  @override
  TenvioDispatchGuideStatus? fromJson(String? json) => json == null ? null : TenvioDispatchGuideStatus.fromJson(json);

  @override
  String? toJson(TenvioDispatchGuideStatus? object) => object?.toJson();
}

@Deprecated(_tenvioConverterDeprecation)
class TenvioOrderStatusConverter implements JsonConverter<TenvioOrderStatus, String> {
  @Deprecated(_tenvioConverterDeprecation)
  const TenvioOrderStatusConverter();

  @override
  TenvioOrderStatus fromJson(String json) => TenvioOrderStatus.fromJson(json);

  @override
  String toJson(TenvioOrderStatus object) => object.toJson();
}

@Deprecated(_tenvioConverterDeprecation)
class TenvioOrderStatusOrNullConverter implements JsonConverter<TenvioOrderStatus?, String?> {
  @Deprecated(_tenvioConverterDeprecation)
  const TenvioOrderStatusOrNullConverter();

  @override
  TenvioOrderStatus? fromJson(String? json) => json == null ? null : TenvioOrderStatus.fromJson(json);

  @override
  String? toJson(TenvioOrderStatus? object) => object?.toJson();
}

@Deprecated(_tenvioConverterDeprecation)
class TenvioPackageStatusConverter implements JsonConverter<TenvioPackageStatus, String> {
  @Deprecated(_tenvioConverterDeprecation)
  const TenvioPackageStatusConverter();

  @override
  TenvioPackageStatus fromJson(String json) => TenvioPackageStatus.fromJson(json);

  @override
  String toJson(TenvioPackageStatus object) => object.toJson();
}

@Deprecated(_tenvioConverterDeprecation)
class TenvioPackageStatusOrNullConverter implements JsonConverter<TenvioPackageStatus?, String?> {
  @Deprecated(_tenvioConverterDeprecation)
  const TenvioPackageStatusOrNullConverter();

  @override
  TenvioPackageStatus? fromJson(String? json) => json == null ? null : TenvioPackageStatus.fromJson(json);

  @override
  String? toJson(TenvioPackageStatus? object) => object?.toJson();
}

@Deprecated(_tenvioConverterDeprecation)
class TenvioItemLocationConverter implements JsonConverter<TenvioItemLocation, String> {
  @Deprecated(_tenvioConverterDeprecation)
  const TenvioItemLocationConverter();

  @override
  TenvioItemLocation fromJson(String json) => TenvioItemLocation.fromJson(json);

  @override
  String toJson(TenvioItemLocation object) => object.toJson();
}

@Deprecated(_tenvioConverterDeprecation)
class TenvioItemLocationOrNullConverter implements JsonConverter<TenvioItemLocation?, String?> {
  @Deprecated(_tenvioConverterDeprecation)
  const TenvioItemLocationOrNullConverter();

  @override
  TenvioItemLocation? fromJson(String? json) => json == null ? null : TenvioItemLocation.fromJson(json);

  @override
  String? toJson(TenvioItemLocation? object) => object?.toJson();
}

@Deprecated(_tenvioConverterDeprecation)
class TenvioPropertyDataTypeConverter implements JsonConverter<TenvioPropertyDataType, String> {
  @Deprecated(_tenvioConverterDeprecation)
  const TenvioPropertyDataTypeConverter();

  @override
  TenvioPropertyDataType fromJson(String json) => TenvioPropertyDataType.fromJson(json);

  @override
  String toJson(TenvioPropertyDataType object) => object.toJson();
}

@Deprecated(_tenvioConverterDeprecation)
class TenvioPropertyDataTypeOrNullConverter implements JsonConverter<TenvioPropertyDataType?, String?> {
  @Deprecated(_tenvioConverterDeprecation)
  const TenvioPropertyDataTypeOrNullConverter();

  @override
  TenvioPropertyDataType? fromJson(String? json) => json == null ? null : TenvioPropertyDataType.fromJson(json);

  @override
  String? toJson(TenvioPropertyDataType? object) => object?.toJson();
}
