import 'package:dev_essentials/dev_essentials.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytravaly_hotel_search/core/utils/error_handler.dart';

import '../../../../core/form/auth_form.dart';
import '../../../common/cubit/auth_cubit.dart';
import '../models/login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final AuthCubit authCubit;

  LoginCubit({required this.authCubit}) : super(const LoginState()) {
    loginForm = AuthForm.loginForm;
  }

  late DevEssentialFormGroup loginForm;

  Future<void> loginWithEmailAndPassword(BuildContext context) async {
    if (loginForm.invalid) {
      loginForm.markAllAsTouched();
      return;
    }

    try {
      await authCubit.signUpOrSignInWithEmailAndPassword(
        context,
        loginForm.control('email').value,
        loginForm.control('password').value,
        false,
      );
    } catch (error) {
      ErrorHandler.showError(error.toString());
    }
  }

  Future<void> signInWithGoogle() async {
    await authCubit.signInWithGoogle();
  }

  @override
  Future<void> close() async {
    super.close();
    loginForm.reset();
  }
}
