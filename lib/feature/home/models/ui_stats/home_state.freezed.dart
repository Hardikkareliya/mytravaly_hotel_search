// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HomeState {

 bool get isLoading; List<PropertyModel> get propertyList; AutoCompleteItem? get selectedSearchProperty;
/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeStateCopyWith<HomeState> get copyWith => _$HomeStateCopyWithImpl<HomeState>(this as HomeState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other.propertyList, propertyList)&&(identical(other.selectedSearchProperty, selectedSearchProperty) || other.selectedSearchProperty == selectedSearchProperty));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(propertyList),selectedSearchProperty);

@override
String toString() {
  return 'HomeState(isLoading: $isLoading, propertyList: $propertyList, selectedSearchProperty: $selectedSearchProperty)';
}


}

/// @nodoc
abstract mixin class $HomeStateCopyWith<$Res>  {
  factory $HomeStateCopyWith(HomeState value, $Res Function(HomeState) _then) = _$HomeStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, List<PropertyModel> propertyList, AutoCompleteItem? selectedSearchProperty
});


$AutoCompleteItemCopyWith<$Res>? get selectedSearchProperty;

}
/// @nodoc
class _$HomeStateCopyWithImpl<$Res>
    implements $HomeStateCopyWith<$Res> {
  _$HomeStateCopyWithImpl(this._self, this._then);

  final HomeState _self;
  final $Res Function(HomeState) _then;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? propertyList = null,Object? selectedSearchProperty = freezed,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,propertyList: null == propertyList ? _self.propertyList : propertyList // ignore: cast_nullable_to_non_nullable
as List<PropertyModel>,selectedSearchProperty: freezed == selectedSearchProperty ? _self.selectedSearchProperty : selectedSearchProperty // ignore: cast_nullable_to_non_nullable
as AutoCompleteItem?,
  ));
}
/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AutoCompleteItemCopyWith<$Res>? get selectedSearchProperty {
    if (_self.selectedSearchProperty == null) {
    return null;
  }

  return $AutoCompleteItemCopyWith<$Res>(_self.selectedSearchProperty!, (value) {
    return _then(_self.copyWith(selectedSearchProperty: value));
  });
}
}


/// Adds pattern-matching-related methods to [HomeState].
extension HomeStatePatterns on HomeState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeState value)  $default,){
final _that = this;
switch (_that) {
case _HomeState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeState value)?  $default,){
final _that = this;
switch (_that) {
case _HomeState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  List<PropertyModel> propertyList,  AutoCompleteItem? selectedSearchProperty)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeState() when $default != null:
return $default(_that.isLoading,_that.propertyList,_that.selectedSearchProperty);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  List<PropertyModel> propertyList,  AutoCompleteItem? selectedSearchProperty)  $default,) {final _that = this;
switch (_that) {
case _HomeState():
return $default(_that.isLoading,_that.propertyList,_that.selectedSearchProperty);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  List<PropertyModel> propertyList,  AutoCompleteItem? selectedSearchProperty)?  $default,) {final _that = this;
switch (_that) {
case _HomeState() when $default != null:
return $default(_that.isLoading,_that.propertyList,_that.selectedSearchProperty);case _:
  return null;

}
}

}

/// @nodoc


class _HomeState implements HomeState {
  const _HomeState({this.isLoading = false, final  List<PropertyModel> propertyList = const [], this.selectedSearchProperty}): _propertyList = propertyList;
  

@override@JsonKey() final  bool isLoading;
 final  List<PropertyModel> _propertyList;
@override@JsonKey() List<PropertyModel> get propertyList {
  if (_propertyList is EqualUnmodifiableListView) return _propertyList;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_propertyList);
}

@override final  AutoCompleteItem? selectedSearchProperty;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeStateCopyWith<_HomeState> get copyWith => __$HomeStateCopyWithImpl<_HomeState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other._propertyList, _propertyList)&&(identical(other.selectedSearchProperty, selectedSearchProperty) || other.selectedSearchProperty == selectedSearchProperty));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(_propertyList),selectedSearchProperty);

@override
String toString() {
  return 'HomeState(isLoading: $isLoading, propertyList: $propertyList, selectedSearchProperty: $selectedSearchProperty)';
}


}

/// @nodoc
abstract mixin class _$HomeStateCopyWith<$Res> implements $HomeStateCopyWith<$Res> {
  factory _$HomeStateCopyWith(_HomeState value, $Res Function(_HomeState) _then) = __$HomeStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, List<PropertyModel> propertyList, AutoCompleteItem? selectedSearchProperty
});


@override $AutoCompleteItemCopyWith<$Res>? get selectedSearchProperty;

}
/// @nodoc
class __$HomeStateCopyWithImpl<$Res>
    implements _$HomeStateCopyWith<$Res> {
  __$HomeStateCopyWithImpl(this._self, this._then);

  final _HomeState _self;
  final $Res Function(_HomeState) _then;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? propertyList = null,Object? selectedSearchProperty = freezed,}) {
  return _then(_HomeState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,propertyList: null == propertyList ? _self._propertyList : propertyList // ignore: cast_nullable_to_non_nullable
as List<PropertyModel>,selectedSearchProperty: freezed == selectedSearchProperty ? _self.selectedSearchProperty : selectedSearchProperty // ignore: cast_nullable_to_non_nullable
as AutoCompleteItem?,
  ));
}

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AutoCompleteItemCopyWith<$Res>? get selectedSearchProperty {
    if (_self.selectedSearchProperty == null) {
    return null;
  }

  return $AutoCompleteItemCopyWith<$Res>(_self.selectedSearchProperty!, (value) {
    return _then(_self.copyWith(selectedSearchProperty: value));
  });
}
}

// dart format on
