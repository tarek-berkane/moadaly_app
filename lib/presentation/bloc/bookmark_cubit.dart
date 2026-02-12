import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:moadaly/data/repositories/bookmark_repo.dart';

class BookmarkState {
  final List<String> items;
  BookmarkState({required this.items});
}

class BookmarkCubit extends Cubit<BookmarkState> {
  BookmarkCubit({required this.bookmarkRepo}) : super(BookmarkState(items: []));

  final BookmarkRepo bookmarkRepo;

  Future<void> loadItems() async {
    try {
      var items = await bookmarkRepo.getBookmarkItems();
      emit(BookmarkState(items: items));
    } catch (error, stackTrace) {
      addError(error, stackTrace);
    }
  }

  bool isItemBookmarked(String programKey) {
    return state.items.contains(programKey);
  }

  Future<void> addItem(String programKey) async {
    try {
      await bookmarkRepo.addToBookmark(programKey);
      loadItems();
    } catch (error, stackTrace) {
      addError(error, stackTrace);
    }
  }

  Future<void> removeItem(String programKey) async {
    try {
      await bookmarkRepo.removeFromBookmark(programKey);
      loadItems();
    } catch (error, stackTrace) {
      addError(error, stackTrace);
    }
  }

  Future<void> removeAll() async {
    try {
      await bookmarkRepo.removeAllBookmarkItems();
      loadItems();
    } catch (error, stackTrace) {
      addError(error, stackTrace);
    }
  }
}
