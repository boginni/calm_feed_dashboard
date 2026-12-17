import 'package:calm_feed_dashboard/src/domain/dto/entities/audit_source_enum.dart';
import 'package:calm_feed_dashboard/src/domain/dto/entities/usage_settings_entity.dart';
import 'package:calm_feed_dashboard/src/domain/dto/entities/daily_usage_entity.dart';
import 'package:calm_feed_dashboard/src/external/dto/models/daily_usage_model.dart';
import 'package:calm_feed_dashboard/src/external/dto/models/firestore_document_model.dart';
import 'package:calm_feed_dashboard/src/external/dto/models/user_profile_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('FirestoreDocumentModel', () {
    test(
      'given a usage document from the relay '
      'when it is read '
      'then counts, devices with dots in their ids and the day come out',
      () {
        final document = FirestoreDocumentModel.fromJson({
          'name':
              'projects/p/databases/(default)/documents/users/u/usage/2026-12-15',
          'fields': {
            'host': {'integerValue': '30'},
            'free': {'integerValue': '5'},
            'cache': {'integerValue': '7'},
            'failed': {'integerValue': '2'},
            'costUsd': {'doubleValue': 0.25},
            'devices': {
              'mapValue': {
                'fields': {
                  'phone.1': {'integerValue': '12'},
                },
              },
            },
          },
        });

        final usage = DailyUsageModel(document).toEntity();

        expect(usage.day, DateTime.utc(2026, 12, 15));
        expect(usage.items, 42);
        expect(usage.counts.failed, 2);
        expect(usage.costUsd, 0.25);
        expect(usage.itemsByDevice, {'phone.1': 12});
      },
    );

    test(
      'given a value '
      'when it is encoded and decoded '
      'then it is the same',
      () {
        final value = {
          'sources': ['host', 'free'],
          'limit': 5,
          'off': false,
          'none': null,
        };

        final encoded = FirestoreDocumentModel.encodeValue(value);

        expect(FirestoreDocumentModel.decodeValue(encoded), value);
      },
    );

    test(
      'given a user the relay just created, with no audit choice '
      'when it is read '
      'then every source counts as chosen and an unknown one is dropped',
      () {
        final profile = UserProfileModel(
          FirestoreDocumentModel.fromJson({
            'name': 'x/users/u1',
            'fields': {
              'customUsage': {'booleanValue': true},
              'allowedSources': {
                'arrayValue': {
                  'values': [
                    {'stringValue': 'free'},
                    {'stringValue': 'gpu-farm'},
                  ],
                },
              },
            },
          }),
        ).toEntity();

        expect(profile.allowedSources, [AuditSourceEnum.free]);
        expect(profile.chosenSources, AuditSourceEnum.values);
        expect(profile.usedSources, [AuditSourceEnum.free]);
        expect(profile.monthlyLimit, isNull);
      },
    );

    test(
      'given a user without their own settings '
      'when it is read '
      'then the settings for everyone apply',
      () {
        final profile = UserProfileModel(
          FirestoreDocumentModel.fromJson({
            'name': 'x/users/u2',
            'fields': {
              'allowedSources': {
                'arrayValue': {
                  'values': [
                    {'stringValue': 'paid'},
                  ],
                },
              },
              'monthlyLimit': {'integerValue': '10'},
            },
          }),
          usageSettings: const UsageSettingsEntity(
            allowedSources: [AuditSourceEnum.host],
          ),
        ).toEntity();

        expect(profile.hasCustomUsage, isFalse);
        expect(profile.allowedSources, [AuditSourceEnum.host]);
        expect(profile.monthlyLimit, isNull);
      },
    );
  });

  group('DailyUsageModel.fillDays', () {
    test(
      'given two counted days '
      'when a week is filled '
      'then there are seven days, oldest first, the missing ones empty',
      () {
        final days = DailyUsageModel.fillDays(
          [DailyUsageEntity(day: DateTime.utc(2026, 12, 13))],
          today: DateTime.utc(2026, 12, 15, 22),
          count: 7,
        );

        expect(days, hasLength(7));
        expect(days.first.day, DateTime.utc(2026, 12, 9));
        expect(days.last.day, DateTime.utc(2026, 12, 15));
      },
    );
  });
}
