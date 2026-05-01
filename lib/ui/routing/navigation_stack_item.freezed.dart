// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'navigation_stack_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NavigationStackItem {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NavigationStackItem);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NavigationStackItem()';
}


}

/// @nodoc
class $NavigationStackItemCopyWith<$Res>  {
$NavigationStackItemCopyWith(NavigationStackItem _, $Res Function(NavigationStackItem) __);
}


/// Adds pattern-matching-related methods to [NavigationStackItem].
extension NavigationStackItemPatterns on NavigationStackItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( NavigationStackItemSplashPage value)?  splash,TResult Function( NavigationStackItemErrorPage value)?  error,TResult Function( NavigationStackItemLoginPage value)?  login,TResult Function( NavigationStackItemTripListPage value)?  tripList,TResult Function( NavigationStackItemTripDetailPage value)?  tripDetail,TResult Function( NavigationStackItemProfilePage value)?  profile,TResult Function( NavigationStackItemSettingsPage value)?  settings,TResult Function( NavigationStackItemNotificationsPage value)?  notifications,required TResult orElse(),}){
final _that = this;
switch (_that) {
case NavigationStackItemSplashPage() when splash != null:
return splash(_that);case NavigationStackItemErrorPage() when error != null:
return error(_that);case NavigationStackItemLoginPage() when login != null:
return login(_that);case NavigationStackItemTripListPage() when tripList != null:
return tripList(_that);case NavigationStackItemTripDetailPage() when tripDetail != null:
return tripDetail(_that);case NavigationStackItemProfilePage() when profile != null:
return profile(_that);case NavigationStackItemSettingsPage() when settings != null:
return settings(_that);case NavigationStackItemNotificationsPage() when notifications != null:
return notifications(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( NavigationStackItemSplashPage value)  splash,required TResult Function( NavigationStackItemErrorPage value)  error,required TResult Function( NavigationStackItemLoginPage value)  login,required TResult Function( NavigationStackItemTripListPage value)  tripList,required TResult Function( NavigationStackItemTripDetailPage value)  tripDetail,required TResult Function( NavigationStackItemProfilePage value)  profile,required TResult Function( NavigationStackItemSettingsPage value)  settings,required TResult Function( NavigationStackItemNotificationsPage value)  notifications,}){
final _that = this;
switch (_that) {
case NavigationStackItemSplashPage():
return splash(_that);case NavigationStackItemErrorPage():
return error(_that);case NavigationStackItemLoginPage():
return login(_that);case NavigationStackItemTripListPage():
return tripList(_that);case NavigationStackItemTripDetailPage():
return tripDetail(_that);case NavigationStackItemProfilePage():
return profile(_that);case NavigationStackItemSettingsPage():
return settings(_that);case NavigationStackItemNotificationsPage():
return notifications(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( NavigationStackItemSplashPage value)?  splash,TResult? Function( NavigationStackItemErrorPage value)?  error,TResult? Function( NavigationStackItemLoginPage value)?  login,TResult? Function( NavigationStackItemTripListPage value)?  tripList,TResult? Function( NavigationStackItemTripDetailPage value)?  tripDetail,TResult? Function( NavigationStackItemProfilePage value)?  profile,TResult? Function( NavigationStackItemSettingsPage value)?  settings,TResult? Function( NavigationStackItemNotificationsPage value)?  notifications,}){
final _that = this;
switch (_that) {
case NavigationStackItemSplashPage() when splash != null:
return splash(_that);case NavigationStackItemErrorPage() when error != null:
return error(_that);case NavigationStackItemLoginPage() when login != null:
return login(_that);case NavigationStackItemTripListPage() when tripList != null:
return tripList(_that);case NavigationStackItemTripDetailPage() when tripDetail != null:
return tripDetail(_that);case NavigationStackItemProfilePage() when profile != null:
return profile(_that);case NavigationStackItemSettingsPage() when settings != null:
return settings(_that);case NavigationStackItemNotificationsPage() when notifications != null:
return notifications(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  splash,TResult Function()?  error,TResult Function()?  login,TResult Function()?  tripList,TResult Function( TripData trip)?  tripDetail,TResult Function()?  profile,TResult Function()?  settings,TResult Function()?  notifications,required TResult orElse(),}) {final _that = this;
switch (_that) {
case NavigationStackItemSplashPage() when splash != null:
return splash();case NavigationStackItemErrorPage() when error != null:
return error();case NavigationStackItemLoginPage() when login != null:
return login();case NavigationStackItemTripListPage() when tripList != null:
return tripList();case NavigationStackItemTripDetailPage() when tripDetail != null:
return tripDetail(_that.trip);case NavigationStackItemProfilePage() when profile != null:
return profile();case NavigationStackItemSettingsPage() when settings != null:
return settings();case NavigationStackItemNotificationsPage() when notifications != null:
return notifications();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  splash,required TResult Function()  error,required TResult Function()  login,required TResult Function()  tripList,required TResult Function( TripData trip)  tripDetail,required TResult Function()  profile,required TResult Function()  settings,required TResult Function()  notifications,}) {final _that = this;
switch (_that) {
case NavigationStackItemSplashPage():
return splash();case NavigationStackItemErrorPage():
return error();case NavigationStackItemLoginPage():
return login();case NavigationStackItemTripListPage():
return tripList();case NavigationStackItemTripDetailPage():
return tripDetail(_that.trip);case NavigationStackItemProfilePage():
return profile();case NavigationStackItemSettingsPage():
return settings();case NavigationStackItemNotificationsPage():
return notifications();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  splash,TResult? Function()?  error,TResult? Function()?  login,TResult? Function()?  tripList,TResult? Function( TripData trip)?  tripDetail,TResult? Function()?  profile,TResult? Function()?  settings,TResult? Function()?  notifications,}) {final _that = this;
switch (_that) {
case NavigationStackItemSplashPage() when splash != null:
return splash();case NavigationStackItemErrorPage() when error != null:
return error();case NavigationStackItemLoginPage() when login != null:
return login();case NavigationStackItemTripListPage() when tripList != null:
return tripList();case NavigationStackItemTripDetailPage() when tripDetail != null:
return tripDetail(_that.trip);case NavigationStackItemProfilePage() when profile != null:
return profile();case NavigationStackItemSettingsPage() when settings != null:
return settings();case NavigationStackItemNotificationsPage() when notifications != null:
return notifications();case _:
  return null;

}
}

}

/// @nodoc


class NavigationStackItemSplashPage implements NavigationStackItem {
  const NavigationStackItemSplashPage();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NavigationStackItemSplashPage);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NavigationStackItem.splash()';
}


}




