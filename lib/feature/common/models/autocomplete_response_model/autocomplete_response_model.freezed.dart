// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'autocomplete_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AutoCompleteResponse {

 bool get present; int get totalNumberOfResult; AutoCompleteList get autoCompleteList;
/// Create a copy of AutoCompleteResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AutoCompleteResponseCopyWith<AutoCompleteResponse> get copyWith => _$AutoCompleteResponseCopyWithImpl<AutoCompleteResponse>(this as AutoCompleteResponse, _$identity);

  /// Serializes this AutoCompleteResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AutoCompleteResponse&&(identical(other.present, present) || other.present == present)&&(identical(other.totalNumberOfResult, totalNumberOfResult) || other.totalNumberOfResult == totalNumberOfResult)&&(identical(other.autoCompleteList, autoCompleteList) || other.autoCompleteList == autoCompleteList));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,present,totalNumberOfResult,autoCompleteList);

@override
String toString() {
  return 'AutoCompleteResponse(present: $present, totalNumberOfResult: $totalNumberOfResult, autoCompleteList: $autoCompleteList)';
}


}

/// @nodoc
abstract mixin class $AutoCompleteResponseCopyWith<$Res>  {
  factory $AutoCompleteResponseCopyWith(AutoCompleteResponse value, $Res Function(AutoCompleteResponse) _then) = _$AutoCompleteResponseCopyWithImpl;
@useResult
$Res call({
 bool present, int totalNumberOfResult, AutoCompleteList autoCompleteList
});


$AutoCompleteListCopyWith<$Res> get autoCompleteList;

}
/// @nodoc
class _$AutoCompleteResponseCopyWithImpl<$Res>
    implements $AutoCompleteResponseCopyWith<$Res> {
  _$AutoCompleteResponseCopyWithImpl(this._self, this._then);

  final AutoCompleteResponse _self;
  final $Res Function(AutoCompleteResponse) _then;

/// Create a copy of AutoCompleteResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? present = null,Object? totalNumberOfResult = null,Object? autoCompleteList = null,}) {
  return _then(_self.copyWith(
present: null == present ? _self.present : present // ignore: cast_nullable_to_non_nullable
as bool,totalNumberOfResult: null == totalNumberOfResult ? _self.totalNumberOfResult : totalNumberOfResult // ignore: cast_nullable_to_non_nullable
as int,autoCompleteList: null == autoCompleteList ? _self.autoCompleteList : autoCompleteList // ignore: cast_nullable_to_non_nullable
as AutoCompleteList,
  ));
}
/// Create a copy of AutoCompleteResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AutoCompleteListCopyWith<$Res> get autoCompleteList {
  
  return $AutoCompleteListCopyWith<$Res>(_self.autoCompleteList, (value) {
    return _then(_self.copyWith(autoCompleteList: value));
  });
}
}


/// Adds pattern-matching-related methods to [AutoCompleteResponse].
extension AutoCompleteResponsePatterns on AutoCompleteResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AutoCompleteResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AutoCompleteResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AutoCompleteResponse value)  $default,){
final _that = this;
switch (_that) {
case _AutoCompleteResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AutoCompleteResponse value)?  $default,){
final _that = this;
switch (_that) {
case _AutoCompleteResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool present,  int totalNumberOfResult,  AutoCompleteList autoCompleteList)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AutoCompleteResponse() when $default != null:
return $default(_that.present,_that.totalNumberOfResult,_that.autoCompleteList);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool present,  int totalNumberOfResult,  AutoCompleteList autoCompleteList)  $default,) {final _that = this;
switch (_that) {
case _AutoCompleteResponse():
return $default(_that.present,_that.totalNumberOfResult,_that.autoCompleteList);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool present,  int totalNumberOfResult,  AutoCompleteList autoCompleteList)?  $default,) {final _that = this;
switch (_that) {
case _AutoCompleteResponse() when $default != null:
return $default(_that.present,_that.totalNumberOfResult,_that.autoCompleteList);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AutoCompleteResponse implements AutoCompleteResponse {
  const _AutoCompleteResponse({required this.present, required this.totalNumberOfResult, required this.autoCompleteList});
  factory _AutoCompleteResponse.fromJson(Map<String, dynamic> json) => _$AutoCompleteResponseFromJson(json);

@override final  bool present;
@override final  int totalNumberOfResult;
@override final  AutoCompleteList autoCompleteList;

/// Create a copy of AutoCompleteResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AutoCompleteResponseCopyWith<_AutoCompleteResponse> get copyWith => __$AutoCompleteResponseCopyWithImpl<_AutoCompleteResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AutoCompleteResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AutoCompleteResponse&&(identical(other.present, present) || other.present == present)&&(identical(other.totalNumberOfResult, totalNumberOfResult) || other.totalNumberOfResult == totalNumberOfResult)&&(identical(other.autoCompleteList, autoCompleteList) || other.autoCompleteList == autoCompleteList));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,present,totalNumberOfResult,autoCompleteList);

@override
String toString() {
  return 'AutoCompleteResponse(present: $present, totalNumberOfResult: $totalNumberOfResult, autoCompleteList: $autoCompleteList)';
}


}

/// @nodoc
abstract mixin class _$AutoCompleteResponseCopyWith<$Res> implements $AutoCompleteResponseCopyWith<$Res> {
  factory _$AutoCompleteResponseCopyWith(_AutoCompleteResponse value, $Res Function(_AutoCompleteResponse) _then) = __$AutoCompleteResponseCopyWithImpl;
@override @useResult
$Res call({
 bool present, int totalNumberOfResult, AutoCompleteList autoCompleteList
});


@override $AutoCompleteListCopyWith<$Res> get autoCompleteList;

}
/// @nodoc
class __$AutoCompleteResponseCopyWithImpl<$Res>
    implements _$AutoCompleteResponseCopyWith<$Res> {
  __$AutoCompleteResponseCopyWithImpl(this._self, this._then);

  final _AutoCompleteResponse _self;
  final $Res Function(_AutoCompleteResponse) _then;

/// Create a copy of AutoCompleteResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? present = null,Object? totalNumberOfResult = null,Object? autoCompleteList = null,}) {
  return _then(_AutoCompleteResponse(
present: null == present ? _self.present : present // ignore: cast_nullable_to_non_nullable
as bool,totalNumberOfResult: null == totalNumberOfResult ? _self.totalNumberOfResult : totalNumberOfResult // ignore: cast_nullable_to_non_nullable
as int,autoCompleteList: null == autoCompleteList ? _self.autoCompleteList : autoCompleteList // ignore: cast_nullable_to_non_nullable
as AutoCompleteList,
  ));
}

/// Create a copy of AutoCompleteResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AutoCompleteListCopyWith<$Res> get autoCompleteList {
  
  return $AutoCompleteListCopyWith<$Res>(_self.autoCompleteList, (value) {
    return _then(_self.copyWith(autoCompleteList: value));
  });
}
}


