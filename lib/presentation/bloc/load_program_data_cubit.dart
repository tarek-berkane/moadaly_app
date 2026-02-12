import 'package:moadaly/models/academic_program_model.dart';
import 'package:moadaly/utils/bloc.dart';
import 'package:moadaly/data/repositories/program_repo.dart';
import 'package:moadaly/models/academic_program_data_model.dart';

class ProgramData {
  final AcademicProgramDataModel programData;

  ProgramData({required this.programData});
}

class LoadProgramDataCubit extends AbstractDetailCubit<ProgramData> {
  LoadProgramDataCubit({
    required this.academicProgramModel,
    required this.dataRepo,
  });

  final ProgramRepo dataRepo;
  final AcademicProgramModel academicProgramModel;

  @override
  Future<ProgramData> getObject() async {
    var programData = await dataRepo.getAcademicProgramData(academicProgramModel.assetPath);
    return ProgramData(programData: programData);
  }

  Future<void> clearGrade() async {
    emit(BlocReadLoadingState());
    await Future.delayed(Duration(milliseconds: 200)); // delay to let state update
    await dataRepo.clearGrade(academicProgramModel.abbreviation);
    load();
  }
}
