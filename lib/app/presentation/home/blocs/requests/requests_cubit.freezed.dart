// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'requests_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RequestsState {

 List<PublishItem> get requests; int get page; bool get isLoading; dynamic get hasError; PublishFailure? get failure;
/// Create a copy of RequestsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RequestsStateCopyWith<RequestsState> get copyWith => _$RequestsStateCopyWithImpl<RequestsState>(this as RequestsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RequestsState&&const DeepCollectionEquality().equals(other.requests, requests)&&(identical(other.page, page) || other.page == page)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other.hasError, hasError)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(requests),page,isLoading,const DeepCollectionEquality().hash(hasError),failure);

@override
String toString() {
  return 'RequestsState(requests: $requests, page: $page, isLoading: $isLoading, hasError: $hasError, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $RequestsStateCopyWith<$Res>  {
  factory $RequestsStateCopyWith(RequestsState value, $Res Function(RequestsState) _then) = _$RequestsStateCopyWithImpl;
@useResult
$Res call({
 List<PublishItem> requests, int page, bool isLoading, dynamic hasError, PublishFailure? failure
});


$PublishFailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$RequestsStateCopyWithImpl<$Res>
    implements $RequestsStateCopyWith<$Res> {
  _$RequestsStateCopyWithImpl(this._self, this._then);

  final RequestsState _self;
  final $Res Function(RequestsState) _then;

/// Create a copy of RequestsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? requests = null,Object? page = null,Object? isLoading = null,Object? hasError = freezed,Object? failure = freezed,}) {
  return _then(_self.copyWith(
requests: null == requests ? _self.requests : requests // ignore: cast_nullable_to_non_nullable
as List<PublishItem>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,hasError: freezed == hasError ? _self.hasError : hasError // ignore: cast_nullable_to_non_nullable
as dynamic,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as PublishFailure?,
  ));
}
/// Create a copy of RequestsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PublishFailureCopyWith<$Res>? get failure {
    if (_self.failure == null) {
    return null;
  }

  return $PublishFailureCopyWith<$Res>(_self.failure!, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}


/// Adds pattern-matching-related methods to [RequestsState].
extension RequestsStatePatterns on RequestsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RequestsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RequestsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RequestsState value)  $default,){
final _that = this;
switch (_that) {
case _RequestsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RequestsState value)?  $default,){
final _that = this;
switch (_that) {
case _RequestsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<PublishItem> requests,  int page,  bool isLoading,  dynamic hasError,  PublishFailure? failure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RequestsState() when $default != null:
return $default(_that.requests,_that.page,_that.isLoading,_that.hasError,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<PublishItem> requests,  int page,  bool isLoading,  dynamic hasError,  PublishFailure? failure)  $default,) {final _that = this;
switch (_that) {
case _RequestsState():
return $default(_that.requests,_that.page,_that.isLoading,_that.hasError,_that.failure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<PublishItem> requests,  int page,  bool isLoading,  dynamic hasError,  PublishFailure? failure)?  $default,) {final _that = this;
switch (_that) {
case _RequestsState() when $default != null:
return $default(_that.requests,_that.page,_that.isLoading,_that.hasError,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _RequestsState implements RequestsState {
  const _RequestsState({required final  List<PublishItem> requests, this.page = 1, this.isLoading = false, this.hasError = false, this.failure}): _requests = requests;
  

 final  List<PublishItem> _requests;
@override List<PublishItem> get requests {
  if (_requests is EqualUnmodifiableListView) return _requests;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_requests);
}

@override@JsonKey() final  int page;
@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  dynamic hasError;
@override final  PublishFailure? failure;

/// Create a copy of RequestsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RequestsStateCopyWith<_RequestsState> get copyWith => __$RequestsStateCopyWithImpl<_RequestsState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RequestsState&&const DeepCollectionEquality().equals(other._requests, _requests)&&(identical(other.page, page) || other.page == page)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other.hasError, hasError)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_requests),page,isLoading,const DeepCollectionEquality().hash(hasError),failure);

@override
String toString() {
  return 'RequestsState(requests: $requests, page: $page, isLoading: $isLoading, hasError: $hasError, failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$RequestsStateCopyWith<$Res> implements $RequestsStateCopyWith<$Res> {
  factory _$RequestsStateCopyWith(_RequestsState value, $Res Function(_RequestsState) _then) = __$RequestsStateCopyWithImpl;
@override @useResult
$Res call({
 List<PublishItem> requests, int page, bool isLoading, dynamic hasError, PublishFailure? failure
});


@override $PublishFailureCopyWith<$Res>? get failure;

}
/// @nodoc
class __$RequestsStateCopyWithImpl<$Res>
    implements _$RequestsStateCopyWith<$Res> {
  __$RequestsStateCopyWithImpl(this._self, this._then);

  final _RequestsState _self;
  final $Res Function(_RequestsState) _then;

/// Create a copy of RequestsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? requests = null,Object? page = null,Object? isLoading = null,Object? hasError = freezed,Object? failure = freezed,}) {
  return _then(_RequestsState(
requests: null == requests ? _self._requests : requests // ignore: cast_nullable_to_non_nullable
as List<PublishItem>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,hasError: freezed == hasError ? _self.hasError : hasError // ignore: cast_nullable_to_non_nullable
as dynamic,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as PublishFailure?,
  ));
}

/// Create a copy of RequestsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PublishFailureCopyWith<$Res>? get failure {
    if (_self.failure == null) {
    return null;
  }

  return $PublishFailureCopyWith<$Res>(_self.failure!, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

// dart format on