/// @nodoc
mixin _$AutoCompleteList {

 AutoCompleteCategory? get byPropertyName; AutoCompleteCategory? get byStreet; AutoCompleteCategory? get byCity; AutoCompleteCategory? get byState; AutoCompleteCategory? get byCountry;
/// Create a copy of AutoCompleteList
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AutoCompleteListCopyWith<AutoCompleteList> get copyWith => _$AutoCompleteListCopyWithImpl<AutoCompleteList>(this as AutoCompleteList, _$identity);

  /// Serializes this AutoCompleteList to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AutoCompleteList&&(identical(other.byPropertyName, byPropertyName) || other.byPropertyName == byPropertyName)&&(identical(other.byStreet, byStreet) || other.byStreet == byStreet)&&(identical(other.byCity, byCity) || other.byCity == byCity)&&(identical(other.byState, byState) || other.byState == byState)&&(identical(other.byCountry, byCountry) || other.byCountry == byCountry));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,byPropertyName,byStreet,byCity,byState,byCountry);

@override
String toString() {
  return 'AutoCompleteList(byPropertyName: $byPropertyName, byStreet: $byStreet, byCity: $byCity, byState: $byState, byCountry: $byCountry)';
}


}

/// @nodoc
abstract mixin class $AutoCompleteListCopyWith<$Res>  {
  factory $AutoCompleteListCopyWith(AutoCompleteList value, $Res Function(AutoCompleteList) _then) = _$AutoCompleteListCopyWithImpl;
@useResult
$Res call({
 AutoCompleteCategory? byPropertyName, AutoCompleteCategory? byStreet, AutoCompleteCategory? byCity, AutoCompleteCategory? byState, AutoCompleteCategory? byCountry
});


$AutoCompleteCategoryCopyWith<$Res>? get byPropertyName;$AutoCompleteCategoryCopyWith<$Res>? get byStreet;$AutoCompleteCategoryCopyWith<$Res>? get byCity;$AutoCompleteCategoryCopyWith<$Res>? get byState;$AutoCompleteCategoryCopyWith<$Res>? get byCountry;

}
/// @nodoc
class _$AutoCompleteListCopyWithImpl<$Res>
    implements $AutoCompleteListCopyWith<$Res> {
  _$AutoCompleteListCopyWithImpl(this._self, this._then);

  final AutoCompleteList _self;
  final $Res Function(AutoCompleteList) _then;

/// Create a copy of AutoCompleteList
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? byPropertyName = freezed,Object? byStreet = freezed,Object? byCity = freezed,Object? byState = freezed,Object? byCountry = freezed,}) {
  return _then(_self.copyWith(
byPropertyName: freezed == byPropertyName ? _self.byPropertyName : byPropertyName // ignore: cast_nullable_to_non_nullable
as AutoCompleteCategory?,byStreet: freezed == byStreet ? _self.byStreet : byStreet // ignore: cast_nullable_to_non_nullable
as AutoCompleteCategory?,byCity: freezed == byCity ? _self.byCity : byCity // ignore: cast_nullable_to_non_nullable
as AutoCompleteCategory?,byState: freezed == byState ? _self.byState : byState // ignore: cast_nullable_to_non_nullable
as AutoCompleteCategory?,byCountry: freezed == byCountry ? _self.byCountry : byCountry // ignore: cast_nullable_to_non_nullable
as AutoCompleteCategory?,
  ));
}
/// Create a copy of AutoCompleteList
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AutoCompleteCategoryCopyWith<$Res>? get byPropertyName {
    if (_self.byPropertyName == null) {
    return null;
  }

  return $AutoCompleteCategoryCopyWith<$Res>(_self.byPropertyName!, (value) {
    return _then(_self.copyWith(byPropertyName: value));
  });
}/// Create a copy of AutoCompleteList
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AutoCompleteCategoryCopyWith<$Res>? get byStreet {
    if (_self.byStreet == null) {
    return null;
  }

  return $AutoCompleteCategoryCopyWith<$Res>(_self.byStreet!, (value) {
    return _then(_self.copyWith(byStreet: value));
  });
}/// Create a copy of AutoCompleteList
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AutoCompleteCategoryCopyWith<$Res>? get byCity {
    if (_self.byCity == null) {
    return null;
  }

  return $AutoCompleteCategoryCopyWith<$Res>(_self.byCity!, (value) {
    return _then(_self.copyWith(byCity: value));
  });
}/// Create a copy of AutoCompleteList
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AutoCompleteCategoryCopyWith<$Res>? get byState {
    if (_self.byState == null) {
    return null;
  }

  return $AutoCompleteCategoryCopyWith<$Res>(_self.byState!, (value) {
    return _then(_self.copyWith(byState: value));
  });
}/// Create a copy of AutoCompleteList
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AutoCompleteCategoryCopyWith<$Res>? get byCountry {
    if (_self.byCountry == null) {
    return null;
  }

  return $AutoCompleteCategoryCopyWith<$Res>(_self.byCountry!, (value) {
    return _then(_self.copyWith(byCountry: value));
  });
}
}


