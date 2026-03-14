// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:ai_chat_flutter/core/network/dio_client.dart' as _i824;
import 'package:ai_chat_flutter/features/login/data/datasources/login_remote_datasource.dart'
    as _i287;
import 'package:ai_chat_flutter/features/login/data/repositories/login_repository_impl.dart'
    as _i256;
import 'package:ai_chat_flutter/features/login/domain/repositories/login_repository.dart'
    as _i981;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i824.DioClient>(() => _i824.DioClient());
    gh.lazySingleton<_i287.LoginRemoteDatasource>(
      () => _i287.LoginRemoteDatasource(),
    );
    gh.lazySingleton<_i981.LoginRepository>(
      () => _i256.LoginRepositoryImpl(gh<_i287.LoginRemoteDatasource>()),
    );
    return this;
  }
}
