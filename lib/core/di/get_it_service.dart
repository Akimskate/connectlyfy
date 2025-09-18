import 'package:get_it/get_it.dart';
import 'package:logger/logger.dart';

final getIt = GetIt.instance;

Future<void> setupDependencies() async {

  // Use this logger like this: final logger = getIt<Logger>();
  getIt.registerLazySingleton<Logger>(() => Logger());
}
