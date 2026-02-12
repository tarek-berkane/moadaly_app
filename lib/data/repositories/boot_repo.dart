import 'package:moadaly/data/data_source/local_api.dart';

class BootRepo {
  BootRepo({required this.localApi});

  final LocalApi localApi;

  Future<void> init() async {
    await localApi.init();
  }

  Future<void> close() async {
    await localApi.close();
  }
}
