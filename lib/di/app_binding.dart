import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import '../features/posts/data/datasources/post_remote_data_source.dart';
import '../features/posts/data/repositories/post_repository_impl.dart';
import '../features/posts/domain/repositories/post_repository.dart';
import '../features/posts/presentation/bloc/post_bloc.dart';

final sl = GetIt.instance;

class AppBindings {
  static void dependencies() {
    // 1. External
    sl.registerLazySingleton(() => http.Client());

    // 2. Data Sources
    sl.registerLazySingleton(() => PostRemoteDataSource(sl()));

    // 3. Repositories
    sl.registerLazySingleton<PostRepository>(() => PostRepositoryImpl(sl()));

    // 4. Blocs
    sl.registerFactory(() => PostBloc(sl()));
  }
}