/// Adds pattern-matching-related methods to [AutoCompleteList].
extension AutoCompleteListPatterns on AutoCompleteList {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AutoCompleteList value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AutoCompleteList() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AutoCompleteList value)  $default,){
final _that = this;
switch (_that) {
case _AutoCompleteList():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AutoCompleteList value)?  $default,){
final _that = this;
switch (_that) {
case _AutoCompleteList() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AutoCompleteCategory? byPropertyName,  AutoCompleteCategory? byStreet,  AutoCompleteCategory? byCity,  AutoCompleteCategory? byState,  AutoCompleteCategory? byCountry)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AutoCompleteList() when $default != null:
return $default(_that.byPropertyName,_that.byStreet,_that.byCity,_that.byState,_that.byCountry);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AutoCompleteCategory? byPropertyName,  AutoCompleteCategory? byStreet,  AutoCompleteCategory? byCity,  AutoCompleteCategory? byState,  AutoCompleteCategory? byCountry)  $default,) {final _that = this;
switch (_that) {
case _AutoCompleteList():
return $default(_that.byPropertyName,_that.byStreet,_that.byCity,_that.byState,_that.byCountry);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AutoCompleteCategory? byPropertyName,  AutoCompleteCategory? byStreet,  AutoCompleteCategory? byCity,  AutoCompleteCategory? byState,  AutoCompleteCategory? byCountry)?  $default,) {final _that = this;
switch (_that) {
case _AutoCompleteList() when $default != null:
return $default(_that.byPropertyName,_that.byStreet,_that.byCity,_that.byState,_that.byCountry);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AutoCompleteList extends AutoCompleteList {
  const _AutoCompleteList({this.byPropertyName, this.byStreet, this.byCity, this.byState, this.byCountry}): super._();
  factory _AutoCompleteList.fromJson(Map<String, dynamic> json) => _$AutoCompleteListFromJson(json);

@override final  AutoCompleteCategory? byPropertyName;
@override final  AutoCompleteCategory? byStreet;
@override final  AutoCompleteCategory? byCity;
@override final  AutoCompleteCategory? byState;
@override final  AutoCompleteCategory? byCountry;

/// Create a copy of AutoCompleteList
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AutoCompleteListCopyWith<_AutoCompleteList> get copyWith => __$AutoCompleteListCopyWithImpl<_AutoCompleteList>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AutoCompleteListToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AutoCompleteList&&(identical(other.byPropertyName, byPropertyName) || other.byPropertyName == byPropertyName)&&(identical(other.byStreet, byStreet) || other.byStreet == byStreet)&&(identical(other.byCity, byCity) || other.byCity == byCity)&&(identical(other.byState, byState) || other.byState == byState)&&(identical(other.byCountry, byCountry) || other.byCountry == byCountry));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,byPropertyName,byStreet,byCity,byState,byCountry);

@override
String toString() {
  return 'AutoCompleteList(byPropertyName: $byPropertyName, byStreet: $byStreet, byCity: $byCity, byState: $byState, byCountry: $byCountry)';
}


}

