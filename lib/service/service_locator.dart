import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:test_project/features/chat/chat_viewmodel.dart';
import 'package:test_project/features/home/home_viewmodel.dart';
import 'package:test_project/features/login/login_viewmodel.dart';
import 'package:test_project/repository/auth_repo.dart';
import 'package:test_project/repository/chat_repo.dart';
import 'package:test_project/repository/home_chat_repo.dart';
import 'package:test_project/service/api_service.dart';
import 'package:test_project/service/secure_storage_service.dart';

final GetIt getIt = GetIt.instance;
const String baseUrl = 'http://45.129.87.38:6065/';

void setupLocator() {
  getIt.registerLazySingleton(() => ApiService(dio: Dio(), baseUrl: baseUrl));
  getIt.registerLazySingleton(() => SecureStorageService());
  //login
  getIt.registerFactory(
    () =>
        LoginViewModel(getIt<AuthRepository>(), getIt<SecureStorageService>()),
  );
  getIt.registerLazySingleton(() => AuthRepository(getIt<ApiService>()));
  getIt.registerLazySingleton(() => HomeChatRepo(getIt<ApiService>()));
  getIt.registerFactory(
    () =>
        ChatListViewModel(getIt<HomeChatRepo>(), getIt<SecureStorageService>()),
  );
  getIt.registerLazySingleton(() => ChatRepository(getIt<ApiService>()));
  getIt.registerFactoryParam<ChatDetailViewModel, String, void>(
    (chatId, _) => ChatDetailViewModel(getIt<ChatRepository>(), chatId),
  );
}
