import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:mytravaly_hotel_search/core/utils/app_config.dart';
import 'package:mytravaly_hotel_search/core/utils/error_handler.dart';
import 'package:mytravaly_hotel_search/feature/common/cubit/auth_cubit.dart';
import 'package:mytravaly_hotel_search/feature/common/models/autocomplete_response_model/autocomplete_response_model.dart';
import 'package:mytravaly_hotel_search/feature/common/models/ui_stats/auth_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../routes/app_router.dart';
import '../../common/repo/hotels_repo.dart';
import '../models/ui_stats/home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this.context) : super(const HomeState());
  late BuildContext context;

  late AuthCubit authCubit = context.read<AuthCubit>();
  late HotelsRepo hotelsRepo = HotelsRepo(authCubit: authCubit);

  Future<void> onInit() async {
    if (authCubit.state.visitorToken != null) {
      await getHotelProperties();
    }
  }

  Future<void> handleLogout(BuildContext context) async {
    final bool? shouldLogout = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Logout'),
          content: const Text('Are you sure you want to logout?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              child: const Text('Logout'),
            ),
          ],
        );
      },
    );

    if (shouldLogout == true) {
      try {
        await FirebaseAuth.instance.signOut();
        final GoogleSignIn googleSignIn = GoogleSignIn();
        if (await googleSignIn.isSignedIn()) {
          await googleSignIn.signOut();
        }

        final prefs = await SharedPreferences.getInstance();
        await prefs.clear();

        authCubit.emit(
          authCubit.state.copyWith(
            authStatus: AuthStatus.UnAuthorized,
            visitorToken: null,
            firebaseUser: null,
          ),
        );
        
        if (context.mounted) {
          context.go(Routes.login);
        }
      } catch (e) {
        ErrorHandler.showError('Error during logout: ${e.toString()}');
      }
    }
  }

  Future<void> getHotelProperties() async {
    try {
      emit(state.toggleIsLoading);
      final propertyList = await hotelsRepo.getPropertyList(
        country: AppConfig.defaultCountry,
        state: AppConfig.defaultState,
        city: AppConfig.defaultCity,
      );
      
      if (propertyList.isNotEmpty) {
        emit(state.copyWith(propertyList: propertyList));
      }
    } catch (error) {
      ErrorHandler.showError(error.toString());
    } finally {
      if (state.isLoading) {
        emit(state.toggleIsLoading);
      }
    }
  }

  void selectSearchProperty({required AutoCompleteItem property}) {

    emit(state.copyWith(selectedSearchProperty: property));

  }

  void clearSelectedProperty() {
    emit(state.copyWith(selectedSearchProperty: null));
  }
}
