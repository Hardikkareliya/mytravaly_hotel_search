import 'package:dev_essentials/dev_essentials.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../core/custom_widgets/buttons/common_button.dart';
import '../../../../../../core/custom_widgets/common_text_field.dart';
import '../../../../../../routes/app_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../cubit/sign_up_cubit.dart';
import '../models/sign_up_state.dart';

class SignUpView extends StatelessWidget {
  const SignUpView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignUpCubit, SignUpState>(
      builder: (context, state) {
        SignUpCubit signUpCubit = BlocProvider.of<SignUpCubit>(context);
        return SafeArea(
          child: Scaffold(
            body: SingleChildScrollView(
              child: loginWithEmailWidgets(context, signUpCubit, state),
            ),
          ),
        );
      },
    );
  }
}

Widget loginWithEmailWidgets(
  BuildContext context,
  SignUpCubit signUpCubit,
  SignUpState state,
) {
  return Padding(
    padding: const EdgeInsets.all(20.0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          'Sign up to Continue',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: AppColors.grey,
          ),
        ),
        const SizedBox(height: 8),
        _buildBodyForLogin(context, signUpCubit, state),
        const SizedBox(height: 40),
        CommonButton(
          padding: const EdgeInsets.symmetric(vertical: 2),
          text: 'Continue',
          onPressed: () async {
            await signUpCubit.loginWithEmailAndPassword(context);
          },
          color: AppColors.primary,
          textColor: AppColors.white,
        ),
        const SizedBox(height: 40),
        footerLineWidgets(context, true, signUpCubit),
        const SizedBox(height: 10),
      ],
    ),
  );
}

Widget _buildBodyForLogin(
  BuildContext context,
  SignUpCubit signUpCubit,
  SignUpState state,
) {
  return DevEssentialFormBuilder(
    form: () => signUpCubit.signUpForm,
    builder:
        (
          BuildContext context,
          DevEssentialFormGroup formGroup,
          Widget? child,
        ) => Padding(
          padding: const EdgeInsets.only(top: 45),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CommonTextField<String>(
                obscureText: false,
                formControlName: 'email',
                hintText: "ex. email@domain.com",
                borderRadius: 8,
                showHintText: true,
                labelText: 'Email ID',
                userborderColor: Colors.grey.shade300,
                isRequired: true,
                validationMessages: {
                  DevEssentialFormValidationMessage.required: (control) =>
                      "Email Required",
                  DevEssentialFormValidationMessage.email: (control) =>
                      "Please enter valid email address",
                  'emailTaken': (control) =>
                      "This email address is already registered",
                },
                onEditingComplete: (_) => formGroup.focus('password'),
                keyboardType: TextInputType.emailAddress,
                showLabelText: true,
                onChanged: (control) {

                },
              ),
              const SizedBox(height: 14),
              CommonTextField<String>(
                obscureText: true,
                userborderColor: Colors.grey.shade300,
                formControlName: 'password',
                hintText: "Enter Password",
                showHintText: true,
                isRequired: true,
                borderRadius: 8,
                validationMessages: {
                  DevEssentialFormValidationMessage.required: (control) =>
                      "Enter valid password",

                  DevEssentialFormValidationMessage.minLength: (control) =>
                      "Minimum 6 characters required",
                },
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.done,
                labelText: 'Password',
                showLabelText: true,
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
  );
}

Widget footerLineWidgets(
  BuildContext context,
  bool isSignupView,
  SignUpCubit signUpCubit,
) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Text(
        'Already have an account? ',
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          color: AppColors.almostBlack,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
      GestureDetector(
        onTap: () {
          Dev.offNamed(context, Routes.login);
        },
        child: Text(
          'Log in',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: AppColors.primary,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    ],
  );
}
