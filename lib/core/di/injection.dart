import 'package:bluetide/core/di/injection.config.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

/// Global service locator instance.
final getIt = GetIt.instance;

/// Initialises all dependencies registered via `@injectable` / `@module`.
@InjectableInit(preferRelativeImports: true)
Future<void> configureDependencies() async => getIt.init();

/// Provides third-party singletons that can't be annotated directly.
@module
abstract class ExternalModule {
  @lazySingleton
  FlutterSecureStorage get secureStorage => const FlutterSecureStorage(
        aOptions: AndroidOptions(encryptedSharedPreferences: true),
        iOptions: IOSOptions(
          accessibility: KeychainAccessibility.first_unlock_this_device,
        ),
      );
}
