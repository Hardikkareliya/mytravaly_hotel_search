// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'property_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PropertyModel {

 String get propertyName; int get propertyStar;@PropertyImageConverter() PropertyImageModel? get propertyImage; String get propertyCode; String get propertyType; String get propertyUrl; PropertyAddressModel? get propertyAddress; PriceModel? get staticPrice; PriceModel? get propertyMaxPrice;
/// Create a copy of PropertyModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PropertyModelCopyWith<PropertyModel> get copyWith => _$PropertyModelCopyWithImpl<PropertyModel>(this as PropertyModel, _$identity);

  /// Serializes this PropertyModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PropertyModel&&(identical(other.propertyName, propertyName) || other.propertyName == propertyName)&&(identical(other.propertyStar, propertyStar) || other.propertyStar == propertyStar)&&(identical(other.propertyImage, propertyImage) || other.propertyImage == propertyImage)&&(identical(other.propertyCode, propertyCode) || other.propertyCode == propertyCode)&&(identical(other.propertyType, propertyType) || other.propertyType == propertyType)&&(identical(other.propertyUrl, propertyUrl) || other.propertyUrl == propertyUrl)&&(identical(other.propertyAddress, propertyAddress) || other.propertyAddress == propertyAddress)&&(identical(other.staticPrice, staticPrice) || other.staticPrice == staticPrice)&&(identical(other.propertyMaxPrice, propertyMaxPrice) || other.propertyMaxPrice == propertyMaxPrice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,propertyName,propertyStar,propertyImage,propertyCode,propertyType,propertyUrl,propertyAddress,staticPrice,propertyMaxPrice);

@override
String toString() {
  return 'PropertyModel(propertyName: $propertyName, propertyStar: $propertyStar, propertyImage: $propertyImage, propertyCode: $propertyCode, propertyType: $propertyType, propertyUrl: $propertyUrl, propertyAddress: $propertyAddress, staticPrice: $staticPrice, propertyMaxPrice: $propertyMaxPrice)';
}


}

/// @nodoc
abstract mixin class $PropertyModelCopyWith<$Res>  {
  factory $PropertyModelCopyWith(PropertyModel value, $Res Function(PropertyModel) _then) = _$PropertyModelCopyWithImpl;
@useResult
$Res call({
 String propertyName, int propertyStar,@PropertyImageConverter() PropertyImageModel? propertyImage, String propertyCode, String propertyType, String propertyUrl, PropertyAddressModel? propertyAddress, PriceModel? staticPrice, PriceModel? propertyMaxPrice
});


$PropertyImageModelCopyWith<$Res>? get propertyImage;$PropertyAddressModelCopyWith<$Res>? get propertyAddress;$PriceModelCopyWith<$Res>? get staticPrice;$PriceModelCopyWith<$Res>? get propertyMaxPrice;

}
/// @nodoc
class _$PropertyModelCopyWithImpl<$Res>
    implements $PropertyModelCopyWith<$Res> {
  _$PropertyModelCopyWithImpl(this._self, this._then);

  final PropertyModel _self;
  final $Res Function(PropertyModel) _then;

/// Create a copy of PropertyModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? propertyName = null,Object? propertyStar = null,Object? propertyImage = freezed,Object? propertyCode = null,Object? propertyType = null,Object? propertyUrl = null,Object? propertyAddress = freezed,Object? staticPrice = freezed,Object? propertyMaxPrice = freezed,}) {
  return _then(_self.copyWith(
propertyName: null == propertyName ? _self.propertyName : propertyName // ignore: cast_nullable_to_non_nullable
as String,propertyStar: null == propertyStar ? _self.propertyStar : propertyStar // ignore: cast_nullable_to_non_nullable
as int,propertyImage: freezed == propertyImage ? _self.propertyImage : propertyImage // ignore: cast_nullable_to_non_nullable
as PropertyImageModel?,propertyCode: null == propertyCode ? _self.propertyCode : propertyCode // ignore: cast_nullable_to_non_nullable
as String,propertyType: null == propertyType ? _self.propertyType : propertyType // ignore: cast_nullable_to_non_nullable
as String,propertyUrl: null == propertyUrl ? _self.propertyUrl : propertyUrl // ignore: cast_nullable_to_non_nullable
as String,propertyAddress: freezed == propertyAddress ? _self.propertyAddress : propertyAddress // ignore: cast_nullable_to_non_nullable
as PropertyAddressModel?,staticPrice: freezed == staticPrice ? _self.staticPrice : staticPrice // ignore: cast_nullable_to_non_nullable
as PriceModel?,propertyMaxPrice: freezed == propertyMaxPrice ? _self.propertyMaxPrice : propertyMaxPrice // ignore: cast_nullable_to_non_nullable
as PriceModel?,
  ));
}
/// Create a copy of PropertyModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PropertyImageModelCopyWith<$Res>? get propertyImage {
    if (_self.propertyImage == null) {
    return null;
  }

  return $PropertyImageModelCopyWith<$Res>(_self.propertyImage!, (value) {
    return _then(_self.copyWith(propertyImage: value));
  });
}/// Create a copy of PropertyModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PropertyAddressModelCopyWith<$Res>? get propertyAddress {
    if (_self.propertyAddress == null) {
    return null;
  }

  return $PropertyAddressModelCopyWith<$Res>(_self.propertyAddress!, (value) {
    return _then(_self.copyWith(propertyAddress: value));
  });
}/// Create a copy of PropertyModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PriceModelCopyWith<$Res>? get staticPrice {
    if (_self.staticPrice == null) {
    return null;
  }

  return $PriceModelCopyWith<$Res>(_self.staticPrice!, (value) {
    return _then(_self.copyWith(staticPrice: value));
  });
}/// Create a copy of PropertyModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PriceModelCopyWith<$Res>? get propertyMaxPrice {
    if (_self.propertyMaxPrice == null) {
    return null;
  }

  return $PriceModelCopyWith<$Res>(_self.propertyMaxPrice!, (value) {
    return _then(_self.copyWith(propertyMaxPrice: value));
  });
}
}


