import 'package:dio/dio.dart';
import 'package:task_app/data/datasources/remote_data_source.dart';
import 'package:task_app/data/repositories/repositry_impl.dart';

import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:task_app/presentation/cubit/home/home_screen_cubit.dart';

import 'core/api/app_interceptors.dart';
import 'core/api/dio_consumer.dart';

var sl = GetIt.instance;

Future<void> init() async {
  //*Bloc

  sl.registerLazySingleton(() => HomeScreenCubit());

  //!Authenticate
  //usercase

  //Repo
  sl.registerLazySingleton(
    () => RepositryImpl(
      // loaclDataSource: sl<UserLoaclDataSource>(),
      remoteDataSource: sl<RemoteDataSource>(),
    ),
  );

  //Datasource
  // sl.registerLazySingleton<UserLoaclDataSource>(() =>
  //   UserLoaclDataSourceImpl(sharedPreferences: sl<SharedPreferences>()));

  //!Core
  //*Api
  //Consumer
  //sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl());
  sl.registerLazySingleton(() => DioConsumer(client: sl()));

  //! External
  // Local
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
  //Network
  //sl.registerLazySingleton(() => NetworkInfoImpl());
  // Online
  sl.registerLazySingleton(() => AppIntercepters());
  sl.registerLazySingleton(
    () => LogInterceptor(
      request: true,
      requestBody: true,
      requestHeader: true,
      responseBody: true,
      responseHeader: true,
      error: true,
    ),
  );
  sl.registerLazySingleton(() => Dio());
}