/// @nodoc
abstract mixin class _$AutoCompleteListCopyWith<$Res> implements $AutoCompleteListCopyWith<$Res> {
  factory _$AutoCompleteListCopyWith(_AutoCompleteList value, $Res Function(_AutoCompleteList) _then) = __$AutoCompleteListCopyWithImpl;
@override @useResult
$Res call({
 AutoCompleteCategory? byPropertyName, AutoCompleteCategory? byStreet, AutoCompleteCategory? byCity, AutoCompleteCategory? byState, AutoCompleteCategory? byCountry
});


@override $AutoCompleteCategoryCopyWith<$Res>? get byPropertyName;@override $AutoCompleteCategoryCopyWith<$Res>? get byStreet;@override $AutoCompleteCategoryCopyWith<$Res>? get byCity;@override $AutoCompleteCategoryCopyWith<$Res>? get byState;@override $AutoCompleteCategoryCopyWith<$Res>? get byCountry;

}
/// @nodoc
class __$AutoCompleteListCopyWithImpl<$Res>
    implements _$AutoCompleteListCopyWith<$Res> {
  __$AutoCompleteListCopyWithImpl(this._self, this._then);

  final _AutoCompleteList _self;
  final $Res Function(_AutoCompleteList) _then;

/// Create a copy of AutoCompleteList
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? byPropertyName = freezed,Object? byStreet = freezed,Object? byCity = freezed,Object? byState = freezed,Object? byCountry = freezed,}) {
  return _then(_AutoCompleteList(
byPropertyName: freezed == byPropertyName ? _self.byPropertyName : byPropertyName // ignore: cast_nullable_to_non_nullable
as AutoCompleteCategory?,byStreet: freezed == byStreet ? _self.byStreet : byStreet // ignore: cast_nullable_to_non_nullable
as AutoCompleteCategory?,byCity: freezed == byCity ? _self.byCity : byCity // ignore: cast_nullable_to_non_nullable
as AutoCompleteCategory?,byState: freezed == byState ? _self.byState : byState // ignore: cast_nullable_to_non_nullable
as AutoCompleteCategory?,byCountry: freezed == byCountry ? _self.byCountry : byCountry // ignore: cast_nullable_to_non_nullable
as AutoCompleteCategory?,
  ));
}

/// Create a copy of AutoCompleteList
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AutoCompleteCategoryCopyWith<$Res>? get byPropertyName {
    if (_self.byPropertyName == null) {
    return null;
  }

  return $AutoCompleteCategoryCopyWith<$Res>(_self.byPropertyName!, (value) {
    return _then(_self.copyWith(byPropertyName: value));
  });
}/// Create a copy of AutoCompleteList
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AutoCompleteCategoryCopyWith<$Res>? get byStreet {
    if (_self.byStreet == null) {
    return null;
  }

  return $AutoCompleteCategoryCopyWith<$Res>(_self.byStreet!, (value) {
    return _then(_self.copyWith(byStreet: value));
  });
}/// Create a copy of AutoCompleteList
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AutoCompleteCategoryCopyWith<$Res>? get byCity {
    if (_self.byCity == null) {
    return null;
  }

  return $AutoCompleteCategoryCopyWith<$Res>(_self.byCity!, (value) {
    return _then(_self.copyWith(byCity: value));
  });
}/// Create a copy of AutoCompleteList
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AutoCompleteCategoryCopyWith<$Res>? get byState {
    if (_self.byState == null) {
    return null;
  }

  return $AutoCompleteCategoryCopyWith<$Res>(_self.byState!, (value) {
    return _then(_self.copyWith(byState: value));
  });
}/// Create a copy of AutoCompleteList
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AutoCompleteCategoryCopyWith<$Res>? get byCountry {
    if (_self.byCountry == null) {
    return null;
  }

  return $AutoCompleteCategoryCopyWith<$Res>(_self.byCountry!, (value) {
    return _then(_self.copyWith(byCountry: value));
  });
}
}


/// @nodoc
mixin _$AutoCompleteCategory {

 bool get present; List<AutoCompleteItem> get listOfResult; int get numberOfResult;
/// Create a copy of AutoCompleteCategory
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AutoCompleteCategoryCopyWith<AutoCompleteCategory> get copyWith => _$AutoCompleteCategoryCopyWithImpl<AutoCompleteCategory>(this as AutoCompleteCategory, _$identity);

  /// Serializes this AutoCompleteCategory to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AutoCompleteCategory&&(identical(other.present, present) || other.present == present)&&const DeepCollectionEquality().equals(other.listOfResult, listOfResult)&&(identical(other.numberOfResult, numberOfResult) || other.numberOfResult == numberOfResult));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,present,const DeepCollectionEquality().hash(listOfResult),numberOfResult);

@override
String toString() {
  return 'AutoCompleteCategory(present: $present, listOfResult: $listOfResult, numberOfResult: $numberOfResult)';
}


}

