import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:dev_essentials/dev_essentials.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:mytravaly_hotel_search/core/utils/error_handler.dart';
import 'package:mytravaly_hotel_search/routes/app_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../auth/repo/auth_repo.dart';
import '../models/ui_stats/auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(const AuthState(authStatus: AuthStatus.UnAuthorized));
  SharedPreferences? prefs;

  void onInit(BuildContext context) async {
    await checkAuthStatus();
  }

  AuthRepo authRepo = AuthRepo();

  Future<void> signUpOrSignInWithEmailAndPassword(
    BuildContext context,
    String email,
    String password,
    bool isSignUp,
  ) async {
    try {
      final UserCredential userCredential = isSignUp
          ? await FirebaseAuth.instance.createUserWithEmailAndPassword(
              email: email,
              password: password,
            )
          : await FirebaseAuth.instance.signInWithEmailAndPassword(
              email: email,
              password: password,
            );

      final user = userCredential.user;

      if (user != null) {
        emit(state.copyWith(firebaseUser: user));
        if (isSignUp) {
          ErrorHandler.showSuccess('Registered successfully');
        }
        await registerDevice(firebaseUser: user, context: context);
      }
    } catch (e) {
      final String message = ErrorHandler.handleFirebaseAuthError(e);
      throw message;
    }
  }

  Future<void> signInWithGoogle() async {
    try {
      final GoogleSignIn googleSignIn = GoogleSignIn();
      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();

      if (googleUser == null) {
        return;
      }
      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      final UserCredential userCredential = await FirebaseAuth.instance
          .signInWithCredential(credential);
      final user = userCredential.user;

      if (user != null) {
        emit(state.copyWith(firebaseUser: user));
        ErrorHandler.showSuccess('Signed in with Google successfully');
        await registerDevice(
          firebaseUser: user,
          context: rootNavigatorKey.currentContext!,
        );
      }
    } catch (e) {
      final String message = ErrorHandler.handleFirebaseAuthError(e);
      throw message;
    }
  }

  Future<void> registerDevice({
    User? firebaseUser,
    required BuildContext context,
  }) async {
    try {
      final deviceDetails = await getDeviceDetails();
      Map<String, dynamic> deviceData = {
        "action": "deviceRegister",
        "deviceRegister": deviceDetails,
      };

      final value = await authRepo.registerDevice(deviceData);

      if (value.statusCode == 200 || value.statusCode == 201) {
        final data = value.data;
        if (data != null && data is Map<String, dynamic>) {
          final visitorToken = data['data']['visitorToken'] as String?;

          if (visitorToken != null) {
            await saveTokens(
              visitorToken: visitorToken,
              firebaseUser: firebaseUser,
            );
            emit(state.copyWith(visitorToken: visitorToken));
            context.go(Routes.home);
          }
        }
      }
    } catch (error) {
      final String errorMessage = ErrorHandler.handleApiError(error);
      ErrorHandler.showError(errorMessage);
    }
  }

  Future<AuthState> checkAuthStatus() async {
    AuthState? updatedAuthState;
    prefs ??= await SharedPreferences.getInstance();
    final String? authStateData = prefs!.getString('authState');

    if (authStateData != null) {
      final decodedAuthState = jsonDecode(authStateData);
      updatedAuthState = AuthState.fromJson(decodedAuthState);
      final String? authToken = updatedAuthState.visitorToken;
      if (authToken != null) {
        updatedAuthState = updatedAuthState.copyWith(
          authStatus: AuthStatus.Authenticated,
          visitorToken: updatedAuthState.visitorToken,
        );
      }
    }
    updatedAuthState ??= state.copyWith(authStatus: AuthStatus.UnAuthorized);
    emit(updatedAuthState);
    await Future.delayed(2.seconds);
    return state;
  }

  Future<AuthState> saveTokens({
    required String visitorToken,
    required User? firebaseUser,
  }) async {
    try {
      prefs ??= await SharedPreferences.getInstance();
      final newState = AuthState(
        authStatus: AuthStatus.Authenticated,
        visitorToken: visitorToken,
        firebaseUser: firebaseUser,
      );
      await prefs!.setString('authState', jsonEncode(newState.toJson()));
      if (!isClosed) {
        emit(newState);
      }
      return newState;
    } catch (e) {
      rethrow;
    }
  }

  Future<Map<String, dynamic>> getDeviceDetails() async {
    final deviceInfoPlugin = DeviceInfoPlugin();

    if (Platform.isAndroid) {
      final info = await deviceInfoPlugin.androidInfo;

      return {
        "deviceModel": info.model,
        "deviceFingerprint": info.fingerprint,
        "deviceBrand": info.brand,
        "deviceId": info.id,
        "deviceName": "${info.device}_${info.display}",
        "deviceManufacturer": info.manufacturer,
        "deviceProduct": info.product,
        "deviceSerialNumber": info.serialNumber,
      };
    } else if (Platform.isIOS) {
      final info = await deviceInfoPlugin.iosInfo;

      return {
        "deviceModel": info.utsname.machine,
        "deviceFingerprint": "${info.identifierForVendor}",
        "deviceBrand": "Apple",
        "deviceId": info.identifierForVendor ?? "unknown",
        "deviceName": info.name,
        "deviceManufacturer": "Apple",
        "deviceProduct": info.model,
        "deviceSerialNumber": "unknown",
      };
    } else {
      return {
        "deviceModel": "unknown",
        "deviceFingerprint": "unknown",
        "deviceBrand": "unknown",
        "deviceId": "unknown",
        "deviceName": "unknown",
        "deviceManufacturer": "unknown",
        "deviceProduct": "unknown",
        "deviceSerialNumber": "unknown",
      };
    }
  }
}
