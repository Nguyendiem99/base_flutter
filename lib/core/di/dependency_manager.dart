import '../../config.dart';
import 'injector.dart';

class DependencyManager {
  static Future<void> inject(BaseConfig config) async {
    locator.registerLazySingleton<BaseConfig>(() => config);

    await configureDependencies();
  }
}