/// @nodoc
abstract mixin class $AutoCompleteCategoryCopyWith<$Res>  {
  factory $AutoCompleteCategoryCopyWith(AutoCompleteCategory value, $Res Function(AutoCompleteCategory) _then) = _$AutoCompleteCategoryCopyWithImpl;
@useResult
$Res call({
 bool present, List<AutoCompleteItem> listOfResult, int numberOfResult
});




}
/// @nodoc
class _$AutoCompleteCategoryCopyWithImpl<$Res>
    implements $AutoCompleteCategoryCopyWith<$Res> {
  _$AutoCompleteCategoryCopyWithImpl(this._self, this._then);

  final AutoCompleteCategory _self;
  final $Res Function(AutoCompleteCategory) _then;

/// Create a copy of AutoCompleteCategory
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? present = null,Object? listOfResult = null,Object? numberOfResult = null,}) {
  return _then(_self.copyWith(
present: null == present ? _self.present : present // ignore: cast_nullable_to_non_nullable
as bool,listOfResult: null == listOfResult ? _self.listOfResult : listOfResult // ignore: cast_nullable_to_non_nullable
as List<AutoCompleteItem>,numberOfResult: null == numberOfResult ? _self.numberOfResult : numberOfResult // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AutoCompleteCategory].
extension AutoCompleteCategoryPatterns on AutoCompleteCategory {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AutoCompleteCategory value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AutoCompleteCategory() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AutoCompleteCategory value)  $default,){
final _that = this;
switch (_that) {
case _AutoCompleteCategory():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AutoCompleteCategory value)?  $default,){
final _that = this;
switch (_that) {
case _AutoCompleteCategory() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool present,  List<AutoCompleteItem> listOfResult,  int numberOfResult)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AutoCompleteCategory() when $default != null:
return $default(_that.present,_that.listOfResult,_that.numberOfResult);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool present,  List<AutoCompleteItem> listOfResult,  int numberOfResult)  $default,) {final _that = this;
switch (_that) {
case _AutoCompleteCategory():
return $default(_that.present,_that.listOfResult,_that.numberOfResult);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool present,  List<AutoCompleteItem> listOfResult,  int numberOfResult)?  $default,) {final _that = this;
switch (_that) {
case _AutoCompleteCategory() when $default != null:
return $default(_that.present,_that.listOfResult,_that.numberOfResult);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AutoCompleteCategory implements AutoCompleteCategory {
  const _AutoCompleteCategory({required this.present, required final  List<AutoCompleteItem> listOfResult, required this.numberOfResult}): _listOfResult = listOfResult;
  factory _AutoCompleteCategory.fromJson(Map<String, dynamic> json) => _$AutoCompleteCategoryFromJson(json);

@override final  bool present;
 final  List<AutoCompleteItem> _listOfResult;
@override List<AutoCompleteItem> get listOfResult {
  if (_listOfResult is EqualUnmodifiableListView) return _listOfResult;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_listOfResult);
}

@override final  int numberOfResult;

/// Create a copy of AutoCompleteCategory
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AutoCompleteCategoryCopyWith<_AutoCompleteCategory> get copyWith => __$AutoCompleteCategoryCopyWithImpl<_AutoCompleteCategory>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AutoCompleteCategoryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AutoCompleteCategory&&(identical(other.present, present) || other.present == present)&&const DeepCollectionEquality().equals(other._listOfResult, _listOfResult)&&(identical(other.numberOfResult, numberOfResult) || other.numberOfResult == numberOfResult));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,present,const DeepCollectionEquality().hash(_listOfResult),numberOfResult);

@override
String toString() {
  return 'AutoCompleteCategory(present: $present, listOfResult: $listOfResult, numberOfResult: $numberOfResult)';
}


}

