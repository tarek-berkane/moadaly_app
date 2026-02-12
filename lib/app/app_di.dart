import 'package:get_it/get_it.dart';
import 'package:moadaly/data/data_source/local_api.dart';

final sl = AppDi.instance;

class AppDi {
  static final instance = GetIt.instance;

  static Future<void> register() async {
    instance.registerSingleton(LocalApi());
  }
}
