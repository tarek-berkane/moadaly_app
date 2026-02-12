import 'package:flutter/material.dart';
import 'package:moadaly/utils/navigation.dart';

class OnPopRedirectWidget extends StatelessWidget {
  const OnPopRedirectWidget({required this.child, required this.nextPage, super.key});

  final Widget child;
  final Widget Function(BuildContext context) nextPage;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop == false) {
          navigateReplaceTo(context, nextPage);
          return;
        }
      },
      child: child,
    );
  }
}
