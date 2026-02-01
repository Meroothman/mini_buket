import 'package:get_it/get_it.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'core/constants/app_constants.dart';

// Bucket List
import 'features/bucket_list/data/datasources/bucket_local_datasource.dart';
import 'features/bucket_list/data/repositories/bucket_repository_impl.dart';
import 'features/bucket_list/domain/repositories/bucket_repository.dart';
import 'features/bucket_list/domain/usecases/add_task.dart';
import 'features/bucket_list/domain/usecases/delete_task.dart';
import 'features/bucket_list/domain/usecases/get_tasks.dart';
import 'features/bucket_list/domain/usecases/toggle_task.dart';
import 'features/bucket_list/presentation/cubit/bucket_cubit.dart';

// Gratitude Jar
import 'features/gratitude_jar/data/datasources/gratitude_local_datasource.dart';
import 'features/gratitude_jar/data/repositories/gratitude_repository_impl.dart';
import 'features/gratitude_jar/domain/repositories/gratitude_repository.dart';
import 'features/gratitude_jar/domain/usecases/add_note.dart';
import 'features/gratitude_jar/domain/usecases/delete_note.dart';
import 'features/gratitude_jar/domain/usecases/empty_jar.dart';
import 'features/gratitude_jar/domain/usecases/get_notes.dart';
import 'features/gratitude_jar/presentation/cubit/gratitude_cubit.dart';

// Wheel
import 'features/wheel/data/datasources/wheel_local_datasource.dart';
import 'features/wheel/data/repositories/wheel_repository_impl.dart';
import 'features/wheel/domain/repositories/wheel_repository.dart';
import 'features/wheel/domain/usecases/add_option.dart';
import 'features/wheel/domain/usecases/clear_options.dart';
import 'features/wheel/domain/usecases/get_options.dart';
import 'features/wheel/presentation/cubit/wheel_cubit.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Initialize Hive
  await Hive.initFlutter();
  
  // Open boxes
  final bucketBox = await Hive.openBox(AppConstants.bucketBoxName);
  final gratitudeBox = await Hive.openBox(AppConstants.gratitudeBoxName);
  final wheelBox = await Hive.openBox(AppConstants.wheelBoxName);

  // Register Hive boxes
  sl.registerLazySingleton<Box>(() => bucketBox, instanceName: 'bucketBox');
  sl.registerLazySingleton<Box>(() => gratitudeBox, instanceName: 'gratitudeBox');
  sl.registerLazySingleton<Box>(() => wheelBox, instanceName: 'wheelBox');

  // ============ BUCKET LIST ============
  
  // Cubit
  sl.registerFactory(
    () => BucketCubit(
      getTasks: sl(),
      addTask: sl(),
      toggleTask: sl(),
      deleteTask: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetTasks(sl()));
  sl.registerLazySingleton(() => AddTask(sl()));
  sl.registerLazySingleton(() => ToggleTask(sl()));
  sl.registerLazySingleton(() => DeleteTask(sl()));

  // Repository
  sl.registerLazySingleton<BucketRepository>(
    () => BucketRepositoryImpl(sl()),
  );

  // Data Source
  sl.registerLazySingleton<BucketLocalDataSource>(
    () => BucketLocalDataSourceImpl(sl(instanceName: 'bucketBox')),
  );

  // ============ GRATITUDE JAR ============
  
  // Cubit
  sl.registerFactory(
    () => GratitudeCubit(
      getNotes: sl(),
      addNote: sl(),
      deleteNote: sl(),
      emptyJar: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetNotes(sl()));
  sl.registerLazySingleton(() => AddNote(sl()));
  sl.registerLazySingleton(() => DeleteNote(sl()));
  sl.registerLazySingleton(() => EmptyJar(sl()));

  // Repository
  sl.registerLazySingleton<GratitudeRepository>(
    () => GratitudeRepositoryImpl(sl()),
  );

  // Data Source
  sl.registerLazySingleton<GratitudeLocalDataSource>(
    () => GratitudeLocalDataSourceImpl(sl(instanceName: 'gratitudeBox')),
  );

  // ============ WHEEL ============
  
  // Cubit
  sl.registerFactory(
    () => WheelCubit(
      getOptions: sl(),
      addOption: sl(),
      clearOptions: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetOptions(sl()));
  sl.registerLazySingleton(() => AddOption(sl()));
  sl.registerLazySingleton(() => ClearOptions(sl()));

  // Repository
  sl.registerLazySingleton<WheelRepository>(
    () => WheelRepositoryImpl(sl()),
  );

  // Data Source
  sl.registerLazySingleton<WheelLocalDataSource>(
    () => WheelLocalDataSourceImpl(sl(instanceName: 'wheelBox')),
  );
}