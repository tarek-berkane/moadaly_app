import 'package:moadaly/models/academic_program_model.dart';

typedef GroupedProgram = ({String name, bool expired, List<AcademicProgramModel> programs});

Map<String, GroupedProgram> groupAcademicByBranch(List<AcademicProgramModel> programList) {
  Map<String, GroupedProgram> branch = {};
  for (var program in programList) {
    var branchName = program.specializationBranch;
    bool isExpired = program.isExpired();
    var key = "$branchName-${isExpired.toString()}";

    if (branch.containsKey(key) == false) {
      branch[key] = (name: branchName, expired: isExpired, programs: <AcademicProgramModel>[]);
    }

    branch[key]!.programs.add(program);
  }

  return branch;
}
