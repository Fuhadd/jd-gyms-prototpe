// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NotificationsData {

 int get unreadCount; List<NotificationGroup> get groups;
/// Create a copy of NotificationsData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationsDataCopyWith<NotificationsData> get copyWith => _$NotificationsDataCopyWithImpl<NotificationsData>(this as NotificationsData, _$identity);

  /// Serializes this NotificationsData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationsData&&(identical(other.unreadCount, unreadCount) || other.unreadCount == unreadCount)&&const DeepCollectionEquality().equals(other.groups, groups));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,unreadCount,const DeepCollectionEquality().hash(groups));

@override
String toString() {
  return 'NotificationsData(unreadCount: $unreadCount, groups: $groups)';
}


}

/// @nodoc
abstract mixin class $NotificationsDataCopyWith<$Res>  {
  factory $NotificationsDataCopyWith(NotificationsData value, $Res Function(NotificationsData) _then) = _$NotificationsDataCopyWithImpl;
@useResult
$Res call({
 int unreadCount, List<NotificationGroup> groups
});




}
/// @nodoc
class _$NotificationsDataCopyWithImpl<$Res>
    implements $NotificationsDataCopyWith<$Res> {
  _$NotificationsDataCopyWithImpl(this._self, this._then);

  final NotificationsData _self;
  final $Res Function(NotificationsData) _then;

/// Create a copy of NotificationsData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? unreadCount = null,Object? groups = null,}) {
  return _then(_self.copyWith(
unreadCount: null == unreadCount ? _self.unreadCount : unreadCount // ignore: cast_nullable_to_non_nullable
as int,groups: null == groups ? _self.groups : groups // ignore: cast_nullable_to_non_nullable
as List<NotificationGroup>,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _NotificationsData implements NotificationsData {
  const _NotificationsData({required this.unreadCount, required final  List<NotificationGroup> groups}): _groups = groups;
  factory _NotificationsData.fromJson(Map<String, dynamic> json) => _$NotificationsDataFromJson(json);

@override final  int unreadCount;
 final  List<NotificationGroup> _groups;
@override List<NotificationGroup> get groups {
  if (_groups is EqualUnmodifiableListView) return _groups;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_groups);
}


/// Create a copy of NotificationsData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationsDataCopyWith<_NotificationsData> get copyWith => __$NotificationsDataCopyWithImpl<_NotificationsData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotificationsDataToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationsData&&(identical(other.unreadCount, unreadCount) || other.unreadCount == unreadCount)&&const DeepCollectionEquality().equals(other._groups, _groups));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,unreadCount,const DeepCollectionEquality().hash(_groups));

@override
String toString() {
  return 'NotificationsData(unreadCount: $unreadCount, groups: $groups)';
}


}

/// @nodoc
abstract mixin class _$NotificationsDataCopyWith<$Res> implements $NotificationsDataCopyWith<$Res> {
  factory _$NotificationsDataCopyWith(_NotificationsData value, $Res Function(_NotificationsData) _then) = __$NotificationsDataCopyWithImpl;
@override @useResult
$Res call({
 int unreadCount, List<NotificationGroup> groups
});




}
/// @nodoc
class __$NotificationsDataCopyWithImpl<$Res>
    implements _$NotificationsDataCopyWith<$Res> {
  __$NotificationsDataCopyWithImpl(this._self, this._then);

  final _NotificationsData _self;
  final $Res Function(_NotificationsData) _then;

/// Create a copy of NotificationsData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? unreadCount = null,Object? groups = null,}) {
  return _then(_NotificationsData(
unreadCount: null == unreadCount ? _self.unreadCount : unreadCount // ignore: cast_nullable_to_non_nullable
as int,groups: null == groups ? _self._groups : groups // ignore: cast_nullable_to_non_nullable
as List<NotificationGroup>,
  ));
}


}


/// @nodoc
mixin _$NotificationGroup {

 String get label; List<AppNotification> get items;
/// Create a copy of NotificationGroup
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationGroupCopyWith<NotificationGroup> get copyWith => _$NotificationGroupCopyWithImpl<NotificationGroup>(this as NotificationGroup, _$identity);

  /// Serializes this NotificationGroup to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationGroup&&(identical(other.label, label) || other.label == label)&&const DeepCollectionEquality().equals(other.items, items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,label,const DeepCollectionEquality().hash(items));

@override
String toString() {
  return 'NotificationGroup(label: $label, items: $items)';
}


}

/// @nodoc
abstract mixin class $NotificationGroupCopyWith<$Res>  {
  factory $NotificationGroupCopyWith(NotificationGroup value, $Res Function(NotificationGroup) _then) = _$NotificationGroupCopyWithImpl;
@useResult
$Res call({
 String label, List<AppNotification> items
});




}
/// @nodoc
class _$NotificationGroupCopyWithImpl<$Res>
    implements $NotificationGroupCopyWith<$Res> {
  _$NotificationGroupCopyWithImpl(this._self, this._then);

  final NotificationGroup _self;
  final $Res Function(NotificationGroup) _then;

/// Create a copy of NotificationGroup
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,Object? items = null,}) {
  return _then(_self.copyWith(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<AppNotification>,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _NotificationGroup implements NotificationGroup {
  const _NotificationGroup({required this.label, required final  List<AppNotification> items}): _items = items;
  factory _NotificationGroup.fromJson(Map<String, dynamic> json) => _$NotificationGroupFromJson(json);

@override final  String label;
 final  List<AppNotification> _items;
@override List<AppNotification> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of NotificationGroup
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationGroupCopyWith<_NotificationGroup> get copyWith => __$NotificationGroupCopyWithImpl<_NotificationGroup>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotificationGroupToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationGroup&&(identical(other.label, label) || other.label == label)&&const DeepCollectionEquality().equals(other._items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,label,const DeepCollectionEquality().hash(_items));

@override
String toString() {
  return 'NotificationGroup(label: $label, items: $items)';
}


}

/// @nodoc
abstract mixin class _$NotificationGroupCopyWith<$Res> implements $NotificationGroupCopyWith<$Res> {
  factory _$NotificationGroupCopyWith(_NotificationGroup value, $Res Function(_NotificationGroup) _then) = __$NotificationGroupCopyWithImpl;
@override @useResult
$Res call({
 String label, List<AppNotification> items
});




}
/// @nodoc
class __$NotificationGroupCopyWithImpl<$Res>
    implements _$NotificationGroupCopyWith<$Res> {
  __$NotificationGroupCopyWithImpl(this._self, this._then);

  final _NotificationGroup _self;
  final $Res Function(_NotificationGroup) _then;

/// Create a copy of NotificationGroup
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? items = null,}) {
  return _then(_NotificationGroup(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<AppNotification>,
  ));
}


}


/// @nodoc
mixin _$AppNotification {

 int get id; String get kind; String get title; String get body; DateTime get createdAt; String get timeLabel; bool get read; String get route; String? get badge;
/// Create a copy of AppNotification
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppNotificationCopyWith<AppNotification> get copyWith => _$AppNotificationCopyWithImpl<AppNotification>(this as AppNotification, _$identity);

  /// Serializes this AppNotification to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppNotification&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.timeLabel, timeLabel) || other.timeLabel == timeLabel)&&(identical(other.read, read) || other.read == read)&&(identical(other.route, route) || other.route == route)&&(identical(other.badge, badge) || other.badge == badge));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,kind,title,body,createdAt,timeLabel,read,route,badge);

@override
String toString() {
  return 'AppNotification(id: $id, kind: $kind, title: $title, body: $body, createdAt: $createdAt, timeLabel: $timeLabel, read: $read, route: $route, badge: $badge)';
}


}

/// @nodoc
abstract mixin class $AppNotificationCopyWith<$Res>  {
  factory $AppNotificationCopyWith(AppNotification value, $Res Function(AppNotification) _then) = _$AppNotificationCopyWithImpl;
@useResult
$Res call({
 int id, String kind, String title, String body, DateTime createdAt, String timeLabel, bool read, String route, String? badge
});




}
/// @nodoc
class _$AppNotificationCopyWithImpl<$Res>
    implements $AppNotificationCopyWith<$Res> {
  _$AppNotificationCopyWithImpl(this._self, this._then);

  final AppNotification _self;
  final $Res Function(AppNotification) _then;

/// Create a copy of AppNotification
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? kind = null,Object? title = null,Object? body = null,Object? createdAt = null,Object? timeLabel = null,Object? read = null,Object? route = null,Object? badge = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,timeLabel: null == timeLabel ? _self.timeLabel : timeLabel // ignore: cast_nullable_to_non_nullable
as String,read: null == read ? _self.read : read // ignore: cast_nullable_to_non_nullable
as bool,route: null == route ? _self.route : route // ignore: cast_nullable_to_non_nullable
as String,badge: freezed == badge ? _self.badge : badge // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _AppNotification implements AppNotification {
  const _AppNotification({required this.id, required this.kind, required this.title, required this.body, required this.createdAt, required this.timeLabel, required this.read, required this.route, this.badge});
  factory _AppNotification.fromJson(Map<String, dynamic> json) => _$AppNotificationFromJson(json);

@override final  int id;
@override final  String kind;
@override final  String title;
@override final  String body;
@override final  DateTime createdAt;
@override final  String timeLabel;
@override final  bool read;
@override final  String route;
@override final  String? badge;

/// Create a copy of AppNotification
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppNotificationCopyWith<_AppNotification> get copyWith => __$AppNotificationCopyWithImpl<_AppNotification>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppNotificationToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppNotification&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.timeLabel, timeLabel) || other.timeLabel == timeLabel)&&(identical(other.read, read) || other.read == read)&&(identical(other.route, route) || other.route == route)&&(identical(other.badge, badge) || other.badge == badge));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,kind,title,body,createdAt,timeLabel,read,route,badge);

