import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import '../constants/app_constants.dart';
import '../network/dio_client.dart';
import '../storage/secure_storage_helper.dart';
import '../utils/logger.dart';
import 'injection_container.config.dart';

final getIt = GetIt.instance;

// 定义环境常量
class Environment {
  static const String prod = 'prod';
  static const String dev = 'dev';
}

@injectableInit
Future<void> configureDependencies({String environment = Environment.prod}) async {
  // 注册常量依赖
  getIt.registerSingleton<String>(
    AppConstants.baseUrlLocal,
    instanceName: 'baseUrl',
  );

  // 初始时注册空字符串作为 token
  getIt.registerSingleton<String>(
    '',
    instanceName: 'authToken',
  );

  // 初始化所有依赖，包括 SecureStorageHelper
  getIt.init(environment: environment);

  // DI 初始化完成后，从 SecureStorageHelper 读取已保存的 token
  try {
    final secureStorage = getIt<SecureStorageHelper>();
    final savedToken = await secureStorage.getToken() ?? '';
    if (savedToken.isNotEmpty) {
      // 更新注册的 token
      getIt.unregister<String>(instanceName: 'authToken');
      getIt.registerSingleton<String>(
        savedToken,
        instanceName: 'authToken',
      );
      // 更新 DioClient 的 token
      final dioClient = getIt<DioClient>();
      dioClient.updateAuthToken(savedToken);
      AppLogger.info('已从存储读取到已保存的 token');
    }
  } catch (e) {
    AppLogger.error('读取保存的 token 失败', error: e);
  }
}
