// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'publish_failures.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PublishFailure {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PublishFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PublishFailure()';
}


}

/// @nodoc
class $PublishFailureCopyWith<$Res>  {
$PublishFailureCopyWith(PublishFailure _, $Res Function(PublishFailure) __);
}


/// Adds pattern-matching-related methods to [PublishFailure].
extension PublishFailurePatterns on PublishFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _NoMoreContent value)?  noMoreContent,TResult Function( _NoInternetConnection value)?  noInternetConnection,TResult Function( _ServerError value)?  serverError,TResult Function( _UnexpectedError value)?  unexpectedError,TResult Function( _RequestClosed value)?  requestClosed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoMoreContent() when noMoreContent != null:
return noMoreContent(_that);case _NoInternetConnection() when noInternetConnection != null:
return noInternetConnection(_that);case _ServerError() when serverError != null:
return serverError(_that);case _UnexpectedError() when unexpectedError != null:
return unexpectedError(_that);case _RequestClosed() when requestClosed != null:
return requestClosed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _NoMoreContent value)  noMoreContent,required TResult Function( _NoInternetConnection value)  noInternetConnection,required TResult Function( _ServerError value)  serverError,required TResult Function( _UnexpectedError value)  unexpectedError,required TResult Function( _RequestClosed value)  requestClosed,}){
final _that = this;
switch (_that) {
case _NoMoreContent():
return noMoreContent(_that);case _NoInternetConnection():
return noInternetConnection(_that);case _ServerError():
return serverError(_that);case _UnexpectedError():
return unexpectedError(_that);case _RequestClosed():
return requestClosed(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _NoMoreContent value)?  noMoreContent,TResult? Function( _NoInternetConnection value)?  noInternetConnection,TResult? Function( _ServerError value)?  serverError,TResult? Function( _UnexpectedError value)?  unexpectedError,TResult? Function( _RequestClosed value)?  requestClosed,}){
final _that = this;
switch (_that) {
case _NoMoreContent() when noMoreContent != null:
return noMoreContent(_that);case _NoInternetConnection() when noInternetConnection != null:
return noInternetConnection(_that);case _ServerError() when serverError != null:
return serverError(_that);case _UnexpectedError() when unexpectedError != null:
return unexpectedError(_that);case _RequestClosed() when requestClosed != null:
return requestClosed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  noMoreContent,TResult Function()?  noInternetConnection,TResult Function()?  serverError,TResult Function()?  unexpectedError,TResult Function()?  requestClosed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoMoreContent() when noMoreContent != null:
return noMoreContent();case _NoInternetConnection() when noInternetConnection != null:
return noInternetConnection();case _ServerError() when serverError != null:
return serverError();case _UnexpectedError() when unexpectedError != null:
return unexpectedError();case _RequestClosed() when requestClosed != null:
return requestClosed();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  noMoreContent,required TResult Function()  noInternetConnection,required TResult Function()  serverError,required TResult Function()  unexpectedError,required TResult Function()  requestClosed,}) {final _that = this;
switch (_that) {
case _NoMoreContent():
return noMoreContent();case _NoInternetConnection():
return noInternetConnection();case _ServerError():
return serverError();case _UnexpectedError():
return unexpectedError();case _RequestClosed():
return requestClosed();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  noMoreContent,TResult? Function()?  noInternetConnection,TResult? Function()?  serverError,TResult? Function()?  unexpectedError,TResult? Function()?  requestClosed,}) {final _that = this;
switch (_that) {
case _NoMoreContent() when noMoreContent != null:
return noMoreContent();case _NoInternetConnection() when noInternetConnection != null:
return noInternetConnection();case _ServerError() when serverError != null:
return serverError();case _UnexpectedError() when unexpectedError != null:
return unexpectedError();case _RequestClosed() when requestClosed != null:
return requestClosed();case _:
  return null;

}
}

}

/// @nodoc


class _NoMoreContent implements PublishFailure {
  const _NoMoreContent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoMoreContent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PublishFailure.noMoreContent()';
}


}




/// @nodoc


class _NoInternetConnection implements PublishFailure {
  const _NoInternetConnection();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoInternetConnection);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PublishFailure.noInternetConnection()';
}


}




/// @nodoc


class _ServerError implements PublishFailure {
  const _ServerError();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServerError);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PublishFailure.serverError()';
}


}




/// @nodoc


class _UnexpectedError implements PublishFailure {
  const _UnexpectedError();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UnexpectedError);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PublishFailure.unexpectedError()';
}


}




/// @nodoc


class _RequestClosed implements PublishFailure {
  const _RequestClosed();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RequestClosed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PublishFailure.requestClosed()';
}


}




// dart format on
