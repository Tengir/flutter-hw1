import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../models/app_error.dart';

Future<void> showAppErrorDialog(
  BuildContext context,
  AppError error, {
  VoidCallback? onRetry,
}) {
  return showDialog<void>(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: const Text('Что-то пошло не так'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(error.message),
            if (kDebugMode && error.debugMessage != null) ...[
              const SizedBox(height: 12),
              Text(
                error.debugMessage!,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: Colors.redAccent),
              ),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Закрыть'),
          ),
          if (onRetry != null)
            FilledButton(
              onPressed: () {
                Navigator.of(context).pop();
                onRetry();
              },
              child: const Text('Повторить'),
            ),
        ],
      );
    },
  );
}