/// @nodoc


class NavigationStackItemErrorPage implements NavigationStackItem {
  const NavigationStackItemErrorPage();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NavigationStackItemErrorPage);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NavigationStackItem.error()';
}


}




/// @nodoc


class NavigationStackItemLoginPage implements NavigationStackItem {
  const NavigationStackItemLoginPage();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NavigationStackItemLoginPage);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NavigationStackItem.login()';
}


}




/// @nodoc


class NavigationStackItemTripListPage implements NavigationStackItem {
  const NavigationStackItemTripListPage();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NavigationStackItemTripListPage);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NavigationStackItem.tripList()';
}


}




/// @nodoc


class NavigationStackItemTripDetailPage implements NavigationStackItem {
  const NavigationStackItemTripDetailPage({required this.trip});
  

 final  TripData trip;

/// Create a copy of NavigationStackItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NavigationStackItemTripDetailPageCopyWith<NavigationStackItemTripDetailPage> get copyWith => _$NavigationStackItemTripDetailPageCopyWithImpl<NavigationStackItemTripDetailPage>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NavigationStackItemTripDetailPage&&(identical(other.trip, trip) || other.trip == trip));
}


@override
int get hashCode => Object.hash(runtimeType,trip);

@override
String toString() {
  return 'NavigationStackItem.tripDetail(trip: $trip)';
}


}

/// @nodoc
abstract mixin class $NavigationStackItemTripDetailPageCopyWith<$Res> implements $NavigationStackItemCopyWith<$Res> {
  factory $NavigationStackItemTripDetailPageCopyWith(NavigationStackItemTripDetailPage value, $Res Function(NavigationStackItemTripDetailPage) _then) = _$NavigationStackItemTripDetailPageCopyWithImpl;
@useResult
$Res call({
 TripData trip
});




}
/// @nodoc
class _$NavigationStackItemTripDetailPageCopyWithImpl<$Res>
    implements $NavigationStackItemTripDetailPageCopyWith<$Res> {
  _$NavigationStackItemTripDetailPageCopyWithImpl(this._self, this._then);

  final NavigationStackItemTripDetailPage _self;
  final $Res Function(NavigationStackItemTripDetailPage) _then;

/// Create a copy of NavigationStackItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? trip = null,}) {
  return _then(NavigationStackItemTripDetailPage(
trip: null == trip ? _self.trip : trip // ignore: cast_nullable_to_non_nullable
as TripData,
  ));
}


}

/// @nodoc


class NavigationStackItemProfilePage implements NavigationStackItem {
  const NavigationStackItemProfilePage();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NavigationStackItemProfilePage);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NavigationStackItem.profile()';
}


}




/// @nodoc


class NavigationStackItemSettingsPage implements NavigationStackItem {
  const NavigationStackItemSettingsPage();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NavigationStackItemSettingsPage);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NavigationStackItem.settings()';
}


}




/// @nodoc


class NavigationStackItemNotificationsPage implements NavigationStackItem {
  const NavigationStackItemNotificationsPage();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NavigationStackItemNotificationsPage);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NavigationStackItem.notifications()';
}


}




// dart format on
