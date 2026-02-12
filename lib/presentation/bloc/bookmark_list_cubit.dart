import 'package:moadaly/utils/bloc.dart';
import 'package:moadaly/data/repositories/bookmark_repo.dart';
import 'package:moadaly/data/repositories/program_repo.dart';
import 'package:moadaly/models/academic_program_model.dart';

class BookmarkListCubit extends AbstractDetailCubit<List<AcademicProgramModel>> {
  BookmarkListCubit({required this.bookmarkRepo, required this.dataRepo});

  final ProgramRepo dataRepo;
  final BookmarkRepo bookmarkRepo;

  @override
  Future<List<AcademicProgramModel>> getObject() async {
    var items = await bookmarkRepo.getBookmarkItems();
    var programs = await dataRepo.getAcademicMetadataList();

    return programs.where((p) => items.contains(p.abbreviation)).toList();
  }
}
