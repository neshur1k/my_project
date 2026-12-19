// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:my_project/data/cinema_database.dart' as _i951;
import 'package:my_project/data/cinema_repository.dart' as _i967;
import 'package:my_project/pages/home/bloc/home_bloc.dart' as _i906;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i951.AppDatabase>(() => _i951.AppDatabase());
    gh.lazySingleton<_i967.CinemaRepository>(
      () => _i967.CinemaRepository(gh<_i951.AppDatabase>()),
    );
    gh.factory<_i906.HomeBloc>(
      () => _i906.HomeBloc(gh<_i967.CinemaRepository>()),
    );
    return this;
  }
}
