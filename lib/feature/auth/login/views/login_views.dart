import 'package:dev_essentials/dev_essentials.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../../../core/custom_widgets/buttons/common_button.dart';
import '../../../../../../core/custom_widgets/common_text_field.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../routes/app_router.dart';
import '../cubit/login_cubit.dart';
import '../models/login_state.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginCubit, LoginState>(
      builder: (context, state) {
        LoginCubit loginCubit = BlocProvider.of<LoginCubit>(context);
        return SafeArea(
          child: Scaffold(
            backgroundColor: AppColors.white,
            body: SingleChildScrollView(
              child: loginWithEmailWidgets(context, loginCubit, state),
            ),
          ),
        );
      },
    );
  }
}

Widget loginWithEmailWidgets(
  BuildContext context,
  LoginCubit loginCubit,
  LoginState state,
) {
  return Padding(
    padding: const EdgeInsets.all(20.0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          'Log in to Continue',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: AppColors.grey,
          ),
        ),
        const SizedBox(height: 8),
        _buildBodyForLogin(context, loginCubit, state),
        const SizedBox(height: 40),
        CommonButton(
          padding: const EdgeInsets.symmetric(vertical: 2),
          text: 'Continue',
          onPressed: () async {
            await loginCubit.loginWithEmailAndPassword(context);
          },
          color: AppColors.primary,
          textColor: AppColors.white,
        ),
        const SizedBox(height: 40),
        footerLineWidgets(context, false, loginCubit, state),
        const SizedBox(height: 20),
        Text(
          'OR',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            fontWeight: FontWeight.normal,
            fontSize: 12,
            color: AppColors.darkGrey,
          ),
        ),
        const SizedBox(height: 20),

        signInWithGoogle(loginCubit, context),
        const SizedBox(height: 10),
      ],
    ),
  );
}

Widget signInWithGoogle(LoginCubit loginCubit, BuildContext context) {
  return DevEssentialLoadingButton.custom(
    type: DevEssentialLoadingButtonType.Elevated,
    color: Colors.white,
    radius: 30,
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
    borderSide: BorderSide.none,
    onPressed: () async {
      await loginCubit.signInWithGoogle();
    },
    child: Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset('assets/icons/google.png', height: 24),
        const SizedBox(width: 12),
        Text(
          'Sign in with Google',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: AppColors.almostBlack,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    ),
  );
}

Widget _buildBodyForLogin(
  BuildContext context,
  LoginCubit loginCubit,
  LoginState state,
) {
  return DevEssentialFormBuilder(
    form: () => loginCubit.loginForm,
    builder:
        (
          BuildContext context,
          DevEssentialFormGroup formGroup,
          Widget? child,
        ) => SingleChildScrollView(
          child: Padding(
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
                        "Email is required",
                    DevEssentialFormValidationMessage.email: (control) =>
                        "Please enter valid email address",
                    'emailNotFound': (control) =>
                        "Email address not found. Please sign up first.",
                  },
                  onEditingComplete: (_) => formGroup.focus('password'),
                  keyboardType: TextInputType.emailAddress,
                  showLabelText: true,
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
              ],
            ),
          ),
        ),
  );
}

Widget footerLineWidgets(
  BuildContext context,
  bool isSignupView,
  LoginCubit loginCubit,
  LoginState state,
) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Text(
        isSignupView ? 'Already have an account? ' : 'New to Travaly? ',
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          color: AppColors.almostBlack,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
      GestureDetector(
        onTap: () {
          context.push(Routes.signup);
        },
        child: Text(
          isSignupView ? 'Log in' : 'Sign up',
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
