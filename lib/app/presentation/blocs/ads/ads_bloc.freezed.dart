// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ads_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AdsEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AdsEvent()';
}


}

/// @nodoc
class $AdsEventCopyWith<$Res>  {
$AdsEventCopyWith(AdsEvent _, $Res Function(AdsEvent) __);
}


/// Adds pattern-matching-related methods to [AdsEvent].
extension AdsEventPatterns on AdsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LoadFirstPage value)?  loadFirstPage,TResult Function( _LoadMorePages value)?  loadMorePages,TResult Function( _Like value)?  like,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoadFirstPage() when loadFirstPage != null:
return loadFirstPage(_that);case _LoadMorePages() when loadMorePages != null:
return loadMorePages(_that);case _Like() when like != null:
return like(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LoadFirstPage value)  loadFirstPage,required TResult Function( _LoadMorePages value)  loadMorePages,required TResult Function( _Like value)  like,}){
final _that = this;
switch (_that) {
case _LoadFirstPage():
return loadFirstPage(_that);case _LoadMorePages():
return loadMorePages(_that);case _Like():
return like(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LoadFirstPage value)?  loadFirstPage,TResult? Function( _LoadMorePages value)?  loadMorePages,TResult? Function( _Like value)?  like,}){
final _that = this;
switch (_that) {
case _LoadFirstPage() when loadFirstPage != null:
return loadFirstPage(_that);case _LoadMorePages() when loadMorePages != null:
return loadMorePages(_that);case _Like() when like != null:
return like(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Filter? filter,  bool searchMode)?  loadFirstPage,TResult Function( int page,  Filter? filter,  bool searchMode)?  loadMorePages,TResult Function( String adId)?  like,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoadFirstPage() when loadFirstPage != null:
return loadFirstPage(_that.filter,_that.searchMode);case _LoadMorePages() when loadMorePages != null:
return loadMorePages(_that.page,_that.filter,_that.searchMode);case _Like() when like != null:
return like(_that.adId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Filter? filter,  bool searchMode)  loadFirstPage,required TResult Function( int page,  Filter? filter,  bool searchMode)  loadMorePages,required TResult Function( String adId)  like,}) {final _that = this;
switch (_that) {
case _LoadFirstPage():
return loadFirstPage(_that.filter,_that.searchMode);case _LoadMorePages():
return loadMorePages(_that.page,_that.filter,_that.searchMode);case _Like():
return like(_that.adId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Filter? filter,  bool searchMode)?  loadFirstPage,TResult? Function( int page,  Filter? filter,  bool searchMode)?  loadMorePages,TResult? Function( String adId)?  like,}) {final _that = this;
switch (_that) {
case _LoadFirstPage() when loadFirstPage != null:
return loadFirstPage(_that.filter,_that.searchMode);case _LoadMorePages() when loadMorePages != null:
return loadMorePages(_that.page,_that.filter,_that.searchMode);case _Like() when like != null:
return like(_that.adId);case _:
  return null;

}
}

}

/// @nodoc


class _LoadFirstPage implements AdsEvent {
  const _LoadFirstPage({this.filter, this.searchMode = false});
  

 final  Filter? filter;
@JsonKey() final  bool searchMode;

/// Create a copy of AdsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadFirstPageCopyWith<_LoadFirstPage> get copyWith => __$LoadFirstPageCopyWithImpl<_LoadFirstPage>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadFirstPage&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.searchMode, searchMode) || other.searchMode == searchMode));
}


@override
int get hashCode => Object.hash(runtimeType,filter,searchMode);

@override
String toString() {
  return 'AdsEvent.loadFirstPage(filter: $filter, searchMode: $searchMode)';
}


}

