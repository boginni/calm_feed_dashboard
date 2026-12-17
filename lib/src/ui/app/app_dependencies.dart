import 'package:dio/dio.dart';
import 'package:feature_auth/feature_auth.dart';
import 'package:feature_settings/feature_settings.dart';
import 'package:feature_auth_firebase/feature_auth_firebase.dart';
import 'package:feature_url_opener/feature_url_opener.dart';
import 'package:get_it/get_it.dart';
import 'package:feature_auth_sandbox/feature_auth_sandbox.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/environment_settings.dart';
import '../../domain/repositories/global_usage_repository.dart';
import '../../external/repositories/global_usage_repository_impl.dart';
import '../admin/controllers/admin_store.dart';
import '../host_editor/controllers/host_editor_store.dart';
import '../provider_editor/controllers/provider_editor_store.dart';
import '../relay_editor/controllers/relay_editor_store.dart';
import '../ai_hosts/controllers/ai_hosts_store.dart';
import '../dashboard/controllers/dashboard_store.dart';
import '../everyone/controllers/everyone_store.dart';
import '../privacy/controllers/privacy_store.dart';
import '../settings/controllers/settings_store.dart';
import '../settings/controllers/test_data_store.dart';
import '../navigation/controllers/navigation_store.dart';
import '../../domain/repositories/admin_repository.dart';
import '../../domain/repositories/clipboard_repository.dart';
import '../../domain/repositories/ai_hosts_repository.dart';
import '../../domain/repositories/dashboard_repository.dart';
import '../../domain/repositories/privacy_repository.dart';
import '../../domain/repositories/test_data_repository.dart';
import '../../external/datasources/clipboard_datasource.dart';
import '../../external/datasources/firestore_datasource.dart';
import '../../external/interceptors/dio_failure_listener.dart';
import '../../external/repositories/admin_repository_impl.dart';
import '../../external/repositories/clipboard_repository_impl.dart';
import '../../external/repositories/ai_hosts_repository_impl.dart';
import '../../external/repositories/dashboard_repository_impl.dart';
import '../../external/repositories/privacy_repository_impl.dart';
import '../../external/repositories/test_data_repository_impl.dart';

class AppDependencies {
  static final GetIt _app = GetIt.asNewInstance();

  static void init() {
    _registerAll(_app);
  }

  static void _registerAll(GetIt dependencies) {
    const environment = EnvironmentSettings();

    dependencies.registerSingleton(environment);

    final dio = Dio();

    dio.interceptors.add(DioFailureListener());

    dependencies.registerSingleton(dio);

    dependencies.registerFactory<SettingsDatasource>(() {
      final preferences = SharedPreferencesAsync();

      return JsonTextSettingsDatasource(
        readText: () => preferences.getString('settings'),
        writeText: (text) => preferences.setString('settings', text),
      );
    });

    dependencies.registerLazySingleton(
      () => Settings(dependencies.get(), plugins: const [AppearanceSettings()]),
    );

    dependencies.registerLazySingleton<AuthAdapter>(
      environment.usesSandboxAuth
          ? _createSandboxAuth
          : () => _createFirebaseAuth(environment),
    );

    dependencies.registerFactory<UrlOpener>(() => const UrlLauncherUrlOpener());

    dependencies.registerFactory<AuthLegalDocumentRepository>(
      () => const AssetAuthLegalDocumentRepository(),
    );

    dependencies.registerFactory<AuthSessionRepository>(
      () => dependencies.get<AuthAdapter>().session,
    );

    dependencies.registerFactory(
      () => FirestoreDatasource(
        dependencies.get(),
        dependencies.get(),
        projectId: environment.firebaseProjectId,
        emulatorHost: environment.firestoreEmulatorHost,
      ),
    );

    dependencies.registerFactory<TestDataRepository>(
      () => TestDataRepositoryImpl(dependencies.get()),
    );
    dependencies.registerFactory<PrivacyRepository>(
      () => PrivacyRepositoryImpl(dependencies.get()),
    );
    dependencies.registerFactory<AiHostsRepository>(
      () => AiHostsRepositoryImpl(dependencies.get()),
    );
    dependencies.registerFactory<DashboardRepository>(
      () => DashboardRepositoryImpl(
        dependencies.get(),
        usageDays: environment.usageDays,
      ),
    );

    dependencies.registerFactory<GlobalUsageRepository>(
      () => GlobalUsageRepositoryImpl(
        dependencies.get(),
        usageDays: environment.usageDays,
      ),
    );

    dependencies.registerLazySingleton(NavigationStore.new);
    _registerPageStores(dependencies);

    dependencies.registerFactory(ClipboardDatasource.new);
    dependencies.registerFactory<ClipboardRepository>(
      () => ClipboardRepositoryImpl(dependencies.get()),
    );

    dependencies.registerFactory<AdminRepository>(
      () => AdminRepositoryImpl(
        dependencies.get(),
        usageDays: environment.usageDays,
      ),
    );
  }

