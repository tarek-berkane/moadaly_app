import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:moadaly/app/app_di.dart';
import 'package:moadaly/data/data_source/local_api.dart';
import 'package:moadaly/data/repositories/bookmark_repo.dart';
import 'package:moadaly/data/repositories/boot_repo.dart';
import 'package:moadaly/data/repositories/program_repo.dart';

class RepositoryWrapper extends StatelessWidget {
  const RepositoryWrapper({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(
          create: (_) => BootRepo(localApi: sl.get<LocalApi>()),
        ),
        RepositoryProvider(
          create: (_) => BookmarkRepo(localApi: sl.get<LocalApi>()),
        ),
        RepositoryProvider(
          create: (_) => ProgramRepo(localApi: sl.get<LocalApi>()),
        ),
      ],
      child: child,
    );
  }
}
