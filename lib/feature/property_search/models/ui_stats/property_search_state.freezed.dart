// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'property_search_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PropertySearchState {

 bool get isLoading; List<PropertyModel> get searchPropertyResultList; List<String> get preOrderList; AutoCompleteItem? get selectedSearchProperty;
/// Create a copy of PropertySearchState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PropertySearchStateCopyWith<PropertySearchState> get copyWith => _$PropertySearchStateCopyWithImpl<PropertySearchState>(this as PropertySearchState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PropertySearchState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other.searchPropertyResultList, searchPropertyResultList)&&const DeepCollectionEquality().equals(other.preOrderList, preOrderList)&&(identical(other.selectedSearchProperty, selectedSearchProperty) || other.selectedSearchProperty == selectedSearchProperty));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(searchPropertyResultList),const DeepCollectionEquality().hash(preOrderList),selectedSearchProperty);

@override
String toString() {
  return 'PropertySearchState(isLoading: $isLoading, searchPropertyResultList: $searchPropertyResultList, preOrderList: $preOrderList, selectedSearchProperty: $selectedSearchProperty)';
}


}

/// @nodoc
abstract mixin class $PropertySearchStateCopyWith<$Res>  {
  factory $PropertySearchStateCopyWith(PropertySearchState value, $Res Function(PropertySearchState) _then) = _$PropertySearchStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, List<PropertyModel> searchPropertyResultList, List<String> preOrderList, AutoCompleteItem? selectedSearchProperty
});


$AutoCompleteItemCopyWith<$Res>? get selectedSearchProperty;

}
/// @nodoc
class _$PropertySearchStateCopyWithImpl<$Res>
    implements $PropertySearchStateCopyWith<$Res> {
  _$PropertySearchStateCopyWithImpl(this._self, this._then);

  final PropertySearchState _self;
  final $Res Function(PropertySearchState) _then;

/// Create a copy of PropertySearchState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? searchPropertyResultList = null,Object? preOrderList = null,Object? selectedSearchProperty = freezed,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,searchPropertyResultList: null == searchPropertyResultList ? _self.searchPropertyResultList : searchPropertyResultList // ignore: cast_nullable_to_non_nullable
as List<PropertyModel>,preOrderList: null == preOrderList ? _self.preOrderList : preOrderList // ignore: cast_nullable_to_non_nullable
as List<String>,selectedSearchProperty: freezed == selectedSearchProperty ? _self.selectedSearchProperty : selectedSearchProperty // ignore: cast_nullable_to_non_nullable
as AutoCompleteItem?,
  ));
}
/// Create a copy of PropertySearchState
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


/// Adds pattern-matching-related methods to [PropertySearchState].
extension PropertySearchStatePatterns on PropertySearchState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PropertySearchState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PropertySearchState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PropertySearchState value)  $default,){
final _that = this;
switch (_that) {
case _PropertySearchState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PropertySearchState value)?  $default,){
final _that = this;
switch (_that) {
case _PropertySearchState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  List<PropertyModel> searchPropertyResultList,  List<String> preOrderList,  AutoCompleteItem? selectedSearchProperty)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PropertySearchState() when $default != null:
return $default(_that.isLoading,_that.searchPropertyResultList,_that.preOrderList,_that.selectedSearchProperty);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  List<PropertyModel> searchPropertyResultList,  List<String> preOrderList,  AutoCompleteItem? selectedSearchProperty)  $default,) {final _that = this;
switch (_that) {
case _PropertySearchState():
return $default(_that.isLoading,_that.searchPropertyResultList,_that.preOrderList,_that.selectedSearchProperty);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  List<PropertyModel> searchPropertyResultList,  List<String> preOrderList,  AutoCompleteItem? selectedSearchProperty)?  $default,) {final _that = this;
switch (_that) {
case _PropertySearchState() when $default != null:
return $default(_that.isLoading,_that.searchPropertyResultList,_that.preOrderList,_that.selectedSearchProperty);case _:
  return null;

}
}

}

/// @nodoc


class _PropertySearchState implements PropertySearchState {
  const _PropertySearchState({this.isLoading = false, final  List<PropertyModel> searchPropertyResultList = const [], final  List<String> preOrderList = const [], this.selectedSearchProperty}): _searchPropertyResultList = searchPropertyResultList,_preOrderList = preOrderList;
  

@override@JsonKey() final  bool isLoading;
 final  List<PropertyModel> _searchPropertyResultList;
@override@JsonKey() List<PropertyModel> get searchPropertyResultList {
  if (_searchPropertyResultList is EqualUnmodifiableListView) return _searchPropertyResultList;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_searchPropertyResultList);
}

 final  List<String> _preOrderList;
@override@JsonKey() List<String> get preOrderList {
  if (_preOrderList is EqualUnmodifiableListView) return _preOrderList;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_preOrderList);
}

@override final  AutoCompleteItem? selectedSearchProperty;

/// Create a copy of PropertySearchState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PropertySearchStateCopyWith<_PropertySearchState> get copyWith => __$PropertySearchStateCopyWithImpl<_PropertySearchState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PropertySearchState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other._searchPropertyResultList, _searchPropertyResultList)&&const DeepCollectionEquality().equals(other._preOrderList, _preOrderList)&&(identical(other.selectedSearchProperty, selectedSearchProperty) || other.selectedSearchProperty == selectedSearchProperty));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(_searchPropertyResultList),const DeepCollectionEquality().hash(_preOrderList),selectedSearchProperty);

@override
String toString() {
  return 'PropertySearchState(isLoading: $isLoading, searchPropertyResultList: $searchPropertyResultList, preOrderList: $preOrderList, selectedSearchProperty: $selectedSearchProperty)';
}


}

/// @nodoc
abstract mixin class _$PropertySearchStateCopyWith<$Res> implements $PropertySearchStateCopyWith<$Res> {
  factory _$PropertySearchStateCopyWith(_PropertySearchState value, $Res Function(_PropertySearchState) _then) = __$PropertySearchStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, List<PropertyModel> searchPropertyResultList, List<String> preOrderList, AutoCompleteItem? selectedSearchProperty
});


@override $AutoCompleteItemCopyWith<$Res>? get selectedSearchProperty;

}
/// @nodoc
class __$PropertySearchStateCopyWithImpl<$Res>
    implements _$PropertySearchStateCopyWith<$Res> {
  __$PropertySearchStateCopyWithImpl(this._self, this._then);

  final _PropertySearchState _self;
  final $Res Function(_PropertySearchState) _then;

/// Create a copy of PropertySearchState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? searchPropertyResultList = null,Object? preOrderList = null,Object? selectedSearchProperty = freezed,}) {
  return _then(_PropertySearchState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,searchPropertyResultList: null == searchPropertyResultList ? _self._searchPropertyResultList : searchPropertyResultList // ignore: cast_nullable_to_non_nullable
as List<PropertyModel>,preOrderList: null == preOrderList ? _self._preOrderList : preOrderList // ignore: cast_nullable_to_non_nullable
as List<String>,selectedSearchProperty: freezed == selectedSearchProperty ? _self.selectedSearchProperty : selectedSearchProperty // ignore: cast_nullable_to_non_nullable
as AutoCompleteItem?,
  ));
}

/// Create a copy of PropertySearchState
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
