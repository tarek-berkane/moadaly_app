import 'package:moadaly/data/repositories/program_repo.dart';
import 'package:moadaly/utils/bloc.dart';
import 'package:moadaly/models/academic_program_model.dart';
import 'package:moadaly/utils/search.dart';

class AcademicProgramsData {
  final List<AcademicProgramModel> data;
  final AcademicSearchEngine searchEngine;

  AcademicProgramsData({required this.data, required this.searchEngine});
}

class LoadAcademicProgramsCubit extends AbstractDetailCubit<AcademicProgramsData> {
  LoadAcademicProgramsCubit({required this.programRepo});

  final ProgramRepo programRepo;

  @override
  Future<AcademicProgramsData> getObject() async {
    var academicPrograms = await programRepo.getAcademicMetadataList();

    var searchEngine = AcademicSearchEngine();
    searchEngine.buildIndex(academicPrograms);

    return AcademicProgramsData(
      data: academicPrograms,
      searchEngine: searchEngine,
    );
  }
}
