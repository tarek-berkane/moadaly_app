import 'package:moadaly/data/data_source/local_api.dart';

class BookmarkRepo {
  BookmarkRepo({required this.localApi});

  final LocalApi localApi;

  Future<void> addToBookmark(String programKey) async {
    await localApi.addToBookmark(programKey);
  }

  Future<void> removeFromBookmark(String programKey) async {
    await localApi.removeFromBookmark(programKey);
    //
  }

  Future<void> removeAllBookmarkItems() async {
    await localApi.removeAllBookmarkItems();
  }

  Future<List<String>> getBookmarkItems() async {
    return await localApi.getBookmarkItems();
  }
}
