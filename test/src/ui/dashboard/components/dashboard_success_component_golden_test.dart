import 'package:calm_feed_dashboard/src/ui/dashboard/components/dashboard_success_component.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:golden_toolkit/golden_toolkit.dart';

import '../../../../fixtures.dart';
import '../../../../material_app_testing.dart';

void main() async {
  TestWidgetsFlutterBinding.ensureInitialized();
  await loadAppFonts();

  for (final themeMode in [ThemeMode.light, ThemeMode.dark]) {
    testGoldens('the dashboard, ${themeMode.name}', (tester) async {
      await tester.pumpWidgetBuilder(
        MaterialAppTesting(
          themeMode: themeMode,
          builder: (context) {
            return DashboardSuccessComponent(
              dashboard: userDashboard,
              isSaving: false,
              onForgetDevice: (deviceId) {},
            );
          },
        ),
        surfaceSize: const Size(900, 1700),
      );
      await screenMatchesGolden(tester, 'dashboard_success_${themeMode.name}');
    });
  }
}
