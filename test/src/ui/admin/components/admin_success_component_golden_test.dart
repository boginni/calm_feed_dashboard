import 'package:calm_feed_dashboard/src/ui/admin/components/admin_success_component.dart';
import 'package:calm_feed_dashboard/src/ui/navigation/navigation_section_enum.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:golden_toolkit/golden_toolkit.dart';

import '../../../../fixtures.dart';
import '../../../../material_app_testing.dart';

void main() async {
  TestWidgetsFlutterBinding.ensureInitialized();
  await loadAppFonts();

  testGoldens('the admin dashboard', (tester) async {
    await tester.pumpWidgetBuilder(
      MaterialAppTesting(
        builder: (context) {
          return AdminSuccessComponent(
            section: NavigationSectionEnum.admin,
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
          );
        },
      ),
      surfaceSize: const Size(1000, 1700),
    );
    await screenMatchesGolden(tester, 'admin_success');
  });
}