/// Adds pattern-matching-related methods to [PropertyModel].
extension PropertyModelPatterns on PropertyModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PropertyModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PropertyModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PropertyModel value)  $default,){
final _that = this;
switch (_that) {
case _PropertyModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PropertyModel value)?  $default,){
final _that = this;
switch (_that) {
case _PropertyModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String propertyName,  int propertyStar, @PropertyImageConverter()  PropertyImageModel? propertyImage,  String propertyCode,  String propertyType,  String propertyUrl,  PropertyAddressModel? propertyAddress,  PriceModel? staticPrice,  PriceModel? propertyMaxPrice)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PropertyModel() when $default != null:
return $default(_that.propertyName,_that.propertyStar,_that.propertyImage,_that.propertyCode,_that.propertyType,_that.propertyUrl,_that.propertyAddress,_that.staticPrice,_that.propertyMaxPrice);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String propertyName,  int propertyStar, @PropertyImageConverter()  PropertyImageModel? propertyImage,  String propertyCode,  String propertyType,  String propertyUrl,  PropertyAddressModel? propertyAddress,  PriceModel? staticPrice,  PriceModel? propertyMaxPrice)  $default,) {final _that = this;
switch (_that) {
case _PropertyModel():
return $default(_that.propertyName,_that.propertyStar,_that.propertyImage,_that.propertyCode,_that.propertyType,_that.propertyUrl,_that.propertyAddress,_that.staticPrice,_that.propertyMaxPrice);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String propertyName,  int propertyStar, @PropertyImageConverter()  PropertyImageModel? propertyImage,  String propertyCode,  String propertyType,  String propertyUrl,  PropertyAddressModel? propertyAddress,  PriceModel? staticPrice,  PriceModel? propertyMaxPrice)?  $default,) {final _that = this;
switch (_that) {
case _PropertyModel() when $default != null:
return $default(_that.propertyName,_that.propertyStar,_that.propertyImage,_that.propertyCode,_that.propertyType,_that.propertyUrl,_that.propertyAddress,_that.staticPrice,_that.propertyMaxPrice);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PropertyModel implements PropertyModel {
  const _PropertyModel({this.propertyName = '', this.propertyStar = 0, @PropertyImageConverter() this.propertyImage, this.propertyCode = '', this.propertyType = '', this.propertyUrl = '', this.propertyAddress, this.staticPrice, this.propertyMaxPrice});
  factory _PropertyModel.fromJson(Map<String, dynamic> json) => _$PropertyModelFromJson(json);

@override@JsonKey() final  String propertyName;
@override@JsonKey() final  int propertyStar;
@override@PropertyImageConverter() final  PropertyImageModel? propertyImage;
@override@JsonKey() final  String propertyCode;
@override@JsonKey() final  String propertyType;
@override@JsonKey() final  String propertyUrl;
@override final  PropertyAddressModel? propertyAddress;
@override final  PriceModel? staticPrice;
@override final  PriceModel? propertyMaxPrice;

/// Create a copy of PropertyModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PropertyModelCopyWith<_PropertyModel> get copyWith => __$PropertyModelCopyWithImpl<_PropertyModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PropertyModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PropertyModel&&(identical(other.propertyName, propertyName) || other.propertyName == propertyName)&&(identical(other.propertyStar, propertyStar) || other.propertyStar == propertyStar)&&(identical(other.propertyImage, propertyImage) || other.propertyImage == propertyImage)&&(identical(other.propertyCode, propertyCode) || other.propertyCode == propertyCode)&&(identical(other.propertyType, propertyType) || other.propertyType == propertyType)&&(identical(other.propertyUrl, propertyUrl) || other.propertyUrl == propertyUrl)&&(identical(other.propertyAddress, propertyAddress) || other.propertyAddress == propertyAddress)&&(identical(other.staticPrice, staticPrice) || other.staticPrice == staticPrice)&&(identical(other.propertyMaxPrice, propertyMaxPrice) || other.propertyMaxPrice == propertyMaxPrice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,propertyName,propertyStar,propertyImage,propertyCode,propertyType,propertyUrl,propertyAddress,staticPrice,propertyMaxPrice);

@override
String toString() {
  return 'PropertyModel(propertyName: $propertyName, propertyStar: $propertyStar, propertyImage: $propertyImage, propertyCode: $propertyCode, propertyType: $propertyType, propertyUrl: $propertyUrl, propertyAddress: $propertyAddress, staticPrice: $staticPrice, propertyMaxPrice: $propertyMaxPrice)';
}


}

/// @nodoc
abstract mixin class _$PropertyModelCopyWith<$Res> implements $PropertyModelCopyWith<$Res> {
  factory _$PropertyModelCopyWith(_PropertyModel value, $Res Function(_PropertyModel) _then) = __$PropertyModelCopyWithImpl;
@override @useResult
$Res call({
 String propertyName, int propertyStar,@PropertyImageConverter() PropertyImageModel? propertyImage, String propertyCode, String propertyType, String propertyUrl, PropertyAddressModel? propertyAddress, PriceModel? staticPrice, PriceModel? propertyMaxPrice
});


@override $PropertyImageModelCopyWith<$Res>? get propertyImage;@override $PropertyAddressModelCopyWith<$Res>? get propertyAddress;@override $PriceModelCopyWith<$Res>? get staticPrice;@override $PriceModelCopyWith<$Res>? get propertyMaxPrice;

}
/// @nodoc
class __$PropertyModelCopyWithImpl<$Res>
    implements _$PropertyModelCopyWith<$Res> {
  __$PropertyModelCopyWithImpl(this._self, this._then);

  final _PropertyModel _self;
  final $Res Function(_PropertyModel) _then;

/// Create a copy of PropertyModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? propertyName = null,Object? propertyStar = null,Object? propertyImage = freezed,Object? propertyCode = null,Object? propertyType = null,Object? propertyUrl = null,Object? propertyAddress = freezed,Object? staticPrice = freezed,Object? propertyMaxPrice = freezed,}) {
  return _then(_PropertyModel(
propertyName: null == propertyName ? _self.propertyName : propertyName // ignore: cast_nullable_to_non_nullable
as String,propertyStar: null == propertyStar ? _self.propertyStar : propertyStar // ignore: cast_nullable_to_non_nullable
as int,propertyImage: freezed == propertyImage ? _self.propertyImage : propertyImage // ignore: cast_nullable_to_non_nullable
as PropertyImageModel?,propertyCode: null == propertyCode ? _self.propertyCode : propertyCode // ignore: cast_nullable_to_non_nullable
as String,propertyType: null == propertyType ? _self.propertyType : propertyType // ignore: cast_nullable_to_non_nullable
as String,propertyUrl: null == propertyUrl ? _self.propertyUrl : propertyUrl // ignore: cast_nullable_to_non_nullable
as String,propertyAddress: freezed == propertyAddress ? _self.propertyAddress : propertyAddress // ignore: cast_nullable_to_non_nullable
as PropertyAddressModel?,staticPrice: freezed == staticPrice ? _self.staticPrice : staticPrice // ignore: cast_nullable_to_non_nullable
as PriceModel?,propertyMaxPrice: freezed == propertyMaxPrice ? _self.propertyMaxPrice : propertyMaxPrice // ignore: cast_nullable_to_non_nullable
as PriceModel?,
  ));
}

/// Create a copy of PropertyModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PropertyImageModelCopyWith<$Res>? get propertyImage {
    if (_self.propertyImage == null) {
    return null;
  }

  return $PropertyImageModelCopyWith<$Res>(_self.propertyImage!, (value) {
    return _then(_self.copyWith(propertyImage: value));
  });
}/// Create a copy of PropertyModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PropertyAddressModelCopyWith<$Res>? get propertyAddress {
    if (_self.propertyAddress == null) {
    return null;
  }

  return $PropertyAddressModelCopyWith<$Res>(_self.propertyAddress!, (value) {
    return _then(_self.copyWith(propertyAddress: value));
  });
}/// Create a copy of PropertyModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PriceModelCopyWith<$Res>? get staticPrice {
    if (_self.staticPrice == null) {
    return null;
  }

  return $PriceModelCopyWith<$Res>(_self.staticPrice!, (value) {
    return _then(_self.copyWith(staticPrice: value));
  });
}/// Create a copy of PropertyModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PriceModelCopyWith<$Res>? get propertyMaxPrice {
    if (_self.propertyMaxPrice == null) {
    return null;
  }

  return $PriceModelCopyWith<$Res>(_self.propertyMaxPrice!, (value) {
    return _then(_self.copyWith(propertyMaxPrice: value));
  });
}
}


