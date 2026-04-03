// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'coupons_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CouponsState {

 bool get isLoading; List<Coupon> get coupons; String? get error;
/// Create a copy of CouponsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CouponsStateCopyWith<CouponsState> get copyWith => _$CouponsStateCopyWithImpl<CouponsState>(this as CouponsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CouponsState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other.coupons, coupons)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(coupons),error);

@override
String toString() {
  return 'CouponsState(isLoading: $isLoading, coupons: $coupons, error: $error)';
}


}

/// @nodoc
abstract mixin class $CouponsStateCopyWith<$Res>  {
  factory $CouponsStateCopyWith(CouponsState value, $Res Function(CouponsState) _then) = _$CouponsStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, List<Coupon> coupons, String? error
});




}
/// @nodoc
class _$CouponsStateCopyWithImpl<$Res>
    implements $CouponsStateCopyWith<$Res> {
  _$CouponsStateCopyWithImpl(this._self, this._then);

  final CouponsState _self;
  final $Res Function(CouponsState) _then;

/// Create a copy of CouponsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? coupons = null,Object? error = freezed,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,coupons: null == coupons ? _self.coupons : coupons // ignore: cast_nullable_to_non_nullable
as List<Coupon>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CouponsState].
extension CouponsStatePatterns on CouponsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CouponsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CouponsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CouponsState value)  $default,){
final _that = this;
switch (_that) {
case _CouponsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CouponsState value)?  $default,){
final _that = this;
switch (_that) {
case _CouponsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  List<Coupon> coupons,  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CouponsState() when $default != null:
return $default(_that.isLoading,_that.coupons,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  List<Coupon> coupons,  String? error)  $default,) {final _that = this;
switch (_that) {
case _CouponsState():
return $default(_that.isLoading,_that.coupons,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  List<Coupon> coupons,  String? error)?  $default,) {final _that = this;
switch (_that) {
case _CouponsState() when $default != null:
return $default(_that.isLoading,_that.coupons,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _CouponsState implements CouponsState {
  const _CouponsState({this.isLoading = false, final  List<Coupon> coupons = const [], this.error}): _coupons = coupons;
  

@override@JsonKey() final  bool isLoading;
 final  List<Coupon> _coupons;
@override@JsonKey() List<Coupon> get coupons {
  if (_coupons is EqualUnmodifiableListView) return _coupons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_coupons);
}

@override final  String? error;

/// Create a copy of CouponsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CouponsStateCopyWith<_CouponsState> get copyWith => __$CouponsStateCopyWithImpl<_CouponsState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CouponsState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other._coupons, _coupons)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(_coupons),error);

@override
String toString() {
  return 'CouponsState(isLoading: $isLoading, coupons: $coupons, error: $error)';
}


}

/// @nodoc
abstract mixin class _$CouponsStateCopyWith<$Res> implements $CouponsStateCopyWith<$Res> {
  factory _$CouponsStateCopyWith(_CouponsState value, $Res Function(_CouponsState) _then) = __$CouponsStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, List<Coupon> coupons, String? error
});




}
/// @nodoc
class __$CouponsStateCopyWithImpl<$Res>
    implements _$CouponsStateCopyWith<$Res> {
  __$CouponsStateCopyWithImpl(this._self, this._then);

  final _CouponsState _self;
  final $Res Function(_CouponsState) _then;

/// Create a copy of CouponsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? coupons = null,Object? error = freezed,}) {
  return _then(_CouponsState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,coupons: null == coupons ? _self._coupons : coupons // ignore: cast_nullable_to_non_nullable
as List<Coupon>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