/// @nodoc
abstract mixin class _$LoadFirstPageCopyWith<$Res> implements $AdsEventCopyWith<$Res> {
  factory _$LoadFirstPageCopyWith(_LoadFirstPage value, $Res Function(_LoadFirstPage) _then) = __$LoadFirstPageCopyWithImpl;
@useResult
$Res call({
 Filter? filter, bool searchMode
});




}
/// @nodoc
class __$LoadFirstPageCopyWithImpl<$Res>
    implements _$LoadFirstPageCopyWith<$Res> {
  __$LoadFirstPageCopyWithImpl(this._self, this._then);

  final _LoadFirstPage _self;
  final $Res Function(_LoadFirstPage) _then;

/// Create a copy of AdsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? filter = freezed,Object? searchMode = null,}) {
  return _then(_LoadFirstPage(
filter: freezed == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as Filter?,searchMode: null == searchMode ? _self.searchMode : searchMode // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _LoadMorePages implements AdsEvent {
  const _LoadMorePages({required this.page, this.filter, this.searchMode = false});
  

 final  int page;
 final  Filter? filter;
@JsonKey() final  bool searchMode;

/// Create a copy of AdsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadMorePagesCopyWith<_LoadMorePages> get copyWith => __$LoadMorePagesCopyWithImpl<_LoadMorePages>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadMorePages&&(identical(other.page, page) || other.page == page)&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.searchMode, searchMode) || other.searchMode == searchMode));
}


@override
int get hashCode => Object.hash(runtimeType,page,filter,searchMode);

@override
String toString() {
  return 'AdsEvent.loadMorePages(page: $page, filter: $filter, searchMode: $searchMode)';
}


}

/// @nodoc
abstract mixin class _$LoadMorePagesCopyWith<$Res> implements $AdsEventCopyWith<$Res> {
  factory _$LoadMorePagesCopyWith(_LoadMorePages value, $Res Function(_LoadMorePages) _then) = __$LoadMorePagesCopyWithImpl;
@useResult
$Res call({
 int page, Filter? filter, bool searchMode
});




}
/// @nodoc
class __$LoadMorePagesCopyWithImpl<$Res>
    implements _$LoadMorePagesCopyWith<$Res> {
  __$LoadMorePagesCopyWithImpl(this._self, this._then);

  final _LoadMorePages _self;
  final $Res Function(_LoadMorePages) _then;

/// Create a copy of AdsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? page = null,Object? filter = freezed,Object? searchMode = null,}) {
  return _then(_LoadMorePages(
page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,filter: freezed == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as Filter?,searchMode: null == searchMode ? _self.searchMode : searchMode // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _Like implements AdsEvent {
  const _Like({required this.adId});
  

 final  String adId;

/// Create a copy of AdsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LikeCopyWith<_Like> get copyWith => __$LikeCopyWithImpl<_Like>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Like&&(identical(other.adId, adId) || other.adId == adId));
}


@override
int get hashCode => Object.hash(runtimeType,adId);

@override
String toString() {
  return 'AdsEvent.like(adId: $adId)';
}


}

/// @nodoc
abstract mixin class _$LikeCopyWith<$Res> implements $AdsEventCopyWith<$Res> {
  factory _$LikeCopyWith(_Like value, $Res Function(_Like) _then) = __$LikeCopyWithImpl;
@useResult
$Res call({
 String adId
});




}
/// @nodoc
class __$LikeCopyWithImpl<$Res>
    implements _$LikeCopyWith<$Res> {
  __$LikeCopyWithImpl(this._self, this._then);

  final _Like _self;
  final $Res Function(_Like) _then;

/// Create a copy of AdsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? adId = null,}) {
  return _then(_Like(
adId: null == adId ? _self.adId : adId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$AdsState {

 AdsStatus get status; List<VehicleAd> get ads; Set<String> get favIds; int get currentPage; bool get searchMode; AdsFailure? get failure;
/// Create a copy of AdsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdsStateCopyWith<AdsState> get copyWith => _$AdsStateCopyWithImpl<AdsState>(this as AdsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdsState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.ads, ads)&&const DeepCollectionEquality().equals(other.favIds, favIds)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.searchMode, searchMode) || other.searchMode == searchMode)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(ads),const DeepCollectionEquality().hash(favIds),currentPage,searchMode,failure);

@override
String toString() {
  return 'AdsState(status: $status, ads: $ads, favIds: $favIds, currentPage: $currentPage, searchMode: $searchMode, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $AdsStateCopyWith<$Res>  {
  factory $AdsStateCopyWith(AdsState value, $Res Function(AdsState) _then) = _$AdsStateCopyWithImpl;
@useResult
$Res call({
 AdsStatus status, List<VehicleAd> ads, Set<String> favIds, int currentPage, bool searchMode, AdsFailure? failure
});


$AdsFailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$AdsStateCopyWithImpl<$Res>
    implements $AdsStateCopyWith<$Res> {
  _$AdsStateCopyWithImpl(this._self, this._then);

  final AdsState _self;
  final $Res Function(AdsState) _then;

/// Create a copy of AdsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? ads = null,Object? favIds = null,Object? currentPage = null,Object? searchMode = null,Object? failure = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AdsStatus,ads: null == ads ? _self.ads : ads // ignore: cast_nullable_to_non_nullable
as List<VehicleAd>,favIds: null == favIds ? _self.favIds : favIds // ignore: cast_nullable_to_non_nullable
as Set<String>,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,searchMode: null == searchMode ? _self.searchMode : searchMode // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as AdsFailure?,
  ));
}
/// Create a copy of AdsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AdsFailureCopyWith<$Res>? get failure {
    if (_self.failure == null) {
    return null;
  }

  return $AdsFailureCopyWith<$Res>(_self.failure!, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}


/// Adds pattern-matching-related methods to [AdsState].
extension AdsStatePatterns on AdsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdsState value)  $default,){
final _that = this;
switch (_that) {
case _AdsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdsState value)?  $default,){
final _that = this;
switch (_that) {
case _AdsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AdsStatus status,  List<VehicleAd> ads,  Set<String> favIds,  int currentPage,  bool searchMode,  AdsFailure? failure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdsState() when $default != null:
return $default(_that.status,_that.ads,_that.favIds,_that.currentPage,_that.searchMode,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AdsStatus status,  List<VehicleAd> ads,  Set<String> favIds,  int currentPage,  bool searchMode,  AdsFailure? failure)  $default,) {final _that = this;
switch (_that) {
case _AdsState():
return $default(_that.status,_that.ads,_that.favIds,_that.currentPage,_that.searchMode,_that.failure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AdsStatus status,  List<VehicleAd> ads,  Set<String> favIds,  int currentPage,  bool searchMode,  AdsFailure? failure)?  $default,) {final _that = this;
switch (_that) {
case _AdsState() when $default != null:
return $default(_that.status,_that.ads,_that.favIds,_that.currentPage,_that.searchMode,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _AdsState implements AdsState {
  const _AdsState({this.status = AdsStatus.initial, final  List<VehicleAd> ads = const [], final  Set<String> favIds = const {}, this.currentPage = 1, this.searchMode = false, this.failure}): _ads = ads,_favIds = favIds;
  

@override@JsonKey() final  AdsStatus status;
 final  List<VehicleAd> _ads;
@override@JsonKey() List<VehicleAd> get ads {
  if (_ads is EqualUnmodifiableListView) return _ads;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ads);
}

 final  Set<String> _favIds;
@override@JsonKey() Set<String> get favIds {
  if (_favIds is EqualUnmodifiableSetView) return _favIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_favIds);
}

@override@JsonKey() final  int currentPage;
@override@JsonKey() final  bool searchMode;
@override final  AdsFailure? failure;

/// Create a copy of AdsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdsStateCopyWith<_AdsState> get copyWith => __$AdsStateCopyWithImpl<_AdsState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdsState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._ads, _ads)&&const DeepCollectionEquality().equals(other._favIds, _favIds)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.searchMode, searchMode) || other.searchMode == searchMode)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_ads),const DeepCollectionEquality().hash(_favIds),currentPage,searchMode,failure);

@override
String toString() {
  return 'AdsState(status: $status, ads: $ads, favIds: $favIds, currentPage: $currentPage, searchMode: $searchMode, failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$AdsStateCopyWith<$Res> implements $AdsStateCopyWith<$Res> {
  factory _$AdsStateCopyWith(_AdsState value, $Res Function(_AdsState) _then) = __$AdsStateCopyWithImpl;
@override @useResult
$Res call({
 AdsStatus status, List<VehicleAd> ads, Set<String> favIds, int currentPage, bool searchMode, AdsFailure? failure
});


@override $AdsFailureCopyWith<$Res>? get failure;

}
/// @nodoc
class __$AdsStateCopyWithImpl<$Res>
    implements _$AdsStateCopyWith<$Res> {
  __$AdsStateCopyWithImpl(this._self, this._then);

  final _AdsState _self;
  final $Res Function(_AdsState) _then;

/// Create a copy of AdsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? ads = null,Object? favIds = null,Object? currentPage = null,Object? searchMode = null,Object? failure = freezed,}) {
  return _then(_AdsState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AdsStatus,ads: null == ads ? _self._ads : ads // ignore: cast_nullable_to_non_nullable
as List<VehicleAd>,favIds: null == favIds ? _self._favIds : favIds // ignore: cast_nullable_to_non_nullable
as Set<String>,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,searchMode: null == searchMode ? _self.searchMode : searchMode // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as AdsFailure?,
  ));
}

/// Create a copy of AdsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AdsFailureCopyWith<$Res>? get failure {
    if (_self.failure == null) {
    return null;
  }

  return $AdsFailureCopyWith<$Res>(_self.failure!, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

// dart format on
