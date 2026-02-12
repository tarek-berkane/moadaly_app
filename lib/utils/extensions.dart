import 'package:flutter/material.dart';

// Text theme context
/// use it with context [context.tt.] instead of
/// using [TextTheme.of(context).]
extension TextThemeContext on BuildContext {
  TextTheme get tt => Theme.of(this).textTheme;
}

// Color theme context
/// use it with context [context.cs.] instead of
/// using [ColorScheme.of(context).]
extension ColorSchemeContext on BuildContext {
  ColorScheme get cs => Theme.of(this).colorScheme;
}

// MediaQuery context
/// use it with context [context.mq.] instead of
/// using [MediaQuery.of(context).]
extension MediaQueryContext on BuildContext {
  MediaQueryData get mq => MediaQuery.of(this);
}

extension MediaQuerySizeContext on BuildContext {
  Size get screenSize => MediaQuery.of(this).size;
}

/// Add Feature for [List] to compare type of class with others
/// eg: [int, str, double].containsType(3)
/// this will help us to compare **Bloc** state in view
/// eg: [InitialState, LoadingState].containsType(blocState)
extension ListContainsExtension<T> on List<T> {
  bool _isOneOfType(dynamic variable, List<T> types) {
    return types.any((type) {
      return variable.runtimeType == type;
    });
  }

  bool containsType(dynamic element) {
    return _isOneOfType(element, this);
  }
}

extension ListUtils<T> on List<T> {
  /// Returns the numerical value of the final index.
  /// Returns -1 if the list is empty.
  int get lastIndex => isNotEmpty ? length - 1 : -1;

  /// Safely returns the last element, or null if the list is empty.
  T? get lastOrNull => isNotEmpty ? last : null;
}

extension SetToggleItem<T> on Set<T> {
  void toggle(T item) {
    if (contains(item)) {
      remove(item);
    } else {
      add(item);
    }
  }
}

extension StringEmptyNull on String {
  String? get nullIfEmpty => isEmpty ? null : this;
}

extension StringContainsAny on String {
  bool containsAny(Iterable<String> options) => options.any((txt) => contains(txt));
}
