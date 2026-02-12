// import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:moadaly/utils/logger.dart';

class CustomBlocObserver extends BlocObserver {
  @override
  void onError(BlocBase bloc, Object error, StackTrace stackTrace) {
    logger.e(error, stackTrace: stackTrace);
    super.onError(bloc, error, stackTrace);
  }
}
