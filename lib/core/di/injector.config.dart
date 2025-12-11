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
import 'package:learn_flutter_project/features/note/data/datasources/local/note_local_datasource.dart'
    as _i548;
import 'package:learn_flutter_project/features/note/data/repositories/note_repository_impl.dart'
    as _i139;
import 'package:learn_flutter_project/features/note/domain/repositories/note_repository.dart'
    as _i634;
import 'package:learn_flutter_project/features/note/presentation/viewmodels/note_viewmodel.dart'
    as _i75;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i548.NoteLocalDatasource>(
      () => _i548.NoteLocalDatasource(),
    );
    gh.lazySingleton<_i634.NoteRepository>(
      () => _i139.NoteRepositoryImpl(gh<_i548.NoteLocalDatasource>()),
    );
    gh.factory<_i75.NoteViewModel>(
      () => _i75.NoteViewModel(gh<_i634.NoteRepository>()),
    );
    return this;
  }
}
