import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:moadaly/utils/bloc.dart';
import 'package:moadaly/utils/group.dart';
import 'package:moadaly/utils/extensions.dart';
import 'package:moadaly/utils/navigation.dart';
import 'package:moadaly/models/academic_program_model.dart';
import 'package:moadaly/presentation/views/navigation_layout.dart';
import 'package:moadaly/presentation/widgets/loading_widget.dart';
import 'package:moadaly/presentation/widgets/program_list_area.dart';
import 'package:moadaly/data/repositories/program_repo.dart';
import 'package:moadaly/presentation/bloc/list_academic_program_cubit.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late LoadAcademicProgramsCubit _loadAcademicProgramsCubit;

  @override
  void initState() {
    super.initState();
    _loadAcademicProgramsCubit = LoadAcademicProgramsCubit(
      programRepo: context.read<ProgramRepo>(),
    );
  }

  @override
  void dispose() {
    _loadAcademicProgramsCubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return NavigationLayout(
      selectedIndex: NavigationLayout.HOME_PAGE_INDEX,
      child: Scaffold(
        appBar: AppBar(
          title: Text("Moadaly"),
          elevation: 0.5,
          shadowColor: Colors.grey,
        ),
        body: BlocBuilder<LoadAcademicProgramsCubit, BlocReadState>(
          bloc: _loadAcademicProgramsCubit,
          builder: (context, state) {
            if (state is BlocReadInitState) {
              runWhenReady(() async => _loadAcademicProgramsCubit.load());
              return Center(child: LOADING_MD_WIDGET);
            }

            if (state is BlocReadLoadingState) {
              return Center(child: LOADING_MD_WIDGET);
            }

            if (state is BlocReadDoneState<AcademicProgramsData>) {
              return AcademicProgramsArea(academicProgramsData: state.object);
            }

            return Container();
          },
        ),
      ),
    );
  }
}

class AcademicProgramsArea extends StatefulWidget {
  const AcademicProgramsArea({required this.academicProgramsData, super.key});

  final AcademicProgramsData academicProgramsData;

  @override
  State<AcademicProgramsArea> createState() => _AcademicProgramsAreaState();
}

class _AcademicProgramsAreaState extends State<AcademicProgramsArea> {
  String query = "";
  late TextEditingController _textController;

  @override
  void initState() {
    super.initState();
    _textController = TextEditingController();
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var programs = getPrograms();
    var branches = groupAcademicByBranch(programs);

    return Padding(
      padding: const .only(right: 10, left: 10, top: 10),
      child: Column(
        spacing: 10,
        children: [
          SearchBar(
            controller: _textController,
            hintText: "Recherche par spécialités",
            elevation: WidgetStatePropertyAll(0.8),
            backgroundColor: WidgetStatePropertyAll(context.cs.surfaceContainerHigh),
            shape: WidgetStatePropertyAll(
              RoundedRectangleBorder(borderRadius: .circular(8)),
            ),
            onChanged: _onSearchChange,
            trailing: [
              IconButton(
                onPressed: _clearSearch,
                icon: Icon(Icons.close),
              ),
            ],
          ),

          Expanded(
            child: ProgramListArea(branches: branches),
          ),
        ],
      ),
    );
  }

  void _onSearchChange(String text) {
    setState(() {
      query = text;
    });
  }

  void _clearSearch() {
    setState(() {
      _textController.clear();
      query = "";
    });
  }

  List<AcademicProgramModel> getPrograms() {
    var programs = widget.academicProgramsData.data;
    if (query.nullIfEmpty != null) {
      programs = widget.academicProgramsData.searchEngine.search(query);
    }
    return programs;
  }
}
