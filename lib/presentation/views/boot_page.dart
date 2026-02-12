import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:moadaly/data/repositories/boot_repo.dart';
import 'package:moadaly/presentation/bloc/bookmark_cubit.dart';
import 'package:moadaly/presentation/bloc/boot_cubit.dart';
import 'package:moadaly/presentation/views/home_page.dart';
import 'package:moadaly/presentation/widgets/loading_widget.dart';
import 'package:moadaly/utils/navigation.dart';

class BootPage extends StatefulWidget {
  const BootPage({super.key});

  @override
  State<BootPage> createState() => _BootPageState();
}

class _BootPageState extends State<BootPage> {
  late BootCubit _bootCubit;

  @override
  void initState() {
    super.initState();
    _bootCubit = BootCubit(
      bootRepo: context.read<BootRepo>(),
      bookmarkCubit: context.read<BookmarkCubit>(),
    );
  }

  @override
  void dispose() {
    _bootCubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<BootCubit, BootState>(
        bloc: _bootCubit,
        listener: (context, state) {
          if (state is BootDoneState) {
            _navigateToNextPage(context);
          }
        },
        builder: (context, state) {
          if (state is BootInitState) {
            runWhenReady(() => _bootCubit.boot());
          }
          return Center(child: LOADING_MD_WIDGET);
        },
      ),
    );
  }

  void _navigateToNextPage(BuildContext context) async {
    var navigator = Navigator.of(context);

    navigator.pushReplacement(MaterialPageRoute(builder: (_) => HomePage()));
  }
}
