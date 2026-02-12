import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher_string.dart';

/// Safely removes the top-most route from the navigator stack if the context is still mounted.
/// Verifies [canPop] to prevent black screens caused by popping the last remaining route.
void popPage(BuildContext context, {dynamic value}) {
  if (context.mounted) {
    var navigator = Navigator.of(context);
    if (navigator.canPop()) {
      navigator.pop(value);
    }
  }
}

/// Executes an asynchronous [callback] immediately after the current
/// frame is rendered, ensuring the UI is stable and context-safe.
Future<void> runWhenReady(Future<void> Function() callback) async {
  final binding = WidgetsBinding.instance;

  // Ensure the binding is initialized before attempting to add a callback
  binding.addPostFrameCallback((_) async {
    await callback();
  });
}

void navigatePushTo(BuildContext context, Widget Function(BuildContext context) builder) {
  var navigator = Navigator.of(context);
  navigator.push(MaterialPageRoute(builder: builder));
}

void navigateReplaceTo(BuildContext context, Widget Function(BuildContext context) builder) {
  var navigator = Navigator.of(context);
  navigator.pushReplacement(PageRouteBuilder(pageBuilder: (context, _, _) => builder(context)));
}

void goToWebLink(BuildContext context, String link) {
  launchUrlString(link, mode: .externalApplication);
}
