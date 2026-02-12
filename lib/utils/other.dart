import 'package:flutter/material.dart';
import 'package:moadaly/utils/logger.dart';

/// Unfocus any active text field by requesting focus on a new, empty [FocusNode].
/// Commonly used to dismiss the software keyboard when a user taps outside an input area.
void removeFocus(BuildContext context) {
  try {
    FocusScope.of(context).requestFocus(FocusNode());
  } catch (error, stackTrace) {
    logger.d(error, stackTrace: stackTrace);
  }
}
