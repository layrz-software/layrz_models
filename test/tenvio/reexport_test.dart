// ignore_for_file: deprecated_member_use_from_same_package
import 'package:flutter_test/flutter_test.dart';
import 'package:layrz_models/layrz_models.dart';
import 'package:layrz_sdk/layrz_sdk.dart' as sdk;

void main() {
  group('Tenvio re-exports', () {
    test('types are the layrz_sdk ones', () {
      expect(TenvioOrder, sdk.TenvioOrder);
      expect(TenvioItem, sdk.TenvioItem);
      expect(TenvioItemQuantity, sdk.TenvioItemQuantity);
      expect(TenvioDestinationSetup, sdk.TenvioDestinationSetup);
      expect(TenvioOrderStatus.values, sdk.TenvioOrderStatus.values);
    });

    test('TenvioPhotos typedef is TenvioOrderPhotos', () {
      final photos = TenvioPhotos.fromJson({
        'urls': ['a', 'b'],
        'packageId': '1',
      });
      expect(photos, isA<sdk.TenvioOrderPhotos>());
      expect(photos.urls, ['a', 'b']);
    });
  });

  group('Deprecated Tenvio converters', () {
    test('status converters round-trip', () {
      const order = TenvioOrderStatusConverter();
      expect(order.fromJson('PENDING'), TenvioOrderStatus.pending);
      expect(order.toJson(TenvioOrderStatus.pending), 'PENDING');
      expect(const TenvioOrderStatusOrNullConverter().fromJson(null), isNull);
      expect(const TenvioOrderStatusOrNullConverter().toJson(TenvioOrderStatus.finished), 'FINISHED');

      const pkg = TenvioPackageStatusConverter();
      for (final v in TenvioPackageStatus.values) {
        expect(pkg.fromJson(pkg.toJson(v)), v);
      }
      const guide = TenvioDispatchGuideStatusConverter();
      for (final v in TenvioDispatchGuideStatus.values) {
        expect(guide.fromJson(guide.toJson(v)), v);
      }
      const loc = TenvioItemLocationConverter();
      for (final v in TenvioItemLocation.values) {
        expect(loc.fromJson(loc.toJson(v)), v);
      }
      expect(const TenvioItemLocationOrNullConverter().fromJson(null), isNull);
      expect(const TenvioPackageStatusOrNullConverter().toJson(null), isNull);
      expect(const TenvioDispatchGuideStatusOrNullConverter().fromJson('UNKNOWN'), TenvioDispatchGuideStatus.unknown);
    });

    test('property data type and destination type converters round-trip', () {
      const prop = TenvioPropertyDataTypeConverter();
      for (final v in TenvioPropertyDataType.values) {
        expect(prop.fromJson(prop.toJson(v)), v);
      }
      expect(const TenvioPropertyDataTypeOrNullConverter().fromJson(null), isNull);

      const dest = TenvioDestinationTypeConverter();
      for (final v in TenvioDestinationType.values) {
        expect(dest.fromJson(dest.toJson(v)), v);
      }
      expect(const TenvioDestinationTypeOrNullConverter().fromJson(null), isNull);
      expect(() => dest.fromJson('NOPE'), throwsException);
    });
  });
}