@override
String toString() {
  return 'AppNotification(id: $id, kind: $kind, title: $title, body: $body, createdAt: $createdAt, timeLabel: $timeLabel, read: $read, route: $route, badge: $badge)';
}


}

/// @nodoc
abstract mixin class _$AppNotificationCopyWith<$Res> implements $AppNotificationCopyWith<$Res> {
  factory _$AppNotificationCopyWith(_AppNotification value, $Res Function(_AppNotification) _then) = __$AppNotificationCopyWithImpl;
@override @useResult
$Res call({
 int id, String kind, String title, String body, DateTime createdAt, String timeLabel, bool read, String route, String? badge
});




}
/// @nodoc
class __$AppNotificationCopyWithImpl<$Res>
    implements _$AppNotificationCopyWith<$Res> {
  __$AppNotificationCopyWithImpl(this._self, this._then);

  final _AppNotification _self;
  final $Res Function(_AppNotification) _then;

/// Create a copy of AppNotification
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? kind = null,Object? title = null,Object? body = null,Object? createdAt = null,Object? timeLabel = null,Object? read = null,Object? route = null,Object? badge = freezed,}) {
  return _then(_AppNotification(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,timeLabel: null == timeLabel ? _self.timeLabel : timeLabel // ignore: cast_nullable_to_non_nullable
as String,read: null == read ? _self.read : read // ignore: cast_nullable_to_non_nullable
as bool,route: null == route ? _self.route : route // ignore: cast_nullable_to_non_nullable
as String,badge: freezed == badge ? _self.badge : badge // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$NotificationPrefs {

 bool get classReminders; bool get quietAlerts; bool get waitlistUpdates; bool get offers;
/// Create a copy of NotificationPrefs
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationPrefsCopyWith<NotificationPrefs> get copyWith => _$NotificationPrefsCopyWithImpl<NotificationPrefs>(this as NotificationPrefs, _$identity);

  /// Serializes this NotificationPrefs to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationPrefs&&(identical(other.classReminders, classReminders) || other.classReminders == classReminders)&&(identical(other.quietAlerts, quietAlerts) || other.quietAlerts == quietAlerts)&&(identical(other.waitlistUpdates, waitlistUpdates) || other.waitlistUpdates == waitlistUpdates)&&(identical(other.offers, offers) || other.offers == offers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,classReminders,quietAlerts,waitlistUpdates,offers);

@override
String toString() {
  return 'NotificationPrefs(classReminders: $classReminders, quietAlerts: $quietAlerts, waitlistUpdates: $waitlistUpdates, offers: $offers)';
}


}

/// @nodoc
abstract mixin class $NotificationPrefsCopyWith<$Res>  {
  factory $NotificationPrefsCopyWith(NotificationPrefs value, $Res Function(NotificationPrefs) _then) = _$NotificationPrefsCopyWithImpl;
@useResult
$Res call({
 bool classReminders, bool quietAlerts, bool waitlistUpdates, bool offers
});




}
/// @nodoc
class _$NotificationPrefsCopyWithImpl<$Res>
    implements $NotificationPrefsCopyWith<$Res> {
  _$NotificationPrefsCopyWithImpl(this._self, this._then);

  final NotificationPrefs _self;
  final $Res Function(NotificationPrefs) _then;

/// Create a copy of NotificationPrefs
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? classReminders = null,Object? quietAlerts = null,Object? waitlistUpdates = null,Object? offers = null,}) {
  return _then(_self.copyWith(
classReminders: null == classReminders ? _self.classReminders : classReminders // ignore: cast_nullable_to_non_nullable
as bool,quietAlerts: null == quietAlerts ? _self.quietAlerts : quietAlerts // ignore: cast_nullable_to_non_nullable
as bool,waitlistUpdates: null == waitlistUpdates ? _self.waitlistUpdates : waitlistUpdates // ignore: cast_nullable_to_non_nullable
as bool,offers: null == offers ? _self.offers : offers // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _NotificationPrefs implements NotificationPrefs {
  const _NotificationPrefs({required this.classReminders, required this.quietAlerts, required this.waitlistUpdates, required this.offers});
  factory _NotificationPrefs.fromJson(Map<String, dynamic> json) => _$NotificationPrefsFromJson(json);

@override final  bool classReminders;
@override final  bool quietAlerts;
@override final  bool waitlistUpdates;
@override final  bool offers;

/// Create a copy of NotificationPrefs
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationPrefsCopyWith<_NotificationPrefs> get copyWith => __$NotificationPrefsCopyWithImpl<_NotificationPrefs>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotificationPrefsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationPrefs&&(identical(other.classReminders, classReminders) || other.classReminders == classReminders)&&(identical(other.quietAlerts, quietAlerts) || other.quietAlerts == quietAlerts)&&(identical(other.waitlistUpdates, waitlistUpdates) || other.waitlistUpdates == waitlistUpdates)&&(identical(other.offers, offers) || other.offers == offers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,classReminders,quietAlerts,waitlistUpdates,offers);

@override
String toString() {
  return 'NotificationPrefs(classReminders: $classReminders, quietAlerts: $quietAlerts, waitlistUpdates: $waitlistUpdates, offers: $offers)';
}


}

/// @nodoc
abstract mixin class _$NotificationPrefsCopyWith<$Res> implements $NotificationPrefsCopyWith<$Res> {
  factory _$NotificationPrefsCopyWith(_NotificationPrefs value, $Res Function(_NotificationPrefs) _then) = __$NotificationPrefsCopyWithImpl;
@override @useResult
$Res call({
 bool classReminders, bool quietAlerts, bool waitlistUpdates, bool offers
});




}
/// @nodoc
class __$NotificationPrefsCopyWithImpl<$Res>
    implements _$NotificationPrefsCopyWith<$Res> {
  __$NotificationPrefsCopyWithImpl(this._self, this._then);

  final _NotificationPrefs _self;
  final $Res Function(_NotificationPrefs) _then;

/// Create a copy of NotificationPrefs
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? classReminders = null,Object? quietAlerts = null,Object? waitlistUpdates = null,Object? offers = null,}) {
  return _then(_NotificationPrefs(
classReminders: null == classReminders ? _self.classReminders : classReminders // ignore: cast_nullable_to_non_nullable
as bool,quietAlerts: null == quietAlerts ? _self.quietAlerts : quietAlerts // ignore: cast_nullable_to_non_nullable
as bool,waitlistUpdates: null == waitlistUpdates ? _self.waitlistUpdates : waitlistUpdates // ignore: cast_nullable_to_non_nullable
as bool,offers: null == offers ? _self.offers : offers // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
