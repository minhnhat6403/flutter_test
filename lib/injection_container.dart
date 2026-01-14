import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:my_flutter_app/features/sounds/data/datasources/sound_remote_data_sources.dart';
import 'package:my_flutter_app/features/sounds/data/repositories/sound_repository_impl.dart';
import 'package:my_flutter_app/features/sounds/domain/repositories/sound_repository.dart';
import 'package:my_flutter_app/features/sounds/domain/usecases/sound_usecase.dart';
import 'package:my_flutter_app/features/sounds/presentation/bloc/sound_bloc.dart';
import 'package:my_flutter_app/features/sounds/presentation/bloc/sound_event.dart';
import 'package:my_flutter_app/features/kiara/presentation/bloc/kiara_bloc.dart';
import 'package:my_flutter_app/features/kiara/presentation/bloc/kiara_event.dart';
import 'package:my_flutter_app/features/kiara/domain/usecases/get_messages_usecase.dart';
import 'package:my_flutter_app/features/kiara/domain/usecases/send_message_usecase.dart';
import 'package:my_flutter_app/features/kiara/domain/usecases/reset_chat_usecase.dart';
import 'package:my_flutter_app/features/kiara/domain/usecases/get_typing_status_usecase.dart';
import 'package:my_flutter_app/features/kiara/domain/usecases/get_sounds_recommendations_usecase.dart';
import 'package:my_flutter_app/features/kiara/domain/repositories/kiara_repository.dart';
import 'package:my_flutter_app/features/kiara/data/repositories/kiara_repository_impl.dart';
import 'package:my_flutter_app/features/kiara/data/datasources/kiara_remote_data_source.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Bloc
  sl.registerFactory(() => SoundBloc(sl())..add(const LoadAllDataEvent()));
  sl.registerFactory(
    () => KiaraBloc(
      getMessagesUsecase: sl(),
      sendMessageUsecase: sl(),
      resetChatUsecase: sl(),
      getTypingStatusUsecase: sl(),
      getSoundsRecommendationsUsecase: sl(),
    )..add(LoadMessagesEvent()),
  );

  // Use cases
  sl.registerLazySingleton(() => GetSoundUsecase(sl()));
  sl.registerLazySingleton(() => GetMessagesUsecase(sl()));
  sl.registerLazySingleton(() => SendMessageUsecase(sl()));
  sl.registerLazySingleton(() => ResetChatUsecase(sl()));
  sl.registerLazySingleton(() => GetTypingStatusUsecase(sl()));
  sl.registerLazySingleton(() => GetSoundsRecommendationsUsecase(sl()));

  // Repository
  sl.registerLazySingleton<SoundsRepository>(
    () => SoundRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton<KiaraRepository>(
    () => KiaraRepositoryImpl(remoteDataSource: sl()),
  );

  // Data sources
  sl.registerLazySingleton<SoundRemoteDataSources>(
    () => SoundRemoteDataSourcesImpl(),
  );
  sl.registerLazySingleton<KiaraRemoteDataSource>(
    () => KiaraRemoteDataSourceImpl(),
  );

  //! External

  //! External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
  sl.registerLazySingleton(() => http.Client());
}
