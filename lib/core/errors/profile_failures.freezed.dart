// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_failures.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProfileFailure {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileFailure()';
}


}

/// @nodoc
class $ProfileFailureCopyWith<$Res>  {
$ProfileFailureCopyWith(ProfileFailure _, $Res Function(ProfileFailure) __);
}


/// Adds pattern-matching-related methods to [ProfileFailure].
extension ProfileFailurePatterns on ProfileFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _NoInternetConnection value)?  noInternetConnection,TResult Function( _UnexpectedError value)?  unexpectedError,TResult Function( _NoProfileFound value)?  noProfileFound,TResult Function( _ServerError value)?  serverError,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoInternetConnection() when noInternetConnection != null:
return noInternetConnection(_that);case _UnexpectedError() when unexpectedError != null:
return unexpectedError(_that);case _NoProfileFound() when noProfileFound != null:
return noProfileFound(_that);case _ServerError() when serverError != null:
return serverError(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _NoInternetConnection value)  noInternetConnection,required TResult Function( _UnexpectedError value)  unexpectedError,required TResult Function( _NoProfileFound value)  noProfileFound,required TResult Function( _ServerError value)  serverError,}){
final _that = this;
switch (_that) {
case _NoInternetConnection():
return noInternetConnection(_that);case _UnexpectedError():
return unexpectedError(_that);case _NoProfileFound():
return noProfileFound(_that);case _ServerError():
return serverError(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _NoInternetConnection value)?  noInternetConnection,TResult? Function( _UnexpectedError value)?  unexpectedError,TResult? Function( _NoProfileFound value)?  noProfileFound,TResult? Function( _ServerError value)?  serverError,}){
final _that = this;
switch (_that) {
case _NoInternetConnection() when noInternetConnection != null:
return noInternetConnection(_that);case _UnexpectedError() when unexpectedError != null:
return unexpectedError(_that);case _NoProfileFound() when noProfileFound != null:
return noProfileFound(_that);case _ServerError() when serverError != null:
return serverError(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  noInternetConnection,TResult Function()?  unexpectedError,TResult Function()?  noProfileFound,TResult Function()?  serverError,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoInternetConnection() when noInternetConnection != null:
return noInternetConnection();case _UnexpectedError() when unexpectedError != null:
return unexpectedError();case _NoProfileFound() when noProfileFound != null:
return noProfileFound();case _ServerError() when serverError != null:
return serverError();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  noInternetConnection,required TResult Function()  unexpectedError,required TResult Function()  noProfileFound,required TResult Function()  serverError,}) {final _that = this;
switch (_that) {
case _NoInternetConnection():
return noInternetConnection();case _UnexpectedError():
return unexpectedError();case _NoProfileFound():
return noProfileFound();case _ServerError():
return serverError();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  noInternetConnection,TResult? Function()?  unexpectedError,TResult? Function()?  noProfileFound,TResult? Function()?  serverError,}) {final _that = this;
switch (_that) {
case _NoInternetConnection() when noInternetConnection != null:
return noInternetConnection();case _UnexpectedError() when unexpectedError != null:
return unexpectedError();case _NoProfileFound() when noProfileFound != null:
return noProfileFound();case _ServerError() when serverError != null:
return serverError();case _:
  return null;

}
}

}

/// @nodoc


class _NoInternetConnection implements ProfileFailure {
  const _NoInternetConnection();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoInternetConnection);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileFailure.noInternetConnection()';
}


}




/// @nodoc


class _UnexpectedError implements ProfileFailure {
  const _UnexpectedError();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UnexpectedError);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileFailure.unexpectedError()';
}


}




/// @nodoc


class _NoProfileFound implements ProfileFailure {
  const _NoProfileFound();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoProfileFound);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileFailure.noProfileFound()';
}


}




/// @nodoc


class _ServerError implements ProfileFailure {
  const _ServerError();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServerError);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileFailure.serverError()';
}


}




// dart format on