/// @nodoc
abstract mixin class _$AutoCompleteCategoryCopyWith<$Res> implements $AutoCompleteCategoryCopyWith<$Res> {
  factory _$AutoCompleteCategoryCopyWith(_AutoCompleteCategory value, $Res Function(_AutoCompleteCategory) _then) = __$AutoCompleteCategoryCopyWithImpl;
@override @useResult
$Res call({
 bool present, List<AutoCompleteItem> listOfResult, int numberOfResult
});




}
/// @nodoc
class __$AutoCompleteCategoryCopyWithImpl<$Res>
    implements _$AutoCompleteCategoryCopyWith<$Res> {
  __$AutoCompleteCategoryCopyWithImpl(this._self, this._then);

  final _AutoCompleteCategory _self;
  final $Res Function(_AutoCompleteCategory) _then;

/// Create a copy of AutoCompleteCategory
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? present = null,Object? listOfResult = null,Object? numberOfResult = null,}) {
  return _then(_AutoCompleteCategory(
present: null == present ? _self.present : present // ignore: cast_nullable_to_non_nullable
as bool,listOfResult: null == listOfResult ? _self._listOfResult : listOfResult // ignore: cast_nullable_to_non_nullable
as List<AutoCompleteItem>,numberOfResult: null == numberOfResult ? _self.numberOfResult : numberOfResult // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$AutoCompleteItem {

 String? get valueToDisplay; String? get propertyName; Address? get address; SearchArray? get searchArray;
/// Create a copy of AutoCompleteItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AutoCompleteItemCopyWith<AutoCompleteItem> get copyWith => _$AutoCompleteItemCopyWithImpl<AutoCompleteItem>(this as AutoCompleteItem, _$identity);

  /// Serializes this AutoCompleteItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AutoCompleteItem&&(identical(other.valueToDisplay, valueToDisplay) || other.valueToDisplay == valueToDisplay)&&(identical(other.propertyName, propertyName) || other.propertyName == propertyName)&&(identical(other.address, address) || other.address == address)&&(identical(other.searchArray, searchArray) || other.searchArray == searchArray));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,valueToDisplay,propertyName,address,searchArray);

@override
String toString() {
  return 'AutoCompleteItem(valueToDisplay: $valueToDisplay, propertyName: $propertyName, address: $address, searchArray: $searchArray)';
}


}

/// @nodoc
abstract mixin class $AutoCompleteItemCopyWith<$Res>  {
  factory $AutoCompleteItemCopyWith(AutoCompleteItem value, $Res Function(AutoCompleteItem) _then) = _$AutoCompleteItemCopyWithImpl;
@useResult
$Res call({
 String? valueToDisplay, String? propertyName, Address? address, SearchArray? searchArray
});


$AddressCopyWith<$Res>? get address;$SearchArrayCopyWith<$Res>? get searchArray;

}
/// @nodoc
class _$AutoCompleteItemCopyWithImpl<$Res>
    implements $AutoCompleteItemCopyWith<$Res> {
  _$AutoCompleteItemCopyWithImpl(this._self, this._then);

  final AutoCompleteItem _self;
  final $Res Function(AutoCompleteItem) _then;

/// Create a copy of AutoCompleteItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? valueToDisplay = freezed,Object? propertyName = freezed,Object? address = freezed,Object? searchArray = freezed,}) {
  return _then(_self.copyWith(
valueToDisplay: freezed == valueToDisplay ? _self.valueToDisplay : valueToDisplay // ignore: cast_nullable_to_non_nullable
as String?,propertyName: freezed == propertyName ? _self.propertyName : propertyName // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as Address?,searchArray: freezed == searchArray ? _self.searchArray : searchArray // ignore: cast_nullable_to_non_nullable
as SearchArray?,
  ));
}
/// Create a copy of AutoCompleteItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AddressCopyWith<$Res>? get address {
    if (_self.address == null) {
    return null;
  }

  return $AddressCopyWith<$Res>(_self.address!, (value) {
    return _then(_self.copyWith(address: value));
  });
}/// Create a copy of AutoCompleteItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SearchArrayCopyWith<$Res>? get searchArray {
    if (_self.searchArray == null) {
    return null;
  }

  return $SearchArrayCopyWith<$Res>(_self.searchArray!, (value) {
    return _then(_self.copyWith(searchArray: value));
  });
}
}


