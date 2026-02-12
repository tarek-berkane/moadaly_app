import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:moadaly/models/academic_program_model.dart';
import 'package:moadaly/presentation/bloc/bookmark_cubit.dart';
import 'package:moadaly/utils/extensions.dart';

class BookmarkButton extends StatelessWidget {
  const BookmarkButton({required this.programModel, super.key});

  final AcademicProgramModel programModel;

  @override
  Widget build(BuildContext context) {
    var bookmarkCubit = context.read<BookmarkCubit>();
    return BlocBuilder<BookmarkCubit, BookmarkState>(
      builder: (context, state) {
        bool bookmarked = bookmarkCubit.isItemBookmarked(programModel.abbreviation);

        return IconButton(
          onPressed: () {
            if (bookmarked) {
              bookmarkCubit.removeItem(programModel.abbreviation);
            } else {
              bookmarkCubit.addItem(programModel.abbreviation);
            }
          },
          icon: _getBookmarkIcon(context, bookmarked),
        );
      },
    );
  }

  Widget _getBookmarkIcon(BuildContext context, bool bookmarked) {
    var cs = context.cs;
    return Icon(
      bookmarked ? Icons.bookmark : Icons.bookmark_outline,
      color: bookmarked ? cs.primary : cs.secondary,
    );
  }
}