/// @nodoc
mixin _$PropertyAddressModel {

 String get street; String get city; String get state; String get country; String get zipcode;
/// Create a copy of PropertyAddressModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PropertyAddressModelCopyWith<PropertyAddressModel> get copyWith => _$PropertyAddressModelCopyWithImpl<PropertyAddressModel>(this as PropertyAddressModel, _$identity);

  /// Serializes this PropertyAddressModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PropertyAddressModel&&(identical(other.street, street) || other.street == street)&&(identical(other.city, city) || other.city == city)&&(identical(other.state, state) || other.state == state)&&(identical(other.country, country) || other.country == country)&&(identical(other.zipcode, zipcode) || other.zipcode == zipcode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,street,city,state,country,zipcode);

@override
String toString() {
  return 'PropertyAddressModel(street: $street, city: $city, state: $state, country: $country, zipcode: $zipcode)';
}


}

/// @nodoc
abstract mixin class $PropertyAddressModelCopyWith<$Res>  {
  factory $PropertyAddressModelCopyWith(PropertyAddressModel value, $Res Function(PropertyAddressModel) _then) = _$PropertyAddressModelCopyWithImpl;
@useResult
$Res call({
 String street, String city, String state, String country, String zipcode
});




}
/// @nodoc
class _$PropertyAddressModelCopyWithImpl<$Res>
    implements $PropertyAddressModelCopyWith<$Res> {
  _$PropertyAddressModelCopyWithImpl(this._self, this._then);

  final PropertyAddressModel _self;
  final $Res Function(PropertyAddressModel) _then;

/// Create a copy of PropertyAddressModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? street = null,Object? city = null,Object? state = null,Object? country = null,Object? zipcode = null,}) {
  return _then(_self.copyWith(
street: null == street ? _self.street : street // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,zipcode: null == zipcode ? _self.zipcode : zipcode // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PropertyAddressModel].
extension PropertyAddressModelPatterns on PropertyAddressModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PropertyAddressModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PropertyAddressModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PropertyAddressModel value)  $default,){
final _that = this;
switch (_that) {
case _PropertyAddressModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PropertyAddressModel value)?  $default,){
final _that = this;
switch (_that) {
case _PropertyAddressModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String street,  String city,  String state,  String country,  String zipcode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PropertyAddressModel() when $default != null:
return $default(_that.street,_that.city,_that.state,_that.country,_that.zipcode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String street,  String city,  String state,  String country,  String zipcode)  $default,) {final _that = this;
switch (_that) {
case _PropertyAddressModel():
return $default(_that.street,_that.city,_that.state,_that.country,_that.zipcode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String street,  String city,  String state,  String country,  String zipcode)?  $default,) {final _that = this;
switch (_that) {
case _PropertyAddressModel() when $default != null:
return $default(_that.street,_that.city,_that.state,_that.country,_that.zipcode);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PropertyAddressModel implements PropertyAddressModel {
  const _PropertyAddressModel({this.street = '', this.city = '', this.state = '', this.country = '', this.zipcode = ''});
  factory _PropertyAddressModel.fromJson(Map<String, dynamic> json) => _$PropertyAddressModelFromJson(json);

@override@JsonKey() final  String street;
@override@JsonKey() final  String city;
@override@JsonKey() final  String state;
@override@JsonKey() final  String country;
@override@JsonKey() final  String zipcode;

/// Create a copy of PropertyAddressModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PropertyAddressModelCopyWith<_PropertyAddressModel> get copyWith => __$PropertyAddressModelCopyWithImpl<_PropertyAddressModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PropertyAddressModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PropertyAddressModel&&(identical(other.street, street) || other.street == street)&&(identical(other.city, city) || other.city == city)&&(identical(other.state, state) || other.state == state)&&(identical(other.country, country) || other.country == country)&&(identical(other.zipcode, zipcode) || other.zipcode == zipcode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,street,city,state,country,zipcode);

@override
String toString() {
  return 'PropertyAddressModel(street: $street, city: $city, state: $state, country: $country, zipcode: $zipcode)';
}


}

/// @nodoc
abstract mixin class _$PropertyAddressModelCopyWith<$Res> implements $PropertyAddressModelCopyWith<$Res> {
  factory _$PropertyAddressModelCopyWith(_PropertyAddressModel value, $Res Function(_PropertyAddressModel) _then) = __$PropertyAddressModelCopyWithImpl;
@override @useResult
$Res call({
 String street, String city, String state, String country, String zipcode
});




}
/// @nodoc
class __$PropertyAddressModelCopyWithImpl<$Res>
    implements _$PropertyAddressModelCopyWith<$Res> {
  __$PropertyAddressModelCopyWithImpl(this._self, this._then);

  final _PropertyAddressModel _self;
  final $Res Function(_PropertyAddressModel) _then;

/// Create a copy of PropertyAddressModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? street = null,Object? city = null,Object? state = null,Object? country = null,Object? zipcode = null,}) {
  return _then(_PropertyAddressModel(
street: null == street ? _self.street : street // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,zipcode: null == zipcode ? _self.zipcode : zipcode // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$PriceModel {

 int get amount; String get displayAmount; String get currencyAmount; String get currencySymbol;
/// Create a copy of PriceModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PriceModelCopyWith<PriceModel> get copyWith => _$PriceModelCopyWithImpl<PriceModel>(this as PriceModel, _$identity);

  /// Serializes this PriceModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PriceModel&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.displayAmount, displayAmount) || other.displayAmount == displayAmount)&&(identical(other.currencyAmount, currencyAmount) || other.currencyAmount == currencyAmount)&&(identical(other.currencySymbol, currencySymbol) || other.currencySymbol == currencySymbol));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,displayAmount,currencyAmount,currencySymbol);

@override
String toString() {
  return 'PriceModel(amount: $amount, displayAmount: $displayAmount, currencyAmount: $currencyAmount, currencySymbol: $currencySymbol)';
}


}

/// @nodoc
abstract mixin class $PriceModelCopyWith<$Res>  {
  factory $PriceModelCopyWith(PriceModel value, $Res Function(PriceModel) _then) = _$PriceModelCopyWithImpl;
@useResult
$Res call({
 int amount, String displayAmount, String currencyAmount, String currencySymbol
});




}
/// @nodoc
class _$PriceModelCopyWithImpl<$Res>
    implements $PriceModelCopyWith<$Res> {
  _$PriceModelCopyWithImpl(this._self, this._then);

  final PriceModel _self;
  final $Res Function(PriceModel) _then;

/// Create a copy of PriceModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? amount = null,Object? displayAmount = null,Object? currencyAmount = null,Object? currencySymbol = null,}) {
  return _then(_self.copyWith(
amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,displayAmount: null == displayAmount ? _self.displayAmount : displayAmount // ignore: cast_nullable_to_non_nullable
as String,currencyAmount: null == currencyAmount ? _self.currencyAmount : currencyAmount // ignore: cast_nullable_to_non_nullable
as String,currencySymbol: null == currencySymbol ? _self.currencySymbol : currencySymbol // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PriceModel].
extension PriceModelPatterns on PriceModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PriceModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PriceModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PriceModel value)  $default,){
final _that = this;
switch (_that) {
case _PriceModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PriceModel value)?  $default,){
final _that = this;
switch (_that) {
case _PriceModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int amount,  String displayAmount,  String currencyAmount,  String currencySymbol)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PriceModel() when $default != null:
return $default(_that.amount,_that.displayAmount,_that.currencyAmount,_that.currencySymbol);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int amount,  String displayAmount,  String currencyAmount,  String currencySymbol)  $default,) {final _that = this;
switch (_that) {
case _PriceModel():
return $default(_that.amount,_that.displayAmount,_that.currencyAmount,_that.currencySymbol);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int amount,  String displayAmount,  String currencyAmount,  String currencySymbol)?  $default,) {final _that = this;
switch (_that) {
case _PriceModel() when $default != null:
return $default(_that.amount,_that.displayAmount,_that.currencyAmount,_that.currencySymbol);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PriceModel implements PriceModel {
  const _PriceModel({this.amount = 0, this.displayAmount = '', this.currencyAmount = '', this.currencySymbol = ''});
  factory _PriceModel.fromJson(Map<String, dynamic> json) => _$PriceModelFromJson(json);

@override@JsonKey() final  int amount;
@override@JsonKey() final  String displayAmount;
@override@JsonKey() final  String currencyAmount;
@override@JsonKey() final  String currencySymbol;

/// Create a copy of PriceModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PriceModelCopyWith<_PriceModel> get copyWith => __$PriceModelCopyWithImpl<_PriceModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PriceModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PriceModel&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.displayAmount, displayAmount) || other.displayAmount == displayAmount)&&(identical(other.currencyAmount, currencyAmount) || other.currencyAmount == currencyAmount)&&(identical(other.currencySymbol, currencySymbol) || other.currencySymbol == currencySymbol));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,displayAmount,currencyAmount,currencySymbol);

@override
String toString() {
  return 'PriceModel(amount: $amount, displayAmount: $displayAmount, currencyAmount: $currencyAmount, currencySymbol: $currencySymbol)';
}


}

/// @nodoc
abstract mixin class _$PriceModelCopyWith<$Res> implements $PriceModelCopyWith<$Res> {
  factory _$PriceModelCopyWith(_PriceModel value, $Res Function(_PriceModel) _then) = __$PriceModelCopyWithImpl;
@override @useResult
$Res call({
 int amount, String displayAmount, String currencyAmount, String currencySymbol
});




}
/// @nodoc
class __$PriceModelCopyWithImpl<$Res>
    implements _$PriceModelCopyWith<$Res> {
  __$PriceModelCopyWithImpl(this._self, this._then);

  final _PriceModel _self;
  final $Res Function(_PriceModel) _then;

/// Create a copy of PriceModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? amount = null,Object? displayAmount = null,Object? currencyAmount = null,Object? currencySymbol = null,}) {
  return _then(_PriceModel(
amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,displayAmount: null == displayAmount ? _self.displayAmount : displayAmount // ignore: cast_nullable_to_non_nullable
as String,currencyAmount: null == currencyAmount ? _self.currencyAmount : currencyAmount // ignore: cast_nullable_to_non_nullable
as String,currencySymbol: null == currencySymbol ? _self.currencySymbol : currencySymbol // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$PropertyImageModel {

 String get fullUrl; String get location; String get imageName;
/// Create a copy of PropertyImageModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PropertyImageModelCopyWith<PropertyImageModel> get copyWith => _$PropertyImageModelCopyWithImpl<PropertyImageModel>(this as PropertyImageModel, _$identity);

  /// Serializes this PropertyImageModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PropertyImageModel&&(identical(other.fullUrl, fullUrl) || other.fullUrl == fullUrl)&&(identical(other.location, location) || other.location == location)&&(identical(other.imageName, imageName) || other.imageName == imageName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,fullUrl,location,imageName);

@override
String toString() {
  return 'PropertyImageModel(fullUrl: $fullUrl, location: $location, imageName: $imageName)';
}


}

/// @nodoc
abstract mixin class $PropertyImageModelCopyWith<$Res>  {
  factory $PropertyImageModelCopyWith(PropertyImageModel value, $Res Function(PropertyImageModel) _then) = _$PropertyImageModelCopyWithImpl;
@useResult
$Res call({
 String fullUrl, String location, String imageName
});




}
/// @nodoc
class _$PropertyImageModelCopyWithImpl<$Res>
    implements $PropertyImageModelCopyWith<$Res> {
  _$PropertyImageModelCopyWithImpl(this._self, this._then);

  final PropertyImageModel _self;
  final $Res Function(PropertyImageModel) _then;

/// Create a copy of PropertyImageModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fullUrl = null,Object? location = null,Object? imageName = null,}) {
  return _then(_self.copyWith(
fullUrl: null == fullUrl ? _self.fullUrl : fullUrl // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,imageName: null == imageName ? _self.imageName : imageName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PropertyImageModel].
extension PropertyImageModelPatterns on PropertyImageModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PropertyImageModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PropertyImageModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PropertyImageModel value)  $default,){
final _that = this;
switch (_that) {
case _PropertyImageModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PropertyImageModel value)?  $default,){
final _that = this;
switch (_that) {
case _PropertyImageModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String fullUrl,  String location,  String imageName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PropertyImageModel() when $default != null:
return $default(_that.fullUrl,_that.location,_that.imageName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String fullUrl,  String location,  String imageName)  $default,) {final _that = this;
switch (_that) {
case _PropertyImageModel():
return $default(_that.fullUrl,_that.location,_that.imageName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String fullUrl,  String location,  String imageName)?  $default,) {final _that = this;
switch (_that) {
case _PropertyImageModel() when $default != null:
return $default(_that.fullUrl,_that.location,_that.imageName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PropertyImageModel implements PropertyImageModel {
  const _PropertyImageModel({this.fullUrl = '', this.location = '', this.imageName = ''});
  factory _PropertyImageModel.fromJson(Map<String, dynamic> json) => _$PropertyImageModelFromJson(json);

@override@JsonKey() final  String fullUrl;
@override@JsonKey() final  String location;
@override@JsonKey() final  String imageName;

/// Create a copy of PropertyImageModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PropertyImageModelCopyWith<_PropertyImageModel> get copyWith => __$PropertyImageModelCopyWithImpl<_PropertyImageModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PropertyImageModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PropertyImageModel&&(identical(other.fullUrl, fullUrl) || other.fullUrl == fullUrl)&&(identical(other.location, location) || other.location == location)&&(identical(other.imageName, imageName) || other.imageName == imageName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,fullUrl,location,imageName);

@override
String toString() {
  return 'PropertyImageModel(fullUrl: $fullUrl, location: $location, imageName: $imageName)';
}


}

/// @nodoc
abstract mixin class _$PropertyImageModelCopyWith<$Res> implements $PropertyImageModelCopyWith<$Res> {
  factory _$PropertyImageModelCopyWith(_PropertyImageModel value, $Res Function(_PropertyImageModel) _then) = __$PropertyImageModelCopyWithImpl;
@override @useResult
$Res call({
 String fullUrl, String location, String imageName
});




}
/// @nodoc
class __$PropertyImageModelCopyWithImpl<$Res>
    implements _$PropertyImageModelCopyWith<$Res> {
  __$PropertyImageModelCopyWithImpl(this._self, this._then);

  final _PropertyImageModel _self;
  final $Res Function(_PropertyImageModel) _then;

/// Create a copy of PropertyImageModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fullUrl = null,Object? location = null,Object? imageName = null,}) {
  return _then(_PropertyImageModel(
fullUrl: null == fullUrl ? _self.fullUrl : fullUrl // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,imageName: null == imageName ? _self.imageName : imageName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