/// Adds pattern-matching-related methods to [AutoCompleteItem].
extension AutoCompleteItemPatterns on AutoCompleteItem {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AutoCompleteItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AutoCompleteItem() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AutoCompleteItem value)  $default,){
final _that = this;
switch (_that) {
case _AutoCompleteItem():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AutoCompleteItem value)?  $default,){
final _that = this;
switch (_that) {
case _AutoCompleteItem() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? valueToDisplay,  String? propertyName,  Address? address,  SearchArray? searchArray)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AutoCompleteItem() when $default != null:
return $default(_that.valueToDisplay,_that.propertyName,_that.address,_that.searchArray);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? valueToDisplay,  String? propertyName,  Address? address,  SearchArray? searchArray)  $default,) {final _that = this;
switch (_that) {
case _AutoCompleteItem():
return $default(_that.valueToDisplay,_that.propertyName,_that.address,_that.searchArray);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? valueToDisplay,  String? propertyName,  Address? address,  SearchArray? searchArray)?  $default,) {final _that = this;
switch (_that) {
case _AutoCompleteItem() when $default != null:
return $default(_that.valueToDisplay,_that.propertyName,_that.address,_that.searchArray);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AutoCompleteItem implements AutoCompleteItem {
  const _AutoCompleteItem({this.valueToDisplay, this.propertyName, this.address, this.searchArray});
  factory _AutoCompleteItem.fromJson(Map<String, dynamic> json) => _$AutoCompleteItemFromJson(json);

@override final  String? valueToDisplay;
@override final  String? propertyName;
@override final  Address? address;
@override final  SearchArray? searchArray;

/// Create a copy of AutoCompleteItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AutoCompleteItemCopyWith<_AutoCompleteItem> get copyWith => __$AutoCompleteItemCopyWithImpl<_AutoCompleteItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AutoCompleteItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AutoCompleteItem&&(identical(other.valueToDisplay, valueToDisplay) || other.valueToDisplay == valueToDisplay)&&(identical(other.propertyName, propertyName) || other.propertyName == propertyName)&&(identical(other.address, address) || other.address == address)&&(identical(other.searchArray, searchArray) || other.searchArray == searchArray));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,valueToDisplay,propertyName,address,searchArray);

@override
String toString() {
  return 'AutoCompleteItem(valueToDisplay: $valueToDisplay, propertyName: $propertyName, address: $address, searchArray: $searchArray)';
}


}

/// @nodoc
abstract mixin class _$AutoCompleteItemCopyWith<$Res> implements $AutoCompleteItemCopyWith<$Res> {
  factory _$AutoCompleteItemCopyWith(_AutoCompleteItem value, $Res Function(_AutoCompleteItem) _then) = __$AutoCompleteItemCopyWithImpl;
@override @useResult
$Res call({
 String? valueToDisplay, String? propertyName, Address? address, SearchArray? searchArray
});


@override $AddressCopyWith<$Res>? get address;@override $SearchArrayCopyWith<$Res>? get searchArray;

}
/// @nodoc
class __$AutoCompleteItemCopyWithImpl<$Res>
    implements _$AutoCompleteItemCopyWith<$Res> {
  __$AutoCompleteItemCopyWithImpl(this._self, this._then);

  final _AutoCompleteItem _self;
  final $Res Function(_AutoCompleteItem) _then;

/// Create a copy of AutoCompleteItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? valueToDisplay = freezed,Object? propertyName = freezed,Object? address = freezed,Object? searchArray = freezed,}) {
  return _then(_AutoCompleteItem(
valueToDisplay: freezed == valueToDisplay ? _self.valueToDisplay : valueToDisplay // ignore: cast_nullable_to_non_nullable
as String?,propertyName: freezed == propertyName ? _self.propertyName : propertyName // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as Address?,searchArray: freezed == searchArray ? _self.searchArray : searchArray // ignore: cast_nullable_to_non_nullable
as SearchArray?,
  ));
}

/// Create a copy of AutoCompleteItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AddressCopyWith<$Res>? get address {
    if (_self.address == null) {
    return null;
  }

  return $AddressCopyWith<$Res>(_self.address!, (value) {
    return _then(_self.copyWith(address: value));
  });
}/// Create a copy of AutoCompleteItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SearchArrayCopyWith<$Res>? get searchArray {
    if (_self.searchArray == null) {
    return null;
  }

  return $SearchArrayCopyWith<$Res>(_self.searchArray!, (value) {
    return _then(_self.copyWith(searchArray: value));
  });
}
}


/// @nodoc
mixin _$Address {

 String? get street; String? get city; String? get state; String? get country;
/// Create a copy of Address
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddressCopyWith<Address> get copyWith => _$AddressCopyWithImpl<Address>(this as Address, _$identity);

  /// Serializes this Address to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Address&&(identical(other.street, street) || other.street == street)&&(identical(other.city, city) || other.city == city)&&(identical(other.state, state) || other.state == state)&&(identical(other.country, country) || other.country == country));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,street,city,state,country);

@override
String toString() {
  return 'Address(street: $street, city: $city, state: $state, country: $country)';
}


}

