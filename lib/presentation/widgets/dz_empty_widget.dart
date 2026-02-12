// Core
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
//
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:moadaly/utils/extensions.dart';
// File

class DzEmptyWidget extends StatelessWidget {
  /// Displays an empty state with an icon, message, and optional action button.
  /// Used when no data is available or a list is empty.
  /// Supports a custom message and retry/action callback.
  const DzEmptyWidget({this.message, this.actionName, this.onAction, super.key});

  final String? message;
  final String? actionName;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(
          child: Icon(
            CupertinoIcons.bookmark,
            size: 80,
            fontWeight: .w100,
          ),
        ),
        Text(
          textAlign: TextAlign.center,
          message ?? "Aucune donnée trouvée.",
          style: context.tt.bodyLarge!.copyWith(fontWeight: .w500),
        ),
        SizedBox(height: 5),
        if (onAction != null)
          Center(
            child: TextButton(
              onPressed: onAction,
              child: Text(actionName ?? "Actualiser"),
            ),
          ),
      ],
    );
  }
}
