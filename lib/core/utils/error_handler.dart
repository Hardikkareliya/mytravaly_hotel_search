import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:mytravaly_hotel_search/core/utils/string_ext.dart';

class ErrorHandler {
  static void showError(String error, {Color? color}) {
    error.capitalizeFirst?.showToast(
      contentColor: color ?? Colors.red,
    );
  }

  static void showSuccess(String message) {
    message.capitalizeFirst?.showToast(
      contentColor: Colors.green,
    );
  }

  static String handleFirebaseAuthError(dynamic error) {
    String message = 'Login failed. Please try again.';
    
    if (error is FirebaseAuthException) {
      switch (error.code) {
        case 'user-not-found':
          message = 'No user found for that email.';
          break;
        case 'wrong-password':
          message = 'Incorrect password.';
          break;
        case 'invalid-email':
          message = 'Invalid email address.';
          break;
        case 'email-already-in-use':
          message =
              'An account with this email already exists. Please try logging in instead.';
          break;
        case 'weak-password':
          message =
              'Password is too weak. Please choose a stronger password.';
          break;
        case 'invalid-credential':
          message = 'Incorrect password or email';
          break;
        default:
          message = error.message ?? message;
      }
    } else if (error is String) {
      message = error;
    }
    
    return message;
  }

  static String handleApiError(dynamic error) {
    if (error is Map<String, dynamic> && error.containsKey('error')) {
      return error['error'] as String;
    }
    if (error is String) {
      return error;
    }
    return 'Something went wrong. Please try again.';
  }
}

