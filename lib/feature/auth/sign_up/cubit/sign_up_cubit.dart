import 'package:dev_essentials/dev_essentials.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytravaly_hotel_search/core/utils/error_handler.dart';

import '../../../../core/form/auth_form.dart';
import '../../../common/cubit/auth_cubit.dart';
import '../models/sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  final AuthCubit authCubit;

  SignUpCubit({required this.authCubit}) : super(const SignUpState()) {
    signUpForm = AuthForm.signUpForm;
  }

  late DevEssentialFormGroup signUpForm;

  Future<void> loginWithEmailAndPassword(BuildContext context) async {
    if (signUpForm.invalid) {
      signUpForm.markAllAsTouched();
      return;
    }

    try {
      await authCubit.signUpOrSignInWithEmailAndPassword(
        context,
        signUpForm.control('email').value,
        signUpForm.control('password').value,
        true,
      );
    } catch (error) {
      ErrorHandler.showError(error.toString());
    }
  }

  @override
  Future<void> close() async {
    super.close();
    signUpForm.reset();
  }
}
