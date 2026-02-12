import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:moadaly/data/repositories/program_repo.dart';
import 'package:moadaly/models/academic_program_model.dart';
import 'package:moadaly/presentation/bloc/load_program_data_cubit.dart';
import 'package:moadaly/presentation/dialogs/dz_alert_dialog.dart';
import 'package:moadaly/presentation/widgets/loading_widget.dart';
import 'package:moadaly/presentation/widgets/program_table_builder.dart';
import 'package:moadaly/utils/bloc.dart';
import 'package:moadaly/utils/extensions.dart';
import 'package:moadaly/utils/logger.dart';
import 'package:moadaly/utils/navigation.dart';
import 'package:moadaly/utils/other.dart';

class ProgramPage extends StatelessWidget {
  const ProgramPage({required this.academicProgramModel, super.key});

  final AcademicProgramModel academicProgramModel;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoadProgramDataCubit(
        dataRepo: context.read<ProgramRepo>(),
        academicProgramModel: academicProgramModel,
      ),
      child: Builder(
        builder: (context) {
          var loadProgramDataCubit = context.read<LoadProgramDataCubit>();
          return Scaffold(
            appBar: AppBar(
              leadingWidth: 50,
              titleSpacing: 0,
              titleTextStyle: context.tt.titleSmall,
              title: Column(
                crossAxisAlignment: .stretch,
                children: [
                  Text(academicProgramModel.fullName),
                  Text(academicProgramModel.getDisplayCycleLevel()),
                ],
              ),
              elevation: 0.5,
              shadowColor: Colors.grey,
              actions: [
                IconButton(
                  onPressed: () => removeGrade(context),
                  icon: Icon(CupertinoIcons.delete),
                ),
              ],
            ),
            body: SafeArea(
              child: BlocBuilder<LoadProgramDataCubit, BlocReadState>(
                builder: (context, state) {
                  if (state is BlocReadInitState) {
                    runWhenReady(() async => loadProgramDataCubit.load());
                    return Center(child: LOADING_MD_WIDGET);
                  }

                  if (state is BlocReadLoadingState) {
                    return Center(child: LOADING_MD_WIDGET);
                  }

                  if (state is BlocReadDoneState<ProgramData>) {
                    return ProgramTableBuilder(
                      programCode: academicProgramModel.abbreviation,
                      programData: state.object.programData,
                    );
                  }

                  return Container();
                },
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> removeGrade(BuildContext context) async {
    removeFocus(context);
    final loadProgramDataCubit = context.read<LoadProgramDataCubit>();

    final confirm = await DzAlertDialog.show(
      context: context,
      title: "Effacer tout",
      content: "Voulez-vous vraiment effacer toutes les notes ?",
    );

    if (confirm == true) {
      loadProgramDataCubit.clearGrade();
    }
  }
}
