import 'package:flutter/material.dart';
import 'package:dev_essentials/dev_essentials.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/custom_widgets/error_404_view.dart';
import '../feature/auth/sign_up/cubit/sign_up_cubit.dart';
import '../feature/auth/sign_up/views/sign_up_views.dart';
import '../feature/common/cubit/auth_cubit.dart';
import '../feature/common/models/autocomplete_response_model/autocomplete_response_model.dart';
import '../feature/home/cubit/home_cubit.dart';
import '../feature/home/views/home_views.dart';
import '../feature/property_search/cubit/property_search_cubit.dart';
import '../feature/property_search/views/property_search_views.dart';
import '../feature/splashscreen/splash_screen.dart';
import '../feature/auth/login/cubit/login_cubit.dart';
import '../feature/auth/login/views/login_views.dart';

part 'app_routes.dart';

final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();

class AppRouter {
  static final router = GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: Routes.splash,
    debugLogDiagnostics: false,
    routes: [
      GoRoute(
        path: Routes.splash,
        name: 'splash',
        pageBuilder: (context, state) => CustomTransitions.fadeTransition(
          context: context,
          state: state,
          child: const SplashScreen(),
        ),
      ),

      GoRoute(
        path: Routes.login,
        name: 'login',
        pageBuilder: (context, state) => CustomTransitions.fadeTransition(
          context: context,
          state: state,
          child: BlocProvider(
            create: (context) =>
                LoginCubit(authCubit: BlocProvider.of<AuthCubit>(context)),
            child: const LoginView(),
          ),
        ),
      ),
      GoRoute(
        path: Routes.signup,
        name: 'signup',
        pageBuilder: (context, state) => CustomTransitions.fadeTransition(
          context: context,
          state: state,
          child: BlocProvider(
            create: (context) {
              final cubit = SignUpCubit(
                authCubit: BlocProvider.of<AuthCubit>(context),
              );
              return cubit;
            },
            child: const SignUpView(),
          ),
        ),
      ),
      GoRoute(
        path: Routes.home,
        name: 'home',
        pageBuilder: (context, state) => CustomTransitions.fadeTransition(
          context: context,
          state: state,
          child: BlocProvider(
            create: (context) {
              HomeCubit homeCubit = HomeCubit(context);
              homeCubit.onInit();
              return homeCubit;
            },
            child: const HomeView(),
          ),
        ),
      ),
      GoRoute(
        path: Routes.searchProperty,
        name: 'searchProperty',
        pageBuilder: (context, state) {
          final selectedProperty = state.extra;
          if (selectedProperty is! AutoCompleteItem) {
            return CustomTransitions.fadeTransition(
              context: context,
              state: state,
              child: const Error404View(),
            );
          }
          return CustomTransitions.fadeTransition(
            context: context,
            state: state,
            child: BlocProvider(
              create: (context) {
                final authCubit = BlocProvider.of<AuthCubit>(context);
                final propertySearchCubit = PropertySearchCubit(
                  authCubit: authCubit,
                );
                propertySearchCubit.onInit(selectedProperty);
                return propertySearchCubit;
              },
              child: const PropertySearchView(),
            ),
          );
        },
      ),
    ],
    errorBuilder: (context, state) => const Error404View(),
  );
}
