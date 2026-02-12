import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:moadaly/data/repositories/bookmark_repo.dart';
import 'package:moadaly/presentation/bloc/bookmark_cubit.dart';

class BlockWrapper extends StatelessWidget {
  const BlockWrapper({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<BookmarkCubit>(
          create: (context) => BookmarkCubit(bookmarkRepo: context.read<BookmarkRepo>()),
        ),
      ],
      child: child,
    );
  }
}
