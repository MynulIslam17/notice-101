// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notice_board_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoticeBoardState {

/// Newest first (A-14). Read flags include optimistic changes.
 List<Notice> get notices; NoticeFilter get filter;/// Category filter chip (bonus O-01); null shows every category. Combines
/// with [filter].
 NoticeCategory? get category;/// Cards currently opened in place.
 Set<String> get expandedIds;/// Notices whose optimistic "read" is not confirmed yet. Guards against
/// double taps and is re-applied over refreshed data.
 Set<String> get pendingIds;/// Notices whose optimistic "unread" (swipe, O-02) is not confirmed yet.
/// Re-applied over refreshed data like [pendingIds].
 Set<String> get pendingUnreadIds;/// A "Mark all read" request is in flight.
 bool get markAllInFlight;/// Notices opened under the Unread filter stay visible until the filter
/// changes or the list refreshes, so they never vanish while being read
/// (D-13).
 Set<String> get keepVisibleIds;
/// Create a copy of NoticeBoardState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeBoardStateCopyWith<NoticeBoardState> get copyWith => _$NoticeBoardStateCopyWithImpl<NoticeBoardState>(this as NoticeBoardState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NoticeBoardState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeBoardState&&const DeepCollectionEquality().equals(other.notices, _this.notices)&&(identical(other.filter, _this.filter) || other.filter == _this.filter)&&(identical(other.category, _this.category) || other.category == _this.category)&&const DeepCollectionEquality().equals(other.expandedIds, _this.expandedIds)&&const DeepCollectionEquality().equals(other.pendingIds, _this.pendingIds)&&const DeepCollectionEquality().equals(other.pendingUnreadIds, _this.pendingUnreadIds)&&(identical(other.markAllInFlight, _this.markAllInFlight) || other.markAllInFlight == _this.markAllInFlight)&&const DeepCollectionEquality().equals(other.keepVisibleIds, _this.keepVisibleIds));
}


@override
int get hashCode {
  final _this = this as NoticeBoardState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.notices),_this.filter,_this.category,const DeepCollectionEquality().hash(_this.expandedIds),const DeepCollectionEquality().hash(_this.pendingIds),const DeepCollectionEquality().hash(_this.pendingUnreadIds),_this.markAllInFlight,const DeepCollectionEquality().hash(_this.keepVisibleIds));
}

@override
String toString() {
  final _this = this as NoticeBoardState;
  return 'NoticeBoardState(notices: ${_this.notices}, filter: ${_this.filter}, category: ${_this.category}, expandedIds: ${_this.expandedIds}, pendingIds: ${_this.pendingIds}, pendingUnreadIds: ${_this.pendingUnreadIds}, markAllInFlight: ${_this.markAllInFlight}, keepVisibleIds: ${_this.keepVisibleIds})';
}


}