/// @nodoc
abstract mixin class $AddressCopyWith<$Res>  {
  factory $AddressCopyWith(Address value, $Res Function(Address) _then) = _$AddressCopyWithImpl;
@useResult
$Res call({
 String? street, String? city, String? state, String? country
});




}
/// @nodoc
class _$AddressCopyWithImpl<$Res>
    implements $AddressCopyWith<$Res> {
  _$AddressCopyWithImpl(this._self, this._then);

  final Address _self;
  final $Res Function(Address) _then;

/// Create a copy of Address
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? street = freezed,Object? city = freezed,Object? state = freezed,Object? country = freezed,}) {
  return _then(_self.copyWith(
street: freezed == street ? _self.street : street // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,country: freezed == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Address].
extension AddressPatterns on Address {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Address value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Address() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Address value)  $default,){
final _that = this;
switch (_that) {
case _Address():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Address value)?  $default,){
final _that = this;
switch (_that) {
case _Address() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? street,  String? city,  String? state,  String? country)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Address() when $default != null:
return $default(_that.street,_that.city,_that.state,_that.country);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? street,  String? city,  String? state,  String? country)  $default,) {final _that = this;
switch (_that) {
case _Address():
return $default(_that.street,_that.city,_that.state,_that.country);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? street,  String? city,  String? state,  String? country)?  $default,) {final _that = this;
switch (_that) {
case _Address() when $default != null:
return $default(_that.street,_that.city,_that.state,_that.country);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Address implements Address {
  const _Address({this.street, this.city, this.state, this.country});
  factory _Address.fromJson(Map<String, dynamic> json) => _$AddressFromJson(json);

@override final  String? street;
@override final  String? city;
@override final  String? state;
@override final  String? country;

/// Create a copy of Address
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddressCopyWith<_Address> get copyWith => __$AddressCopyWithImpl<_Address>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AddressToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Address&&(identical(other.street, street) || other.street == street)&&(identical(other.city, city) || other.city == city)&&(identical(other.state, state) || other.state == state)&&(identical(other.country, country) || other.country == country));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,street,city,state,country);

@override
String toString() {
  return 'Address(street: $street, city: $city, state: $state, country: $country)';
}


}

/// @nodoc
abstract mixin class _$AddressCopyWith<$Res> implements $AddressCopyWith<$Res> {
  factory _$AddressCopyWith(_Address value, $Res Function(_Address) _then) = __$AddressCopyWithImpl;
@override @useResult
$Res call({
 String? street, String? city, String? state, String? country
});




}
/// @nodoc
class __$AddressCopyWithImpl<$Res>
    implements _$AddressCopyWith<$Res> {
  __$AddressCopyWithImpl(this._self, this._then);

  final _Address _self;
  final $Res Function(_Address) _then;

/// Create a copy of Address
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? street = freezed,Object? city = freezed,Object? state = freezed,Object? country = freezed,}) {
  return _then(_Address(
street: freezed == street ? _self.street : street // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,country: freezed == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$SearchArray {

 String get type; List<String> get query;
/// Create a copy of SearchArray
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchArrayCopyWith<SearchArray> get copyWith => _$SearchArrayCopyWithImpl<SearchArray>(this as SearchArray, _$identity);

  /// Serializes this SearchArray to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchArray&&(identical(other.type, type) || other.type == type)&&const DeepCollectionEquality().equals(other.query, query));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type,const DeepCollectionEquality().hash(query));

@override
String toString() {
  return 'SearchArray(type: $type, query: $query)';
}


}

/// @nodoc
abstract mixin class $SearchArrayCopyWith<$Res>  {
  factory $SearchArrayCopyWith(SearchArray value, $Res Function(SearchArray) _then) = _$SearchArrayCopyWithImpl;
@useResult
$Res call({
 String type, List<String> query
});




}
/// @nodoc
class _$SearchArrayCopyWithImpl<$Res>
    implements $SearchArrayCopyWith<$Res> {
  _$SearchArrayCopyWithImpl(this._self, this._then);

  final SearchArray _self;
  final $Res Function(SearchArray) _then;

/// Create a copy of SearchArray
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? query = null,}) {
  return _then(_self.copyWith(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [SearchArray].
extension SearchArrayPatterns on SearchArray {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SearchArray value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SearchArray() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SearchArray value)  $default,){
final _that = this;
switch (_that) {
case _SearchArray():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SearchArray value)?  $default,){
final _that = this;
switch (_that) {
case _SearchArray() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String type,  List<String> query)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SearchArray() when $default != null:
return $default(_that.type,_that.query);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String type,  List<String> query)  $default,) {final _that = this;
switch (_that) {
case _SearchArray():
return $default(_that.type,_that.query);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String type,  List<String> query)?  $default,) {final _that = this;
switch (_that) {
case _SearchArray() when $default != null:
return $default(_that.type,_that.query);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SearchArray implements SearchArray {
  const _SearchArray({required this.type, required final  List<String> query}): _query = query;
  factory _SearchArray.fromJson(Map<String, dynamic> json) => _$SearchArrayFromJson(json);

@override final  String type;
 final  List<String> _query;
@override List<String> get query {
  if (_query is EqualUnmodifiableListView) return _query;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_query);
}


/// Create a copy of SearchArray
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchArrayCopyWith<_SearchArray> get copyWith => __$SearchArrayCopyWithImpl<_SearchArray>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SearchArrayToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchArray&&(identical(other.type, type) || other.type == type)&&const DeepCollectionEquality().equals(other._query, _query));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type,const DeepCollectionEquality().hash(_query));

@override
String toString() {
  return 'SearchArray(type: $type, query: $query)';
}


}

/// @nodoc
abstract mixin class _$SearchArrayCopyWith<$Res> implements $SearchArrayCopyWith<$Res> {
  factory _$SearchArrayCopyWith(_SearchArray value, $Res Function(_SearchArray) _then) = __$SearchArrayCopyWithImpl;
@override @useResult
$Res call({
 String type, List<String> query
});




}
/// @nodoc
class __$SearchArrayCopyWithImpl<$Res>
    implements _$SearchArrayCopyWith<$Res> {
  __$SearchArrayCopyWithImpl(this._self, this._then);

  final _SearchArray _self;
  final $Res Function(_SearchArray) _then;

/// Create a copy of SearchArray
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? query = null,}) {
  return _then(_SearchArray(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,query: null == query ? _self._query : query // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