  static AuthAdapter _createSandboxAuth() {
    final preferences = SharedPreferencesAsync();

    return createSandboxAuthAdapter(
      PreferencesAuthSessionDatasource(
        preferences,
        storageKey: 'sandbox_auth_session',
      ),
      SandboxAuthDatasource(
        SandboxAccountsDatasource(
          PreferencesAuthSessionDatasource(
            preferences,
            storageKey: 'sandbox_auth_accounts',
          ),
        ),
        verifiesEmailOnSignUp: true,
        responseDelay: const Duration(milliseconds: 500),
        store: SandboxAuthStore(),
      ),
    );
  }

  static AuthAdapter _createFirebaseAuth(EnvironmentSettings environment) {
    if (environment.firebaseApiKey.isEmpty &&
        environment.authEmulatorHost.isEmpty) {
      throw StateError(
        'FIREBASE_API_KEY is empty: run with --dart-define-from-file=debug.env '
        '(or release.env, emulator.env)',
      );
    }

    final firebaseAuth = createFirebaseAuthAdapter(
      Dio(),
      RememberableAuthSessionDatasource(
        PreferencesAuthSessionDatasource(SharedPreferencesAsync()),
      ),
      settings: FirebaseAuthSettingsEntity(
        apiKey: environment.firebaseApiKey,
        emulatorHost: environment.authEmulatorHost,
        isDebugMode: environment.isAuthDebugMode,
      ),
    );

    return AuthAdapter(
      isDebugMode: firebaseAuth.isDebugMode,
      rememberSession: firebaseAuth.rememberSession,
      session: firebaseAuth.session,
      emailPassword: firebaseAuth.emailPassword,
      passwordRecovery: firebaseAuth.passwordRecovery,
      emailVerification: firebaseAuth.emailVerification,
    );
  }

  static void restart() {
    _app.reset();
  }

  static T get<T extends Object>({
    dynamic param1,
    dynamic param2,
    String? instanceName,
    Type? type,
  }) => _app.get();

  static void registerSingleton<T extends Object>(T instance) {
    _app.registerSingleton(instance);
  }

  /// Page stores live as long as the app: opening a page again shows what it already loaded while it refreshes.
  static void _registerPageStores(GetIt dependencies) {
    dependencies.registerLazySingleton(EveryoneStore.new);
    dependencies.registerLazySingleton(DashboardStore.new);
    dependencies.registerLazySingleton(AiHostsStore.new);
    dependencies.registerLazySingleton(PrivacyStore.new);
    dependencies.registerLazySingleton(AdminStore.new);
    dependencies.registerLazySingleton(ProviderEditorStore.new);
    dependencies.registerLazySingleton(HostEditorStore.new);
    dependencies.registerLazySingleton(RelayEditorStore.new);
    dependencies.registerLazySingleton(SettingsStore.new);
    dependencies.registerLazySingleton(TestDataStore.new);
  }
}
