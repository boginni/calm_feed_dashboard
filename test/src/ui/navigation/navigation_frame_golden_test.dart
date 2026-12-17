import 'package:calm_feed_dashboard/src/domain/dto/entities/global_usage_entity.dart';
import 'package:calm_feed_dashboard/src/ui/admin/components/admin_success_component.dart';
import 'package:calm_feed_dashboard/src/ui/everyone/components/everyone_totals_card.dart';
import 'package:calm_feed_dashboard/src/ui/navigation/components/card_columns_component.dart';
import 'package:calm_feed_dashboard/src/ui/navigation/components/navigation_frame_component.dart';
import 'package:calm_feed_dashboard/src/ui/navigation/navigation_section_enum.dart';
import 'package:calm_feed_dashboard/src/ui/usage/components/usage_chart_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:golden_toolkit/golden_toolkit.dart';

import '../../../fixtures.dart';
import '../../../material_app_testing.dart';

void main() async {
  TestWidgetsFlutterBinding.ensureInitialized();
  await loadAppFonts();

  final everyone = GlobalUsageEntity(
    usage: adminDashboard.usage,
    days: adminDashboard.days,
  );

  testGoldens('everyone, in the drawer frame, on a wide window', (
    tester,
  ) async {
    await tester.pumpWidgetBuilder(
      MaterialAppTesting(
        builder: (context) {
          return NavigationFrameComponent(
            section: NavigationSectionEnum.everyone,
            isAdmin: true,
            title: 'Everyone',
            onSelect: (section) {},
            body: CardColumnsComponent(
              left: [
                EveryoneTotalsCard(usage: everyone),
                UsageChartCard(
                  usage: everyone.usage,
                  title: 'Last 30 days',
                ),
              ],
            ),
          );
        },
      ),
      surfaceSize: const Size(1440, 860),
    );
    await screenMatchesGolden(tester, 'frame_everyone');
  });

  testGoldens('the AI hosts page, in the drawer frame', (tester) async {
    await tester.pumpWidgetBuilder(
      MaterialAppTesting(
        builder: (context) {
          return NavigationFrameComponent(
            section: NavigationSectionEnum.infrastructure,
            isAdmin: true,
            title: 'AI hosts',
            onSelect: (section) {},
            body: AdminSuccessComponent(
              section: NavigationSectionEnum.infrastructure,
              dashboard: adminDashboard,
              onEditUser: (user) {},
              onEditUsageSettings: () {},
              now: lastSeen.add(const Duration(minutes: 1)),
              onAddProvider: () {},
              onEditProvider: (provider) {},
              onProviderEnabledChanged: (provider, isEnabled) {},
              onRemoveProvider: (provider) {},
              onEditHost: (host) {},
              onHostEnabledChanged: (host, isEnabled) {},
              onRemoveHost: (host) {},
              onAddRelay: () {},
              onEditRelay: (relay) {},
              onPointUsersToRelay: (relay) {},
              onRemoveRelay: (relay) {},
              onCopy: (text) {},
            ),
          );
        },
      ),
      surfaceSize: const Size(1440, 860),
    );
    await screenMatchesGolden(tester, 'frame_ai_hosts');
  });
}
