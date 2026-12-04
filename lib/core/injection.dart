import 'package:get_it/get_it.dart';

import '../data/datasources/inspection_local_datasource.dart';
import '../data/repositories/inspection_repository_impl.dart';
import '../domain/repositories/inspection_repository.dart';
import '../domain/usecases/complete_inspection.dart';
import '../domain/usecases/get_inspections.dart';
import '../presentation/bloc/inspections/inspections_bloc.dart';

final sl = GetIt.instance;

Future<void> configureDependencies() async {
  sl
    ..registerLazySingleton<InspectionLocalDataSource>(
      InspectionLocalDataSourceImpl.new,
    )
    ..registerLazySingleton<InspectionRepository>(
      () => InspectionRepositoryImpl(sl()),
    )
    ..registerLazySingleton(() => GetInspections(sl()))
    ..registerLazySingleton(() => CompleteInspection(sl()))
    ..registerFactory(
      () => InspectionsBloc(
        getInspections: sl(),
        completeInspection: sl(),
      ),
    );
}
