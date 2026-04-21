import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../core/network/network_client.dart';
import '../data/datasources/task_local_data_source.dart';
import '../data/datasources/task_remote_data_source.dart';
import '../data/datasources/kpi_remote_datasource.dart';
import '../data/repositories/task_repository_impl.dart';
import '../data/repositories/kpi_repository_impl.dart';
import '../domain/repositories/task_repository.dart' as domain_repo;
import '../domain/repositories/kpi_repository.dart' as kpi_domain_repo;
import '../domain/usecases/get_tasks.dart';
import '../domain/usecases/update_task_field.dart';
import '../domain/usecases/get_kpis.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // External
  sl.registerLazySingleton(() => http.Client());
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);

  // Core
  sl.registerLazySingleton(() => NetworkClient(sl()));

  // Data sources
  sl.registerLazySingleton<TaskRemoteDataSource>(
    () => TaskRemoteDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<TaskLocalDataSource>(
    () => TaskLocalDataSourceImpl(),
  );
  sl.registerLazySingleton<KpiRemoteDataSource>(
    () => KpiRemoteDataSourceImpl(client: sl()),
  );

  // Repository
  sl.registerLazySingleton<domain_repo.TaskRepository>(
    () => TaskRepositoryImpl(sl(), sl()),
  );
  sl.registerLazySingleton<kpi_domain_repo.KpiRepository>(
    () => KpiRepositoryImpl(remoteDataSource: sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => GetTasks(sl<domain_repo.TaskRepository>()));
  sl.registerLazySingleton(
    () => UpdateTaskField(sl<domain_repo.TaskRepository>()),
  );
  sl.registerLazySingleton(() => GetKpis(sl<kpi_domain_repo.KpiRepository>()));
}