/// @nodoc
abstract mixin class $NoticeBoardStateCopyWith<$Res>  {
  factory $NoticeBoardStateCopyWith(NoticeBoardState value, $Res Function(NoticeBoardState) _then) = _$NoticeBoardStateCopyWithImpl;
@useResult
$Res call({
 List<Notice> notices, NoticeFilter filter, NoticeCategory? category, Set<String> expandedIds, Set<String> pendingIds, Set<String> pendingUnreadIds, bool markAllInFlight, Set<String> keepVisibleIds
});




}
/// @nodoc
class _$NoticeBoardStateCopyWithImpl<$Res>
    implements $NoticeBoardStateCopyWith<$Res> {
  _$NoticeBoardStateCopyWithImpl(this._self, this._then);

  final NoticeBoardState _self;
  final $Res Function(NoticeBoardState) _then;

/// Create a copy of NoticeBoardState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? notices = null,Object? filter = null,Object? category = freezed,Object? expandedIds = null,Object? pendingIds = null,Object? pendingUnreadIds = null,Object? markAllInFlight = null,Object? keepVisibleIds = null,}) {
  return _then(NoticeBoardState(
notices: null == notices ? _self.notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as NoticeFilter,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as NoticeCategory?,expandedIds: null == expandedIds ? _self.expandedIds : expandedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,pendingIds: null == pendingIds ? _self.pendingIds : pendingIds // ignore: cast_nullable_to_non_nullable
as Set<String>,pendingUnreadIds: null == pendingUnreadIds ? _self.pendingUnreadIds : pendingUnreadIds // ignore: cast_nullable_to_non_nullable
as Set<String>,markAllInFlight: null == markAllInFlight ? _self.markAllInFlight : markAllInFlight // ignore: cast_nullable_to_non_nullable
as bool,keepVisibleIds: null == keepVisibleIds ? _self.keepVisibleIds : keepVisibleIds // ignore: cast_nullable_to_non_nullable
as Set<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticeBoardState].
extension NoticeBoardStatePatterns on NoticeBoardState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticeBoardState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticeBoardState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticeBoardState value)  $default,){
final _that = this;
switch (_that) {
case _NoticeBoardState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticeBoardState value)?  $default,){
final _that = this;
switch (_that) {
case _NoticeBoardState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Notice> notices,  NoticeFilter filter,  NoticeCategory? category,  Set<String> expandedIds,  Set<String> pendingIds,  Set<String> pendingUnreadIds,  bool markAllInFlight,  Set<String> keepVisibleIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticeBoardState() when $default != null:
return $default(_that.notices,_that.filter,_that.category,_that.expandedIds,_that.pendingIds,_that.pendingUnreadIds,_that.markAllInFlight,_that.keepVisibleIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Notice> notices,  NoticeFilter filter,  NoticeCategory? category,  Set<String> expandedIds,  Set<String> pendingIds,  Set<String> pendingUnreadIds,  bool markAllInFlight,  Set<String> keepVisibleIds)  $default,) {final _that = this;
switch (_that) {
case _NoticeBoardState():
return $default(_that.notices,_that.filter,_that.category,_that.expandedIds,_that.pendingIds,_that.pendingUnreadIds,_that.markAllInFlight,_that.keepVisibleIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Notice> notices,  NoticeFilter filter,  NoticeCategory? category,  Set<String> expandedIds,  Set<String> pendingIds,  Set<String> pendingUnreadIds,  bool markAllInFlight,  Set<String> keepVisibleIds)?  $default,) {final _that = this;
switch (_that) {
case _NoticeBoardState() when $default != null:
return $default(_that.notices,_that.filter,_that.category,_that.expandedIds,_that.pendingIds,_that.pendingUnreadIds,_that.markAllInFlight,_that.keepVisibleIds);case _:
  return null;

}
}

}

/// @nodoc


class _NoticeBoardState extends NoticeBoardState {
  const _NoticeBoardState({required  List<Notice> notices, this.filter = NoticeFilter.all, this.category,  Set<String> expandedIds = const <String>{},  Set<String> pendingIds = const <String>{},  Set<String> pendingUnreadIds = const <String>{}, this.markAllInFlight = false,  Set<String> keepVisibleIds = const <String>{}}): _notices = notices,_expandedIds = expandedIds,_pendingIds = pendingIds,_pendingUnreadIds = pendingUnreadIds,_keepVisibleIds = keepVisibleIds,super._();
  

/// Newest first (A-14). Read flags include optimistic changes.
 final  List<Notice> _notices;
/// Newest first (A-14). Read flags include optimistic changes.
@override List<Notice> get notices {
  if (_notices is EqualUnmodifiableListView) return _notices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notices);
}

@override@JsonKey() final  NoticeFilter filter;
/// Category filter chip (bonus O-01); null shows every category. Combines
/// with [filter].
@override final  NoticeCategory? category;
/// Cards currently opened in place.
 final  Set<String> _expandedIds;
/// Cards currently opened in place.
@override@JsonKey() Set<String> get expandedIds {
  if (_expandedIds is EqualUnmodifiableSetView) return _expandedIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_expandedIds);
}

/// Notices whose optimistic "read" is not confirmed yet. Guards against
/// double taps and is re-applied over refreshed data.
 final  Set<String> _pendingIds;
/// Notices whose optimistic "read" is not confirmed yet. Guards against
/// double taps and is re-applied over refreshed data.
@override@JsonKey() Set<String> get pendingIds {
  if (_pendingIds is EqualUnmodifiableSetView) return _pendingIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_pendingIds);
}

/// Notices whose optimistic "unread" (swipe, O-02) is not confirmed yet.
/// Re-applied over refreshed data like [pendingIds].
 final  Set<String> _pendingUnreadIds;
