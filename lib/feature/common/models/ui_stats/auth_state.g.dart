// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AuthState _$AuthStateFromJson(Map<String, dynamic> json) => _AuthState(
  authStatus:
      $enumDecodeNullable(_$AuthStatusEnumMap, json['authStatus']) ??
      AuthStatus.UnAuthorized,
  visitorToken: json['visitorToken'] as String?,
);

Map<String, dynamic> _$AuthStateToJson(_AuthState instance) =>
    <String, dynamic>{
      'authStatus': _$AuthStatusEnumMap[instance.authStatus]!,
      'visitorToken': instance.visitorToken,
    };

const _$AuthStatusEnumMap = {
  AuthStatus.Authenticated: 'Authenticated',
  AuthStatus.UnAuthorized: 'UnAuthorized',
};
