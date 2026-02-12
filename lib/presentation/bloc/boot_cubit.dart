import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:moadaly/data/repositories/boot_repo.dart';
import 'package:moadaly/presentation/bloc/bookmark_cubit.dart';

sealed class BootState {}

class BootInitState extends BootState {}

class BootLoadingState extends BootState {}

class BootDoneState extends BootState {}

class BootErrorState extends BootState {
  final Object? error;
  BootErrorState({this.error});
}

class BootCubit extends Cubit<BootState> {
  BootCubit({
    required this.bootRepo,
    required this.bookmarkCubit,
  }) : super(BootInitState());

  final BootRepo bootRepo;
  //
  final BookmarkCubit bookmarkCubit;

  Future<void> boot() async {
    try {
      emit(BootLoadingState());
      await bootRepo.init();
      await bookmarkCubit.loadItems();
      emit(BootDoneState());
    } catch (error, stackTrace) {
      addError(error, stackTrace);
      emit(BootErrorState(error: error));
    }
  }
}
