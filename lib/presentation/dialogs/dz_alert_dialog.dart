import 'package:flutter/material.dart';
import 'package:moadaly/utils/navigation.dart';

class DzAlertDialog extends StatelessWidget {
  const DzAlertDialog({
    required this.title,
    required this.content,
    this.cancelActionText,
    this.confirmActionText,
    this.onCancel,
    this.onConfirm,
    this.shape,
    super.key,
  });

  final String title;
  final String content;

  final ShapeBorder? shape;
  final String? confirmActionText;
  final String? cancelActionText;

  final Function(BuildContext context)? onConfirm;
  final Function(BuildContext context)? onCancel;

  static Future<bool?> show({
    required BuildContext context,
    required String title,
    required String content,
    String? confirmActionText,
    String? cancelActionText,
    ShapeBorder? shape,
    Function(BuildContext context)? onConfirm,
    Function(BuildContext context)? onCancel,
  }) async {
    return await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => DzAlertDialog(
        title: title,
        content: content,
        cancelActionText: cancelActionText,
        confirmActionText: confirmActionText,
        onCancel: onCancel,
        onConfirm: onConfirm,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        // textTheme: Theme.of(context).textTheme.apply(
        //   bodyColor: DEFAULT_COLOR,
        //   displayColor: DEFAULT_COLOR,
        // ),
      ),
      child: AlertDialog(
        title: Text(title),
        content: Text(content),
        actionsPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
        shape: shape,
        actions: [
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.grey[800]),
            onPressed: () => _cancel(context),
            child: Text(cancelActionText ?? "Annuler"),
          ),
          FilledButton(
            onPressed: () => _onConfirm(context),
            child: Text(confirmActionText ?? "Confirmer"),
          ),
        ],
      ),
    );
  }

  void _cancel(BuildContext context) {
    if (onCancel != null) {
      onCancel!(context);
    } else {
      popPage(context);
    }
  }

  void _onConfirm(BuildContext context) {
    if (onConfirm != null) {
      onConfirm!(context);
    } else {
      popPage(context, value: true);
    }
  }
}
