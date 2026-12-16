import 'package:flutter/material.dart';

void showSnackBar(BuildContext context, String message, {bool isError = false}) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message),
      backgroundColor: isError
          ? Theme.of(context).colorScheme.error
          : Theme.of(context).colorScheme.primary,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),
  );
}

void showErrorSnackBar(BuildContext context, String message) {
  showSnackBar(context, message, isError: true);
}

void showSuccessSnackBar(BuildContext context, String message) {
  showSnackBar(context, message, isError: false);
}

String mapDatabaseError(dynamic error) {
  final msg = error.toString().toLowerCase();
  
  if (msg.contains('duplicate key') || msg.contains('unique constraint')) {
    return 'This record already exists.';
  }
  if (msg.contains('foreign key') || msg.contains('violates foreign key')) {
    return 'Referenced record does not exist.';
  }
  if (msg.contains('not null') || msg.contains('null value')) {
    return 'Required field is missing.';
  }
  if (msg.contains('permission denied') || msg.contains('row-level security')) {
    return 'You do not have permission to perform this action.';
  }
  if (msg.contains('connection') || msg.contains('network') || msg.contains('timeout')) {
    return 'Network error. Please check your connection and try again.';
  }
  if (msg.contains('jwt') || msg.contains('token') || msg.contains('unauthorized')) {
    return 'Session expired. Please sign in again.';
  }
  
  return 'An unexpected error occurred. Please try again.';
}