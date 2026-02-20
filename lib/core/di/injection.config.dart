// ignore_for_file: type=lint
// coverage:ignore-file
// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i4;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i3;
import 'package:get_it/get_it.dart' as _i1;
import 'package:injectable/injectable.dart' as _i2;

import '../network/api_client.dart' as _i6;
import '../network/auth_interceptor.dart' as _i5;
import 'injection.dart' as _i7;

extension GetItInjectableX on _i1.GetIt {
  _i1.GetIt init({
    String? environment,
    _i2.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i2.GetItHelper(this, environment, environmentFilter);
    final externalModule = _i7.ExternalModule();
    final networkModule = _i6.NetworkModule();
    gh.lazySingleton<_i3.FlutterSecureStorage>(
      () => externalModule.secureStorage,
    );
    gh.lazySingleton<_i5.AuthInterceptor>(
      () => _i5.AuthInterceptor(gh<_i3.FlutterSecureStorage>()),
    );
    gh.lazySingleton<_i4.Dio>(
      () => networkModule.dio(gh<_i5.AuthInterceptor>()),
    );
    return this;
  }
}