/// Notices whose optimistic "unread" (swipe, O-02) is not confirmed yet.
/// Re-applied over refreshed data like [pendingIds].
@override@JsonKey() Set<String> get pendingUnreadIds {
  if (_pendingUnreadIds is EqualUnmodifiableSetView) return _pendingUnreadIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_pendingUnreadIds);
}

/// A "Mark all read" request is in flight.
@override@JsonKey() final  bool markAllInFlight;
/// Notices opened under the Unread filter stay visible until the filter
/// changes or the list refreshes, so they never vanish while being read
/// (D-13).
 final  Set<String> _keepVisibleIds;
/// Notices opened under the Unread filter stay visible until the filter
/// changes or the list refreshes, so they never vanish while being read
/// (D-13).
@override@JsonKey() Set<String> get keepVisibleIds {
  if (_keepVisibleIds is EqualUnmodifiableSetView) return _keepVisibleIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_keepVisibleIds);
}


/// Create a copy of NoticeBoardState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticeBoardStateCopyWith<_NoticeBoardState> get copyWith => __$NoticeBoardStateCopyWithImpl<_NoticeBoardState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticeBoardState&&const DeepCollectionEquality().equals(other.notices, _notices)&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.category, category) || other.category == category)&&const DeepCollectionEquality().equals(other.expandedIds, _expandedIds)&&const DeepCollectionEquality().equals(other.pendingIds, _pendingIds)&&const DeepCollectionEquality().equals(other.pendingUnreadIds, _pendingUnreadIds)&&(identical(other.markAllInFlight, markAllInFlight) || other.markAllInFlight == markAllInFlight)&&const DeepCollectionEquality().equals(other.keepVisibleIds, _keepVisibleIds));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_notices),filter,category,const DeepCollectionEquality().hash(_expandedIds),const DeepCollectionEquality().hash(_pendingIds),const DeepCollectionEquality().hash(_pendingUnreadIds),markAllInFlight,const DeepCollectionEquality().hash(_keepVisibleIds));
}

@override
String toString() {
    return 'NoticeBoardState(notices: $notices, filter: $filter, category: $category, expandedIds: $expandedIds, pendingIds: $pendingIds, pendingUnreadIds: $pendingUnreadIds, markAllInFlight: $markAllInFlight, keepVisibleIds: $keepVisibleIds)';
}


}

/// @nodoc
abstract mixin class _$NoticeBoardStateCopyWith<$Res> implements $NoticeBoardStateCopyWith<$Res> {
  factory _$NoticeBoardStateCopyWith(_NoticeBoardState value, $Res Function(_NoticeBoardState) _then) = __$NoticeBoardStateCopyWithImpl;
@override @useResult
$Res call({
 List<Notice> notices, NoticeFilter filter, NoticeCategory? category, Set<String> expandedIds, Set<String> pendingIds, Set<String> pendingUnreadIds, bool markAllInFlight, Set<String> keepVisibleIds
});




}
/// @nodoc
class __$NoticeBoardStateCopyWithImpl<$Res>
    implements _$NoticeBoardStateCopyWith<$Res> {
  __$NoticeBoardStateCopyWithImpl(this._self, this._then);

  final _NoticeBoardState _self;
  final $Res Function(_NoticeBoardState) _then;

/// Create a copy of NoticeBoardState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? notices = null,Object? filter = null,Object? category = freezed,Object? expandedIds = null,Object? pendingIds = null,Object? pendingUnreadIds = null,Object? markAllInFlight = null,Object? keepVisibleIds = null,}) {
  return _then(_NoticeBoardState(
notices: null == notices ? _self._notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as NoticeFilter,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as NoticeCategory?,expandedIds: null == expandedIds ? _self._expandedIds : expandedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,pendingIds: null == pendingIds ? _self._pendingIds : pendingIds // ignore: cast_nullable_to_non_nullable
as Set<String>,pendingUnreadIds: null == pendingUnreadIds ? _self._pendingUnreadIds : pendingUnreadIds // ignore: cast_nullable_to_non_nullable
as Set<String>,markAllInFlight: null == markAllInFlight ? _self.markAllInFlight : markAllInFlight // ignore: cast_nullable_to_non_nullable
as bool,keepVisibleIds: null == keepVisibleIds ? _self._keepVisibleIds : keepVisibleIds // ignore: cast_nullable_to_non_nullable
as Set<String>,
  ));
}


}

// dart format on
