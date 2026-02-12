import 'package:flutter/material.dart';
import 'package:moadaly/models/academic_program_data_model.dart';
import 'package:moadaly/models/academic_program_model.dart';
import 'package:moadaly/presentation/views/program_page.dart';
import 'package:moadaly/utils/group.dart';
import 'package:moadaly/utils/extensions.dart';
import 'package:moadaly/presentation/widgets/bookmark_button.dart';
import 'package:moadaly/utils/other.dart';

class ProgramListArea extends StatelessWidget {
  const ProgramListArea({required this.branches, super.key});

  final Map<String, GroupedProgram> branches;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: .zero,
      children: [
        for (var branch in branches.values)
          Column(
            spacing: 5,
            crossAxisAlignment: .stretch,
            children: [
              Row(
                spacing: 5,
                children: [
                  Expanded(
                    child: Text(
                      branch.name,
                      style: context.tt.labelMedium?.copyWith(
                        color: context.cs.secondary,
                      ),
                    ),
                  ),
                  if (branch.expired)
                    Text(
                      "Ancienne méthode",
                      style: context.tt.labelMedium?.copyWith(
                        color: context.cs.secondary,
                      ),
                    ),
                ],
              ),
              Card(
                margin: .zero,
                shape: RoundedRectangleBorder(borderRadius: .circular(8)),
                color: context.cs.surfaceContainerHigh,
                child: SizedBox(
                  child: Column(
                    children: [
                      for (var program in branch.programs)
                        ListTile(
                          minTileHeight: 50,
                          contentPadding: .only(left: 10),
                          title: Text(
                            program.fullName,
                            style: context.tt.labelLarge,
                          ),
                          subtitle: Text(
                            program.getDisplayCycleLevel(),
                            style: context.tt.labelMedium,
                          ),
                          trailing: BookmarkButton(programModel: program),
                          onTap: () => navigateToProgram(context, program),
                        ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 10),
            ],
          ),
      ],
    );
  }

  void navigateToProgram(BuildContext context, AcademicProgramModel program) {
    removeFocus(context);
    var navigator = Navigator.of(context);
    navigator.push(MaterialPageRoute(builder: (_) => ProgramPage(academicProgramModel: program)));
  }
}
