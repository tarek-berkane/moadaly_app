import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:moadaly/data/repositories/bookmark_repo.dart';
import 'package:moadaly/data/repositories/program_repo.dart';
import 'package:moadaly/presentation/views/home_page.dart';
import 'package:moadaly/presentation/views/navigation_layout.dart';
import 'package:moadaly/presentation/widgets/dz_empty_widget.dart';
import 'package:moadaly/presentation/widgets/on_pop_redirect_widget.dart';
import 'package:moadaly/presentation/widgets/program_list_area.dart';
import 'package:moadaly/utils/bloc.dart';
import 'package:moadaly/models/academic_program_model.dart';
import 'package:moadaly/presentation/bloc/bookmark_list_cubit.dart';
import 'package:moadaly/presentation/widgets/loading_widget.dart';
import 'package:moadaly/utils/group.dart';
import 'package:moadaly/utils/navigation.dart';

class BookmarkListPage extends StatelessWidget {
  const BookmarkListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return OnPopRedirectWidget(
      nextPage: (context) => HomePage(),
      child: BlocProvider(
        create: (context) => BookmarkListCubit(
          dataRepo: context.read<ProgramRepo>(),
          bookmarkRepo: context.read<BookmarkRepo>(),
        ),
        child: Builder(
          builder: (context) {
            return NavigationLayout(
              selectedIndex: NavigationLayout.BOOKMARK_PAGE_INDEX,
              child: Scaffold(
                appBar: AppBar(
                  title: Text("Mes Favoris"),
                  elevation: 0.5,
                  shadowColor: Colors.grey,
                ),
                body: Padding(
                  padding: const .only(right: 10, left: 10, top: 10),
                  child: BlocBuilder<BookmarkListCubit, BlocReadState>(
                    builder: (context, state) {
                      var bookmarkList = context.read<BookmarkListCubit>();
                      if (state is BlocReadInitState) {
                        runWhenReady(() async => bookmarkList.load());
                        return Center(child: LOADING_MD_WIDGET);
                      }

                      if (state is BlocReadLoadingState) {
                        return Center(child: LOADING_MD_WIDGET);
                      }

                      if (state is BlocReadDoneState<List<AcademicProgramModel>>) {
                        var branches = groupAcademicByBranch(state.object);

                        if (branches.isEmpty) {
                          return Center(child: DzEmptyWidget());
                        }

                        return ProgramListArea(branches: branches);
                      }

                      return SizedBox.shrink();
                    },
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
