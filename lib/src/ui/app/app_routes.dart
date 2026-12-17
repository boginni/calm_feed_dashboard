import 'package:custom_go_router/custom_go_router.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../auth/routes/legal_document_route.dart';
import '../auth/routes/auth_action_route.dart';
import '../auth/routes/email_verification_route.dart';
import '../auth/routes/one_time_code_route.dart';
import '../auth/routes/password_recovery_route.dart';
import '../auth/routes/password_reset_route.dart';
import '../auth/routes/sign_in_route.dart';
import '../auth/routes/sign_up_route.dart';
import '../admin/admin_route.dart';
import '../ai_hosts/ai_hosts_route.dart';
import '../dashboard/dashboard_route.dart';
import '../host_editor/host_editor_route.dart';
import '../provider_editor/provider_editor_route.dart';
import '../relay_editor/relay_editor_route.dart';
import '../everyone/everyone_route.dart';
import '../privacy/privacy_route.dart';
import '../settings/settings_route.dart';
import '../splash/splash_route.dart';

class AppRoutes {
  AppRoutes({this.initialPath = ''});

  final String initialPath;

  GoRouter? _router;

  final navigatorKey = GlobalKey<NavigatorState>();

  GoRouter get routes {
    return _router ??= GoRouter(
      initialLocation: initialPath.isEmpty
          ? SplashRoute().toPath()
          : initialPath,
      navigatorKey: navigatorKey,
      routes: [
        CustomGoRoute(
          config: SplashRouteConfig(),
        ),
        CustomGoRoute(
          config: DashboardRouteConfig(),
        ),
        CustomGoRoute(
          config: AiHostsRouteConfig(),
        ),
        CustomGoRoute(
          config: EveryoneRouteConfig(),
        ),
        CustomGoRoute(
          config: PrivacyRouteConfig(),
        ),
        CustomGoRoute(
          config: AdminRouteConfig(),
        ),
        CustomGoRoute(
          config: InfrastructureRouteConfig(),
        ),
        CustomGoRoute(
          config: AiProvidersRouteConfig(),
        ),
        CustomGoRoute(
          config: NewProviderRouteConfig(),
        ),
        CustomGoRoute(
          config: ProviderEditorRouteConfig(),
        ),
        CustomGoRoute(
          config: HostEditorRouteConfig(),
        ),
        CustomGoRoute(
          config: NewRelayRouteConfig(),
        ),
        CustomGoRoute(
          config: RelayEditorRouteConfig(),
        ),
        CustomGoRoute(
          config: SettingsRouteConfig(),
        ),
        CustomGoRoute(
          config: AppearanceRouteConfig(),
        ),
        CustomGoRoute(
          config: TestDataRouteConfig(),
        ),
        CustomGoRoute(
          config: LegalDocumentRouteConfig(),
        ),
        CustomGoRoute(
          config: SignInRouteConfig(),
        ),
        CustomGoRoute(
          config: SignUpRouteConfig(),
        ),
        CustomGoRoute(
          config: PasswordRecoveryRouteConfig(),
        ),
        CustomGoRoute(
          config: PasswordResetRouteConfig(),
        ),
        CustomGoRoute(
          config: OneTimeCodeRouteConfig(),
        ),
        CustomGoRoute(
          config: EmailVerificationRouteConfig(),
        ),
        CustomGoRoute(
          config: AuthActionRouteConfig(),
        ),
      ],
    );
  }
}
