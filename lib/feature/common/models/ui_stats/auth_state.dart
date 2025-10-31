
import 'package:firebase_auth/firebase_auth.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_state.freezed.dart';

part 'auth_state.g.dart';


enum AuthStatus { Authenticated, UnAuthorized }

@freezed
abstract class AuthState with _$AuthState {
  const factory AuthState({
    @Default(AuthStatus.UnAuthorized) AuthStatus authStatus,
    String? visitorToken,
    @JsonKey(includeFromJson: false,includeToJson: false)User? firebaseUser,
  }) = _AuthState;

  @override
  Map<String, dynamic> toJson() => {'authStatus': authStatus.name};

  factory AuthState.fromJson(Map<String, dynamic> json) =>
      _$AuthStateFromJson(json);
}
