// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'analytics_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

AnalyticsDataPoint _$AnalyticsDataPointFromJson(Map<String, dynamic> json) {
  return _AnalyticsDataPoint.fromJson(json);
}

/// @nodoc
mixin _$AnalyticsDataPoint {
  DateTime get date => throw _privateConstructorUsedError;
  double get value => throw _privateConstructorUsedError;
  String? get label => throw _privateConstructorUsedError;

  /// Serializes this AnalyticsDataPoint to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AnalyticsDataPoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AnalyticsDataPointCopyWith<AnalyticsDataPoint> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AnalyticsDataPointCopyWith<$Res> {
  factory $AnalyticsDataPointCopyWith(
    AnalyticsDataPoint value,
    $Res Function(AnalyticsDataPoint) then,
  ) = _$AnalyticsDataPointCopyWithImpl<$Res, AnalyticsDataPoint>;
  @useResult
  $Res call({DateTime date, double value, String? label});
}

/// @nodoc
class _$AnalyticsDataPointCopyWithImpl<$Res, $Val extends AnalyticsDataPoint>
    implements $AnalyticsDataPointCopyWith<$Res> {
  _$AnalyticsDataPointCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AnalyticsDataPoint
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? value = null,
    Object? label = freezed,
  }) {
    return _then(
      _value.copyWith(
            date: null == date
                ? _value.date
                : date // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            value: null == value
                ? _value.value
                : value // ignore: cast_nullable_to_non_nullable
                      as double,
            label: freezed == label
                ? _value.label
                : label // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AnalyticsDataPointImplCopyWith<$Res>
    implements $AnalyticsDataPointCopyWith<$Res> {
  factory _$$AnalyticsDataPointImplCopyWith(
    _$AnalyticsDataPointImpl value,
    $Res Function(_$AnalyticsDataPointImpl) then,
  ) = __$$AnalyticsDataPointImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({DateTime date, double value, String? label});
}

/// @nodoc
class __$$AnalyticsDataPointImplCopyWithImpl<$Res>
    extends _$AnalyticsDataPointCopyWithImpl<$Res, _$AnalyticsDataPointImpl>
    implements _$$AnalyticsDataPointImplCopyWith<$Res> {
  __$$AnalyticsDataPointImplCopyWithImpl(
    _$AnalyticsDataPointImpl _value,
    $Res Function(_$AnalyticsDataPointImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AnalyticsDataPoint
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? value = null,
    Object? label = freezed,
  }) {
    return _then(
      _$AnalyticsDataPointImpl(
        date: null == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        value: null == value
            ? _value.value
            : value // ignore: cast_nullable_to_non_nullable
                  as double,
        label: freezed == label
            ? _value.label
            : label // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AnalyticsDataPointImpl implements _AnalyticsDataPoint {
  const _$AnalyticsDataPointImpl({
    required this.date,
    required this.value,
    this.label,
  });

  factory _$AnalyticsDataPointImpl.fromJson(Map<String, dynamic> json) =>
      _$$AnalyticsDataPointImplFromJson(json);

  @override
  final DateTime date;
  @override
  final double value;
  @override
  final String? label;

  @override
  String toString() {
    return 'AnalyticsDataPoint(date: $date, value: $value, label: $label)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AnalyticsDataPointImpl &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.label, label) || other.label == label));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, date, value, label);

  /// Create a copy of AnalyticsDataPoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AnalyticsDataPointImplCopyWith<_$AnalyticsDataPointImpl> get copyWith =>
      __$$AnalyticsDataPointImplCopyWithImpl<_$AnalyticsDataPointImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AnalyticsDataPointImplToJson(this);
  }
}

abstract class _AnalyticsDataPoint implements AnalyticsDataPoint {
  const factory _AnalyticsDataPoint({
    required final DateTime date,
    required final double value,
    final String? label,
  }) = _$AnalyticsDataPointImpl;

  factory _AnalyticsDataPoint.fromJson(Map<String, dynamic> json) =
      _$AnalyticsDataPointImpl.fromJson;

  @override
  DateTime get date;
  @override
  double get value;
  @override
  String? get label;

  /// Create a copy of AnalyticsDataPoint
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AnalyticsDataPointImplCopyWith<_$AnalyticsDataPointImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

GrowthAnalytics _$GrowthAnalyticsFromJson(Map<String, dynamic> json) {
  return _GrowthAnalytics.fromJson(json);
}

/// @nodoc
mixin _$GrowthAnalytics {
  List<AnalyticsDataPoint> get clients => throw _privateConstructorUsedError;
  List<AnalyticsDataPoint> get users => throw _privateConstructorUsedError;
  List<AnalyticsDataPoint> get subscriptions =>
      throw _privateConstructorUsedError;
  double get clientsGrowthPercent => throw _privateConstructorUsedError;
  double get usersGrowthPercent => throw _privateConstructorUsedError;
  double get subscriptionsGrowthPercent => throw _privateConstructorUsedError;

  /// Serializes this GrowthAnalytics to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GrowthAnalytics
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GrowthAnalyticsCopyWith<GrowthAnalytics> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GrowthAnalyticsCopyWith<$Res> {
  factory $GrowthAnalyticsCopyWith(
    GrowthAnalytics value,
    $Res Function(GrowthAnalytics) then,
  ) = _$GrowthAnalyticsCopyWithImpl<$Res, GrowthAnalytics>;
  @useResult
  $Res call({
    List<AnalyticsDataPoint> clients,
    List<AnalyticsDataPoint> users,
    List<AnalyticsDataPoint> subscriptions,
    double clientsGrowthPercent,
    double usersGrowthPercent,
    double subscriptionsGrowthPercent,
  });
}

/// @nodoc
class _$GrowthAnalyticsCopyWithImpl<$Res, $Val extends GrowthAnalytics>
    implements $GrowthAnalyticsCopyWith<$Res> {
  _$GrowthAnalyticsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GrowthAnalytics
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? clients = null,
    Object? users = null,
    Object? subscriptions = null,
    Object? clientsGrowthPercent = null,
    Object? usersGrowthPercent = null,
    Object? subscriptionsGrowthPercent = null,
  }) {
    return _then(
      _value.copyWith(
            clients: null == clients
                ? _value.clients
                : clients // ignore: cast_nullable_to_non_nullable
                      as List<AnalyticsDataPoint>,
            users: null == users
                ? _value.users
                : users // ignore: cast_nullable_to_non_nullable
                      as List<AnalyticsDataPoint>,
            subscriptions: null == subscriptions
                ? _value.subscriptions
                : subscriptions // ignore: cast_nullable_to_non_nullable
                      as List<AnalyticsDataPoint>,
            clientsGrowthPercent: null == clientsGrowthPercent
                ? _value.clientsGrowthPercent
                : clientsGrowthPercent // ignore: cast_nullable_to_non_nullable
                      as double,
            usersGrowthPercent: null == usersGrowthPercent
                ? _value.usersGrowthPercent
                : usersGrowthPercent // ignore: cast_nullable_to_non_nullable
                      as double,
            subscriptionsGrowthPercent: null == subscriptionsGrowthPercent
                ? _value.subscriptionsGrowthPercent
                : subscriptionsGrowthPercent // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$GrowthAnalyticsImplCopyWith<$Res>
    implements $GrowthAnalyticsCopyWith<$Res> {
  factory _$$GrowthAnalyticsImplCopyWith(
    _$GrowthAnalyticsImpl value,
    $Res Function(_$GrowthAnalyticsImpl) then,
  ) = __$$GrowthAnalyticsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    List<AnalyticsDataPoint> clients,
    List<AnalyticsDataPoint> users,
    List<AnalyticsDataPoint> subscriptions,
    double clientsGrowthPercent,
    double usersGrowthPercent,
    double subscriptionsGrowthPercent,
  });
}

/// @nodoc
class __$$GrowthAnalyticsImplCopyWithImpl<$Res>
    extends _$GrowthAnalyticsCopyWithImpl<$Res, _$GrowthAnalyticsImpl>
    implements _$$GrowthAnalyticsImplCopyWith<$Res> {
  __$$GrowthAnalyticsImplCopyWithImpl(
    _$GrowthAnalyticsImpl _value,
    $Res Function(_$GrowthAnalyticsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of GrowthAnalytics
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? clients = null,
    Object? users = null,
    Object? subscriptions = null,
    Object? clientsGrowthPercent = null,
    Object? usersGrowthPercent = null,
    Object? subscriptionsGrowthPercent = null,
  }) {
    return _then(
      _$GrowthAnalyticsImpl(
        clients: null == clients
            ? _value._clients
            : clients // ignore: cast_nullable_to_non_nullable
                  as List<AnalyticsDataPoint>,
        users: null == users
            ? _value._users
            : users // ignore: cast_nullable_to_non_nullable
                  as List<AnalyticsDataPoint>,
        subscriptions: null == subscriptions
            ? _value._subscriptions
            : subscriptions // ignore: cast_nullable_to_non_nullable
                  as List<AnalyticsDataPoint>,
        clientsGrowthPercent: null == clientsGrowthPercent
            ? _value.clientsGrowthPercent
            : clientsGrowthPercent // ignore: cast_nullable_to_non_nullable
                  as double,
        usersGrowthPercent: null == usersGrowthPercent
            ? _value.usersGrowthPercent
            : usersGrowthPercent // ignore: cast_nullable_to_non_nullable
                  as double,
        subscriptionsGrowthPercent: null == subscriptionsGrowthPercent
            ? _value.subscriptionsGrowthPercent
            : subscriptionsGrowthPercent // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$GrowthAnalyticsImpl implements _GrowthAnalytics {
  const _$GrowthAnalyticsImpl({
    required final List<AnalyticsDataPoint> clients,
    required final List<AnalyticsDataPoint> users,
    required final List<AnalyticsDataPoint> subscriptions,
    required this.clientsGrowthPercent,
    required this.usersGrowthPercent,
    required this.subscriptionsGrowthPercent,
  }) : _clients = clients,
       _users = users,
       _subscriptions = subscriptions;

  factory _$GrowthAnalyticsImpl.fromJson(Map<String, dynamic> json) =>
      _$$GrowthAnalyticsImplFromJson(json);

  final List<AnalyticsDataPoint> _clients;
  @override
  List<AnalyticsDataPoint> get clients {
    if (_clients is EqualUnmodifiableListView) return _clients;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_clients);
  }

  final List<AnalyticsDataPoint> _users;
  @override
  List<AnalyticsDataPoint> get users {
    if (_users is EqualUnmodifiableListView) return _users;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_users);
  }

  final List<AnalyticsDataPoint> _subscriptions;
  @override
  List<AnalyticsDataPoint> get subscriptions {
    if (_subscriptions is EqualUnmodifiableListView) return _subscriptions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_subscriptions);
  }

  @override
  final double clientsGrowthPercent;
  @override
  final double usersGrowthPercent;
  @override
  final double subscriptionsGrowthPercent;

  @override
  String toString() {
    return 'GrowthAnalytics(clients: $clients, users: $users, subscriptions: $subscriptions, clientsGrowthPercent: $clientsGrowthPercent, usersGrowthPercent: $usersGrowthPercent, subscriptionsGrowthPercent: $subscriptionsGrowthPercent)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GrowthAnalyticsImpl &&
            const DeepCollectionEquality().equals(other._clients, _clients) &&
            const DeepCollectionEquality().equals(other._users, _users) &&
            const DeepCollectionEquality().equals(
              other._subscriptions,
              _subscriptions,
            ) &&
            (identical(other.clientsGrowthPercent, clientsGrowthPercent) ||
                other.clientsGrowthPercent == clientsGrowthPercent) &&
            (identical(other.usersGrowthPercent, usersGrowthPercent) ||
                other.usersGrowthPercent == usersGrowthPercent) &&
            (identical(
                  other.subscriptionsGrowthPercent,
                  subscriptionsGrowthPercent,
                ) ||
                other.subscriptionsGrowthPercent ==
                    subscriptionsGrowthPercent));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_clients),
    const DeepCollectionEquality().hash(_users),
    const DeepCollectionEquality().hash(_subscriptions),
    clientsGrowthPercent,
    usersGrowthPercent,
    subscriptionsGrowthPercent,
  );

  /// Create a copy of GrowthAnalytics
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GrowthAnalyticsImplCopyWith<_$GrowthAnalyticsImpl> get copyWith =>
      __$$GrowthAnalyticsImplCopyWithImpl<_$GrowthAnalyticsImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$GrowthAnalyticsImplToJson(this);
  }
}

abstract class _GrowthAnalytics implements GrowthAnalytics {
  const factory _GrowthAnalytics({
    required final List<AnalyticsDataPoint> clients,
    required final List<AnalyticsDataPoint> users,
    required final List<AnalyticsDataPoint> subscriptions,
    required final double clientsGrowthPercent,
    required final double usersGrowthPercent,
    required final double subscriptionsGrowthPercent,
  }) = _$GrowthAnalyticsImpl;

  factory _GrowthAnalytics.fromJson(Map<String, dynamic> json) =
      _$GrowthAnalyticsImpl.fromJson;

  @override
  List<AnalyticsDataPoint> get clients;
  @override
  List<AnalyticsDataPoint> get users;
  @override
  List<AnalyticsDataPoint> get subscriptions;
  @override
  double get clientsGrowthPercent;
  @override
  double get usersGrowthPercent;
  @override
  double get subscriptionsGrowthPercent;

  /// Create a copy of GrowthAnalytics
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GrowthAnalyticsImplCopyWith<_$GrowthAnalyticsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UsageAnalytics _$UsageAnalyticsFromJson(Map<String, dynamic> json) {
  return _UsageAnalytics.fromJson(json);
}

/// @nodoc
mixin _$UsageAnalytics {
  List<AnalyticsDataPoint> get apiCalls => throw _privateConstructorUsedError;
  List<AnalyticsDataPoint> get smsSent => throw _privateConstructorUsedError;
  List<AnalyticsDataPoint> get ordersProcessed =>
      throw _privateConstructorUsedError;
  List<AnalyticsDataPoint> get storageUsed =>
      throw _privateConstructorUsedError;
  List<AnalyticsDataPoint> get loginActivity =>
      throw _privateConstructorUsedError;
  int get totalApiCalls => throw _privateConstructorUsedError;
  int get totalSmsSent => throw _privateConstructorUsedError;
  int get totalOrders => throw _privateConstructorUsedError;
  double get totalStorageGB => throw _privateConstructorUsedError;
  int get totalLogins => throw _privateConstructorUsedError;

  /// Serializes this UsageAnalytics to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UsageAnalytics
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UsageAnalyticsCopyWith<UsageAnalytics> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UsageAnalyticsCopyWith<$Res> {
  factory $UsageAnalyticsCopyWith(
    UsageAnalytics value,
    $Res Function(UsageAnalytics) then,
  ) = _$UsageAnalyticsCopyWithImpl<$Res, UsageAnalytics>;
  @useResult
  $Res call({
    List<AnalyticsDataPoint> apiCalls,
    List<AnalyticsDataPoint> smsSent,
    List<AnalyticsDataPoint> ordersProcessed,
    List<AnalyticsDataPoint> storageUsed,
    List<AnalyticsDataPoint> loginActivity,
    int totalApiCalls,
    int totalSmsSent,
    int totalOrders,
    double totalStorageGB,
    int totalLogins,
  });
}

/// @nodoc
class _$UsageAnalyticsCopyWithImpl<$Res, $Val extends UsageAnalytics>
    implements $UsageAnalyticsCopyWith<$Res> {
  _$UsageAnalyticsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UsageAnalytics
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? apiCalls = null,
    Object? smsSent = null,
    Object? ordersProcessed = null,
    Object? storageUsed = null,
    Object? loginActivity = null,
    Object? totalApiCalls = null,
    Object? totalSmsSent = null,
    Object? totalOrders = null,
    Object? totalStorageGB = null,
    Object? totalLogins = null,
  }) {
    return _then(
      _value.copyWith(
            apiCalls: null == apiCalls
                ? _value.apiCalls
                : apiCalls // ignore: cast_nullable_to_non_nullable
                      as List<AnalyticsDataPoint>,
            smsSent: null == smsSent
                ? _value.smsSent
                : smsSent // ignore: cast_nullable_to_non_nullable
                      as List<AnalyticsDataPoint>,
            ordersProcessed: null == ordersProcessed
                ? _value.ordersProcessed
                : ordersProcessed // ignore: cast_nullable_to_non_nullable
                      as List<AnalyticsDataPoint>,
            storageUsed: null == storageUsed
                ? _value.storageUsed
                : storageUsed // ignore: cast_nullable_to_non_nullable
                      as List<AnalyticsDataPoint>,
            loginActivity: null == loginActivity
                ? _value.loginActivity
                : loginActivity // ignore: cast_nullable_to_non_nullable
                      as List<AnalyticsDataPoint>,
            totalApiCalls: null == totalApiCalls
                ? _value.totalApiCalls
                : totalApiCalls // ignore: cast_nullable_to_non_nullable
                      as int,
            totalSmsSent: null == totalSmsSent
                ? _value.totalSmsSent
                : totalSmsSent // ignore: cast_nullable_to_non_nullable
                      as int,
            totalOrders: null == totalOrders
                ? _value.totalOrders
                : totalOrders // ignore: cast_nullable_to_non_nullable
                      as int,
            totalStorageGB: null == totalStorageGB
                ? _value.totalStorageGB
                : totalStorageGB // ignore: cast_nullable_to_non_nullable
                      as double,
            totalLogins: null == totalLogins
                ? _value.totalLogins
                : totalLogins // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$UsageAnalyticsImplCopyWith<$Res>
    implements $UsageAnalyticsCopyWith<$Res> {
  factory _$$UsageAnalyticsImplCopyWith(
    _$UsageAnalyticsImpl value,
    $Res Function(_$UsageAnalyticsImpl) then,
  ) = __$$UsageAnalyticsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    List<AnalyticsDataPoint> apiCalls,
    List<AnalyticsDataPoint> smsSent,
    List<AnalyticsDataPoint> ordersProcessed,
    List<AnalyticsDataPoint> storageUsed,
    List<AnalyticsDataPoint> loginActivity,
    int totalApiCalls,
    int totalSmsSent,
    int totalOrders,
    double totalStorageGB,
    int totalLogins,
  });
}

/// @nodoc
class __$$UsageAnalyticsImplCopyWithImpl<$Res>
    extends _$UsageAnalyticsCopyWithImpl<$Res, _$UsageAnalyticsImpl>
    implements _$$UsageAnalyticsImplCopyWith<$Res> {
  __$$UsageAnalyticsImplCopyWithImpl(
    _$UsageAnalyticsImpl _value,
    $Res Function(_$UsageAnalyticsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UsageAnalytics
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? apiCalls = null,
    Object? smsSent = null,
    Object? ordersProcessed = null,
    Object? storageUsed = null,
    Object? loginActivity = null,
    Object? totalApiCalls = null,
    Object? totalSmsSent = null,
    Object? totalOrders = null,
    Object? totalStorageGB = null,
    Object? totalLogins = null,
  }) {
    return _then(
      _$UsageAnalyticsImpl(
        apiCalls: null == apiCalls
            ? _value._apiCalls
            : apiCalls // ignore: cast_nullable_to_non_nullable
                  as List<AnalyticsDataPoint>,
        smsSent: null == smsSent
            ? _value._smsSent
            : smsSent // ignore: cast_nullable_to_non_nullable
                  as List<AnalyticsDataPoint>,
        ordersProcessed: null == ordersProcessed
            ? _value._ordersProcessed
            : ordersProcessed // ignore: cast_nullable_to_non_nullable
                  as List<AnalyticsDataPoint>,
        storageUsed: null == storageUsed
            ? _value._storageUsed
            : storageUsed // ignore: cast_nullable_to_non_nullable
                  as List<AnalyticsDataPoint>,
        loginActivity: null == loginActivity
            ? _value._loginActivity
            : loginActivity // ignore: cast_nullable_to_non_nullable
                  as List<AnalyticsDataPoint>,
        totalApiCalls: null == totalApiCalls
            ? _value.totalApiCalls
            : totalApiCalls // ignore: cast_nullable_to_non_nullable
                  as int,
        totalSmsSent: null == totalSmsSent
            ? _value.totalSmsSent
            : totalSmsSent // ignore: cast_nullable_to_non_nullable
                  as int,
        totalOrders: null == totalOrders
            ? _value.totalOrders
            : totalOrders // ignore: cast_nullable_to_non_nullable
                  as int,
        totalStorageGB: null == totalStorageGB
            ? _value.totalStorageGB
            : totalStorageGB // ignore: cast_nullable_to_non_nullable
                  as double,
        totalLogins: null == totalLogins
            ? _value.totalLogins
            : totalLogins // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$UsageAnalyticsImpl implements _UsageAnalytics {
  const _$UsageAnalyticsImpl({
    required final List<AnalyticsDataPoint> apiCalls,
    required final List<AnalyticsDataPoint> smsSent,
    required final List<AnalyticsDataPoint> ordersProcessed,
    required final List<AnalyticsDataPoint> storageUsed,
    required final List<AnalyticsDataPoint> loginActivity,
    required this.totalApiCalls,
    required this.totalSmsSent,
    required this.totalOrders,
    required this.totalStorageGB,
    required this.totalLogins,
  }) : _apiCalls = apiCalls,
       _smsSent = smsSent,
       _ordersProcessed = ordersProcessed,
       _storageUsed = storageUsed,
       _loginActivity = loginActivity;

  factory _$UsageAnalyticsImpl.fromJson(Map<String, dynamic> json) =>
      _$$UsageAnalyticsImplFromJson(json);

  final List<AnalyticsDataPoint> _apiCalls;
  @override
  List<AnalyticsDataPoint> get apiCalls {
    if (_apiCalls is EqualUnmodifiableListView) return _apiCalls;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_apiCalls);
  }

  final List<AnalyticsDataPoint> _smsSent;
  @override
  List<AnalyticsDataPoint> get smsSent {
    if (_smsSent is EqualUnmodifiableListView) return _smsSent;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_smsSent);
  }

  final List<AnalyticsDataPoint> _ordersProcessed;
  @override
  List<AnalyticsDataPoint> get ordersProcessed {
    if (_ordersProcessed is EqualUnmodifiableListView) return _ordersProcessed;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_ordersProcessed);
  }

  final List<AnalyticsDataPoint> _storageUsed;
  @override
  List<AnalyticsDataPoint> get storageUsed {
    if (_storageUsed is EqualUnmodifiableListView) return _storageUsed;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_storageUsed);
  }

  final List<AnalyticsDataPoint> _loginActivity;
  @override
  List<AnalyticsDataPoint> get loginActivity {
    if (_loginActivity is EqualUnmodifiableListView) return _loginActivity;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_loginActivity);
  }

  @override
  final int totalApiCalls;
  @override
  final int totalSmsSent;
  @override
  final int totalOrders;
  @override
  final double totalStorageGB;
  @override
  final int totalLogins;

  @override
  String toString() {
    return 'UsageAnalytics(apiCalls: $apiCalls, smsSent: $smsSent, ordersProcessed: $ordersProcessed, storageUsed: $storageUsed, loginActivity: $loginActivity, totalApiCalls: $totalApiCalls, totalSmsSent: $totalSmsSent, totalOrders: $totalOrders, totalStorageGB: $totalStorageGB, totalLogins: $totalLogins)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UsageAnalyticsImpl &&
            const DeepCollectionEquality().equals(other._apiCalls, _apiCalls) &&
            const DeepCollectionEquality().equals(other._smsSent, _smsSent) &&
            const DeepCollectionEquality().equals(
              other._ordersProcessed,
              _ordersProcessed,
            ) &&
            const DeepCollectionEquality().equals(
              other._storageUsed,
              _storageUsed,
            ) &&
            const DeepCollectionEquality().equals(
              other._loginActivity,
              _loginActivity,
            ) &&
            (identical(other.totalApiCalls, totalApiCalls) ||
                other.totalApiCalls == totalApiCalls) &&
            (identical(other.totalSmsSent, totalSmsSent) ||
                other.totalSmsSent == totalSmsSent) &&
            (identical(other.totalOrders, totalOrders) ||
                other.totalOrders == totalOrders) &&
            (identical(other.totalStorageGB, totalStorageGB) ||
                other.totalStorageGB == totalStorageGB) &&
            (identical(other.totalLogins, totalLogins) ||
                other.totalLogins == totalLogins));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_apiCalls),
    const DeepCollectionEquality().hash(_smsSent),
    const DeepCollectionEquality().hash(_ordersProcessed),
    const DeepCollectionEquality().hash(_storageUsed),
    const DeepCollectionEquality().hash(_loginActivity),
    totalApiCalls,
    totalSmsSent,
    totalOrders,
    totalStorageGB,
    totalLogins,
  );

  /// Create a copy of UsageAnalytics
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UsageAnalyticsImplCopyWith<_$UsageAnalyticsImpl> get copyWith =>
      __$$UsageAnalyticsImplCopyWithImpl<_$UsageAnalyticsImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$UsageAnalyticsImplToJson(this);
  }
}

abstract class _UsageAnalytics implements UsageAnalytics {
  const factory _UsageAnalytics({
    required final List<AnalyticsDataPoint> apiCalls,
    required final List<AnalyticsDataPoint> smsSent,
    required final List<AnalyticsDataPoint> ordersProcessed,
    required final List<AnalyticsDataPoint> storageUsed,
    required final List<AnalyticsDataPoint> loginActivity,
    required final int totalApiCalls,
    required final int totalSmsSent,
    required final int totalOrders,
    required final double totalStorageGB,
    required final int totalLogins,
  }) = _$UsageAnalyticsImpl;

  factory _UsageAnalytics.fromJson(Map<String, dynamic> json) =
      _$UsageAnalyticsImpl.fromJson;

  @override
  List<AnalyticsDataPoint> get apiCalls;
  @override
  List<AnalyticsDataPoint> get smsSent;
  @override
  List<AnalyticsDataPoint> get ordersProcessed;
  @override
  List<AnalyticsDataPoint> get storageUsed;
  @override
  List<AnalyticsDataPoint> get loginActivity;
  @override
  int get totalApiCalls;
  @override
  int get totalSmsSent;
  @override
  int get totalOrders;
  @override
  double get totalStorageGB;
  @override
  int get totalLogins;

  /// Create a copy of UsageAnalytics
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UsageAnalyticsImplCopyWith<_$UsageAnalyticsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RevenueAnalytics _$RevenueAnalyticsFromJson(Map<String, dynamic> json) {
  return _RevenueAnalytics.fromJson(json);
}

/// @nodoc
mixin _$RevenueAnalytics {
  List<AnalyticsDataPoint> get revenue => throw _privateConstructorUsedError;
  double get totalRevenue => throw _privateConstructorUsedError;
  double get currentMonthRevenue => throw _privateConstructorUsedError;
  double get previousMonthRevenue => throw _privateConstructorUsedError;
  double get growthPercent => throw _privateConstructorUsedError;
  Map<String, double> get revenueByProduct =>
      throw _privateConstructorUsedError;
  Map<String, double> get revenueByPlan => throw _privateConstructorUsedError;

  /// Serializes this RevenueAnalytics to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RevenueAnalytics
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RevenueAnalyticsCopyWith<RevenueAnalytics> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RevenueAnalyticsCopyWith<$Res> {
  factory $RevenueAnalyticsCopyWith(
    RevenueAnalytics value,
    $Res Function(RevenueAnalytics) then,
  ) = _$RevenueAnalyticsCopyWithImpl<$Res, RevenueAnalytics>;
  @useResult
  $Res call({
    List<AnalyticsDataPoint> revenue,
    double totalRevenue,
    double currentMonthRevenue,
    double previousMonthRevenue,
    double growthPercent,
    Map<String, double> revenueByProduct,
    Map<String, double> revenueByPlan,
  });
}

/// @nodoc
class _$RevenueAnalyticsCopyWithImpl<$Res, $Val extends RevenueAnalytics>
    implements $RevenueAnalyticsCopyWith<$Res> {
  _$RevenueAnalyticsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RevenueAnalytics
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? revenue = null,
    Object? totalRevenue = null,
    Object? currentMonthRevenue = null,
    Object? previousMonthRevenue = null,
    Object? growthPercent = null,
    Object? revenueByProduct = null,
    Object? revenueByPlan = null,
  }) {
    return _then(
      _value.copyWith(
            revenue: null == revenue
                ? _value.revenue
                : revenue // ignore: cast_nullable_to_non_nullable
                      as List<AnalyticsDataPoint>,
            totalRevenue: null == totalRevenue
                ? _value.totalRevenue
                : totalRevenue // ignore: cast_nullable_to_non_nullable
                      as double,
            currentMonthRevenue: null == currentMonthRevenue
                ? _value.currentMonthRevenue
                : currentMonthRevenue // ignore: cast_nullable_to_non_nullable
                      as double,
            previousMonthRevenue: null == previousMonthRevenue
                ? _value.previousMonthRevenue
                : previousMonthRevenue // ignore: cast_nullable_to_non_nullable
                      as double,
            growthPercent: null == growthPercent
                ? _value.growthPercent
                : growthPercent // ignore: cast_nullable_to_non_nullable
                      as double,
            revenueByProduct: null == revenueByProduct
                ? _value.revenueByProduct
                : revenueByProduct // ignore: cast_nullable_to_non_nullable
                      as Map<String, double>,
            revenueByPlan: null == revenueByPlan
                ? _value.revenueByPlan
                : revenueByPlan // ignore: cast_nullable_to_non_nullable
                      as Map<String, double>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$RevenueAnalyticsImplCopyWith<$Res>
    implements $RevenueAnalyticsCopyWith<$Res> {
  factory _$$RevenueAnalyticsImplCopyWith(
    _$RevenueAnalyticsImpl value,
    $Res Function(_$RevenueAnalyticsImpl) then,
  ) = __$$RevenueAnalyticsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    List<AnalyticsDataPoint> revenue,
    double totalRevenue,
    double currentMonthRevenue,
    double previousMonthRevenue,
    double growthPercent,
    Map<String, double> revenueByProduct,
    Map<String, double> revenueByPlan,
  });
}

/// @nodoc
class __$$RevenueAnalyticsImplCopyWithImpl<$Res>
    extends _$RevenueAnalyticsCopyWithImpl<$Res, _$RevenueAnalyticsImpl>
    implements _$$RevenueAnalyticsImplCopyWith<$Res> {
  __$$RevenueAnalyticsImplCopyWithImpl(
    _$RevenueAnalyticsImpl _value,
    $Res Function(_$RevenueAnalyticsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RevenueAnalytics
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? revenue = null,
    Object? totalRevenue = null,
    Object? currentMonthRevenue = null,
    Object? previousMonthRevenue = null,
    Object? growthPercent = null,
    Object? revenueByProduct = null,
    Object? revenueByPlan = null,
  }) {
    return _then(
      _$RevenueAnalyticsImpl(
        revenue: null == revenue
            ? _value._revenue
            : revenue // ignore: cast_nullable_to_non_nullable
                  as List<AnalyticsDataPoint>,
        totalRevenue: null == totalRevenue
            ? _value.totalRevenue
            : totalRevenue // ignore: cast_nullable_to_non_nullable
                  as double,
        currentMonthRevenue: null == currentMonthRevenue
            ? _value.currentMonthRevenue
            : currentMonthRevenue // ignore: cast_nullable_to_non_nullable
                  as double,
        previousMonthRevenue: null == previousMonthRevenue
            ? _value.previousMonthRevenue
            : previousMonthRevenue // ignore: cast_nullable_to_non_nullable
                  as double,
        growthPercent: null == growthPercent
            ? _value.growthPercent
            : growthPercent // ignore: cast_nullable_to_non_nullable
                  as double,
        revenueByProduct: null == revenueByProduct
            ? _value._revenueByProduct
            : revenueByProduct // ignore: cast_nullable_to_non_nullable
                  as Map<String, double>,
        revenueByPlan: null == revenueByPlan
            ? _value._revenueByPlan
            : revenueByPlan // ignore: cast_nullable_to_non_nullable
                  as Map<String, double>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RevenueAnalyticsImpl implements _RevenueAnalytics {
  const _$RevenueAnalyticsImpl({
    required final List<AnalyticsDataPoint> revenue,
    required this.totalRevenue,
    required this.currentMonthRevenue,
    required this.previousMonthRevenue,
    required this.growthPercent,
    required final Map<String, double> revenueByProduct,
    required final Map<String, double> revenueByPlan,
  }) : _revenue = revenue,
       _revenueByProduct = revenueByProduct,
       _revenueByPlan = revenueByPlan;

  factory _$RevenueAnalyticsImpl.fromJson(Map<String, dynamic> json) =>
      _$$RevenueAnalyticsImplFromJson(json);

  final List<AnalyticsDataPoint> _revenue;
  @override
  List<AnalyticsDataPoint> get revenue {
    if (_revenue is EqualUnmodifiableListView) return _revenue;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_revenue);
  }

  @override
  final double totalRevenue;
  @override
  final double currentMonthRevenue;
  @override
  final double previousMonthRevenue;
  @override
  final double growthPercent;
  final Map<String, double> _revenueByProduct;
  @override
  Map<String, double> get revenueByProduct {
    if (_revenueByProduct is EqualUnmodifiableMapView) return _revenueByProduct;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_revenueByProduct);
  }

  final Map<String, double> _revenueByPlan;
  @override
  Map<String, double> get revenueByPlan {
    if (_revenueByPlan is EqualUnmodifiableMapView) return _revenueByPlan;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_revenueByPlan);
  }

  @override
  String toString() {
    return 'RevenueAnalytics(revenue: $revenue, totalRevenue: $totalRevenue, currentMonthRevenue: $currentMonthRevenue, previousMonthRevenue: $previousMonthRevenue, growthPercent: $growthPercent, revenueByProduct: $revenueByProduct, revenueByPlan: $revenueByPlan)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RevenueAnalyticsImpl &&
            const DeepCollectionEquality().equals(other._revenue, _revenue) &&
            (identical(other.totalRevenue, totalRevenue) ||
                other.totalRevenue == totalRevenue) &&
            (identical(other.currentMonthRevenue, currentMonthRevenue) ||
                other.currentMonthRevenue == currentMonthRevenue) &&
            (identical(other.previousMonthRevenue, previousMonthRevenue) ||
                other.previousMonthRevenue == previousMonthRevenue) &&
            (identical(other.growthPercent, growthPercent) ||
                other.growthPercent == growthPercent) &&
            const DeepCollectionEquality().equals(
              other._revenueByProduct,
              _revenueByProduct,
            ) &&
            const DeepCollectionEquality().equals(
              other._revenueByPlan,
              _revenueByPlan,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_revenue),
    totalRevenue,
    currentMonthRevenue,
    previousMonthRevenue,
    growthPercent,
    const DeepCollectionEquality().hash(_revenueByProduct),
    const DeepCollectionEquality().hash(_revenueByPlan),
  );

  /// Create a copy of RevenueAnalytics
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RevenueAnalyticsImplCopyWith<_$RevenueAnalyticsImpl> get copyWith =>
      __$$RevenueAnalyticsImplCopyWithImpl<_$RevenueAnalyticsImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$RevenueAnalyticsImplToJson(this);
  }
}

abstract class _RevenueAnalytics implements RevenueAnalytics {
  const factory _RevenueAnalytics({
    required final List<AnalyticsDataPoint> revenue,
    required final double totalRevenue,
    required final double currentMonthRevenue,
    required final double previousMonthRevenue,
    required final double growthPercent,
    required final Map<String, double> revenueByProduct,
    required final Map<String, double> revenueByPlan,
  }) = _$RevenueAnalyticsImpl;

  factory _RevenueAnalytics.fromJson(Map<String, dynamic> json) =
      _$RevenueAnalyticsImpl.fromJson;

  @override
  List<AnalyticsDataPoint> get revenue;
  @override
  double get totalRevenue;
  @override
  double get currentMonthRevenue;
  @override
  double get previousMonthRevenue;
  @override
  double get growthPercent;
  @override
  Map<String, double> get revenueByProduct;
  @override
  Map<String, double> get revenueByPlan;

  /// Create a copy of RevenueAnalytics
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RevenueAnalyticsImplCopyWith<_$RevenueAnalyticsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ProductUsageStats _$ProductUsageStatsFromJson(Map<String, dynamic> json) {
  return _ProductUsageStats.fromJson(json);
}

/// @nodoc
mixin _$ProductUsageStats {
  String get productId => throw _privateConstructorUsedError;
  String get productName => throw _privateConstructorUsedError;
  int get activeUsers => throw _privateConstructorUsedError;
  int get totalClients => throw _privateConstructorUsedError;
  int get activeSubscriptions => throw _privateConstructorUsedError;
  double get revenue => throw _privateConstructorUsedError;
  List<AnalyticsDataPoint> get usageOverTime =>
      throw _privateConstructorUsedError;

  /// Serializes this ProductUsageStats to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ProductUsageStats
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ProductUsageStatsCopyWith<ProductUsageStats> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProductUsageStatsCopyWith<$Res> {
  factory $ProductUsageStatsCopyWith(
    ProductUsageStats value,
    $Res Function(ProductUsageStats) then,
  ) = _$ProductUsageStatsCopyWithImpl<$Res, ProductUsageStats>;
  @useResult
  $Res call({
    String productId,
    String productName,
    int activeUsers,
    int totalClients,
    int activeSubscriptions,
    double revenue,
    List<AnalyticsDataPoint> usageOverTime,
  });
}

/// @nodoc
class _$ProductUsageStatsCopyWithImpl<$Res, $Val extends ProductUsageStats>
    implements $ProductUsageStatsCopyWith<$Res> {
  _$ProductUsageStatsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ProductUsageStats
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? productId = null,
    Object? productName = null,
    Object? activeUsers = null,
    Object? totalClients = null,
    Object? activeSubscriptions = null,
    Object? revenue = null,
    Object? usageOverTime = null,
  }) {
    return _then(
      _value.copyWith(
            productId: null == productId
                ? _value.productId
                : productId // ignore: cast_nullable_to_non_nullable
                      as String,
            productName: null == productName
                ? _value.productName
                : productName // ignore: cast_nullable_to_non_nullable
                      as String,
            activeUsers: null == activeUsers
                ? _value.activeUsers
                : activeUsers // ignore: cast_nullable_to_non_nullable
                      as int,
            totalClients: null == totalClients
                ? _value.totalClients
                : totalClients // ignore: cast_nullable_to_non_nullable
                      as int,
            activeSubscriptions: null == activeSubscriptions
                ? _value.activeSubscriptions
                : activeSubscriptions // ignore: cast_nullable_to_non_nullable
                      as int,
            revenue: null == revenue
                ? _value.revenue
                : revenue // ignore: cast_nullable_to_non_nullable
                      as double,
            usageOverTime: null == usageOverTime
                ? _value.usageOverTime
                : usageOverTime // ignore: cast_nullable_to_non_nullable
                      as List<AnalyticsDataPoint>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ProductUsageStatsImplCopyWith<$Res>
    implements $ProductUsageStatsCopyWith<$Res> {
  factory _$$ProductUsageStatsImplCopyWith(
    _$ProductUsageStatsImpl value,
    $Res Function(_$ProductUsageStatsImpl) then,
  ) = __$$ProductUsageStatsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String productId,
    String productName,
    int activeUsers,
    int totalClients,
    int activeSubscriptions,
    double revenue,
    List<AnalyticsDataPoint> usageOverTime,
  });
}

/// @nodoc
class __$$ProductUsageStatsImplCopyWithImpl<$Res>
    extends _$ProductUsageStatsCopyWithImpl<$Res, _$ProductUsageStatsImpl>
    implements _$$ProductUsageStatsImplCopyWith<$Res> {
  __$$ProductUsageStatsImplCopyWithImpl(
    _$ProductUsageStatsImpl _value,
    $Res Function(_$ProductUsageStatsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ProductUsageStats
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? productId = null,
    Object? productName = null,
    Object? activeUsers = null,
    Object? totalClients = null,
    Object? activeSubscriptions = null,
    Object? revenue = null,
    Object? usageOverTime = null,
  }) {
    return _then(
      _$ProductUsageStatsImpl(
        productId: null == productId
            ? _value.productId
            : productId // ignore: cast_nullable_to_non_nullable
                  as String,
        productName: null == productName
            ? _value.productName
            : productName // ignore: cast_nullable_to_non_nullable
                  as String,
        activeUsers: null == activeUsers
            ? _value.activeUsers
            : activeUsers // ignore: cast_nullable_to_non_nullable
                  as int,
        totalClients: null == totalClients
            ? _value.totalClients
            : totalClients // ignore: cast_nullable_to_non_nullable
                  as int,
        activeSubscriptions: null == activeSubscriptions
            ? _value.activeSubscriptions
            : activeSubscriptions // ignore: cast_nullable_to_non_nullable
                  as int,
        revenue: null == revenue
            ? _value.revenue
            : revenue // ignore: cast_nullable_to_non_nullable
                  as double,
        usageOverTime: null == usageOverTime
            ? _value._usageOverTime
            : usageOverTime // ignore: cast_nullable_to_non_nullable
                  as List<AnalyticsDataPoint>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ProductUsageStatsImpl implements _ProductUsageStats {
  const _$ProductUsageStatsImpl({
    required this.productId,
    required this.productName,
    required this.activeUsers,
    required this.totalClients,
    required this.activeSubscriptions,
    required this.revenue,
    required final List<AnalyticsDataPoint> usageOverTime,
  }) : _usageOverTime = usageOverTime;

  factory _$ProductUsageStatsImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProductUsageStatsImplFromJson(json);

  @override
  final String productId;
  @override
  final String productName;
  @override
  final int activeUsers;
  @override
  final int totalClients;
  @override
  final int activeSubscriptions;
  @override
  final double revenue;
  final List<AnalyticsDataPoint> _usageOverTime;
  @override
  List<AnalyticsDataPoint> get usageOverTime {
    if (_usageOverTime is EqualUnmodifiableListView) return _usageOverTime;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_usageOverTime);
  }

  @override
  String toString() {
    return 'ProductUsageStats(productId: $productId, productName: $productName, activeUsers: $activeUsers, totalClients: $totalClients, activeSubscriptions: $activeSubscriptions, revenue: $revenue, usageOverTime: $usageOverTime)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProductUsageStatsImpl &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.productName, productName) ||
                other.productName == productName) &&
            (identical(other.activeUsers, activeUsers) ||
                other.activeUsers == activeUsers) &&
            (identical(other.totalClients, totalClients) ||
                other.totalClients == totalClients) &&
            (identical(other.activeSubscriptions, activeSubscriptions) ||
                other.activeSubscriptions == activeSubscriptions) &&
            (identical(other.revenue, revenue) || other.revenue == revenue) &&
            const DeepCollectionEquality().equals(
              other._usageOverTime,
              _usageOverTime,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    productId,
    productName,
    activeUsers,
    totalClients,
    activeSubscriptions,
    revenue,
    const DeepCollectionEquality().hash(_usageOverTime),
  );

  /// Create a copy of ProductUsageStats
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ProductUsageStatsImplCopyWith<_$ProductUsageStatsImpl> get copyWith =>
      __$$ProductUsageStatsImplCopyWithImpl<_$ProductUsageStatsImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ProductUsageStatsImplToJson(this);
  }
}

abstract class _ProductUsageStats implements ProductUsageStats {
  const factory _ProductUsageStats({
    required final String productId,
    required final String productName,
    required final int activeUsers,
    required final int totalClients,
    required final int activeSubscriptions,
    required final double revenue,
    required final List<AnalyticsDataPoint> usageOverTime,
  }) = _$ProductUsageStatsImpl;

  factory _ProductUsageStats.fromJson(Map<String, dynamic> json) =
      _$ProductUsageStatsImpl.fromJson;

  @override
  String get productId;
  @override
  String get productName;
  @override
  int get activeUsers;
  @override
  int get totalClients;
  @override
  int get activeSubscriptions;
  @override
  double get revenue;
  @override
  List<AnalyticsDataPoint> get usageOverTime;

  /// Create a copy of ProductUsageStats
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProductUsageStatsImplCopyWith<_$ProductUsageStatsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AnalyticsSummary _$AnalyticsSummaryFromJson(Map<String, dynamic> json) {
  return _AnalyticsSummary.fromJson(json);
}

/// @nodoc
mixin _$AnalyticsSummary {
  GrowthAnalytics get growth => throw _privateConstructorUsedError;
  UsageAnalytics get usage => throw _privateConstructorUsedError;
  RevenueAnalytics get revenue => throw _privateConstructorUsedError;
  List<ProductUsageStats> get productStats =>
      throw _privateConstructorUsedError;
  DateTime get fromDate => throw _privateConstructorUsedError;
  DateTime get toDate => throw _privateConstructorUsedError;
  AnalyticsPeriod get period => throw _privateConstructorUsedError;

  /// Serializes this AnalyticsSummary to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AnalyticsSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AnalyticsSummaryCopyWith<AnalyticsSummary> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AnalyticsSummaryCopyWith<$Res> {
  factory $AnalyticsSummaryCopyWith(
    AnalyticsSummary value,
    $Res Function(AnalyticsSummary) then,
  ) = _$AnalyticsSummaryCopyWithImpl<$Res, AnalyticsSummary>;
  @useResult
  $Res call({
    GrowthAnalytics growth,
    UsageAnalytics usage,
    RevenueAnalytics revenue,
    List<ProductUsageStats> productStats,
    DateTime fromDate,
    DateTime toDate,
    AnalyticsPeriod period,
  });

  $GrowthAnalyticsCopyWith<$Res> get growth;
  $UsageAnalyticsCopyWith<$Res> get usage;
  $RevenueAnalyticsCopyWith<$Res> get revenue;
}

/// @nodoc
class _$AnalyticsSummaryCopyWithImpl<$Res, $Val extends AnalyticsSummary>
    implements $AnalyticsSummaryCopyWith<$Res> {
  _$AnalyticsSummaryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AnalyticsSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? growth = null,
    Object? usage = null,
    Object? revenue = null,
    Object? productStats = null,
    Object? fromDate = null,
    Object? toDate = null,
    Object? period = null,
  }) {
    return _then(
      _value.copyWith(
            growth: null == growth
                ? _value.growth
                : growth // ignore: cast_nullable_to_non_nullable
                      as GrowthAnalytics,
            usage: null == usage
                ? _value.usage
                : usage // ignore: cast_nullable_to_non_nullable
                      as UsageAnalytics,
            revenue: null == revenue
                ? _value.revenue
                : revenue // ignore: cast_nullable_to_non_nullable
                      as RevenueAnalytics,
            productStats: null == productStats
                ? _value.productStats
                : productStats // ignore: cast_nullable_to_non_nullable
                      as List<ProductUsageStats>,
            fromDate: null == fromDate
                ? _value.fromDate
                : fromDate // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            toDate: null == toDate
                ? _value.toDate
                : toDate // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            period: null == period
                ? _value.period
                : period // ignore: cast_nullable_to_non_nullable
                      as AnalyticsPeriod,
          )
          as $Val,
    );
  }

  /// Create a copy of AnalyticsSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $GrowthAnalyticsCopyWith<$Res> get growth {
    return $GrowthAnalyticsCopyWith<$Res>(_value.growth, (value) {
      return _then(_value.copyWith(growth: value) as $Val);
    });
  }

  /// Create a copy of AnalyticsSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UsageAnalyticsCopyWith<$Res> get usage {
    return $UsageAnalyticsCopyWith<$Res>(_value.usage, (value) {
      return _then(_value.copyWith(usage: value) as $Val);
    });
  }

  /// Create a copy of AnalyticsSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $RevenueAnalyticsCopyWith<$Res> get revenue {
    return $RevenueAnalyticsCopyWith<$Res>(_value.revenue, (value) {
      return _then(_value.copyWith(revenue: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AnalyticsSummaryImplCopyWith<$Res>
    implements $AnalyticsSummaryCopyWith<$Res> {
  factory _$$AnalyticsSummaryImplCopyWith(
    _$AnalyticsSummaryImpl value,
    $Res Function(_$AnalyticsSummaryImpl) then,
  ) = __$$AnalyticsSummaryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    GrowthAnalytics growth,
    UsageAnalytics usage,
    RevenueAnalytics revenue,
    List<ProductUsageStats> productStats,
    DateTime fromDate,
    DateTime toDate,
    AnalyticsPeriod period,
  });

  @override
  $GrowthAnalyticsCopyWith<$Res> get growth;
  @override
  $UsageAnalyticsCopyWith<$Res> get usage;
  @override
  $RevenueAnalyticsCopyWith<$Res> get revenue;
}

/// @nodoc
class __$$AnalyticsSummaryImplCopyWithImpl<$Res>
    extends _$AnalyticsSummaryCopyWithImpl<$Res, _$AnalyticsSummaryImpl>
    implements _$$AnalyticsSummaryImplCopyWith<$Res> {
  __$$AnalyticsSummaryImplCopyWithImpl(
    _$AnalyticsSummaryImpl _value,
    $Res Function(_$AnalyticsSummaryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AnalyticsSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? growth = null,
    Object? usage = null,
    Object? revenue = null,
    Object? productStats = null,
    Object? fromDate = null,
    Object? toDate = null,
    Object? period = null,
  }) {
    return _then(
      _$AnalyticsSummaryImpl(
        growth: null == growth
            ? _value.growth
            : growth // ignore: cast_nullable_to_non_nullable
                  as GrowthAnalytics,
        usage: null == usage
            ? _value.usage
            : usage // ignore: cast_nullable_to_non_nullable
                  as UsageAnalytics,
        revenue: null == revenue
            ? _value.revenue
            : revenue // ignore: cast_nullable_to_non_nullable
                  as RevenueAnalytics,
        productStats: null == productStats
            ? _value._productStats
            : productStats // ignore: cast_nullable_to_non_nullable
                  as List<ProductUsageStats>,
        fromDate: null == fromDate
            ? _value.fromDate
            : fromDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        toDate: null == toDate
            ? _value.toDate
            : toDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        period: null == period
            ? _value.period
            : period // ignore: cast_nullable_to_non_nullable
                  as AnalyticsPeriod,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AnalyticsSummaryImpl implements _AnalyticsSummary {
  const _$AnalyticsSummaryImpl({
    required this.growth,
    required this.usage,
    required this.revenue,
    required final List<ProductUsageStats> productStats,
    required this.fromDate,
    required this.toDate,
    required this.period,
  }) : _productStats = productStats;

  factory _$AnalyticsSummaryImpl.fromJson(Map<String, dynamic> json) =>
      _$$AnalyticsSummaryImplFromJson(json);

  @override
  final GrowthAnalytics growth;
  @override
  final UsageAnalytics usage;
  @override
  final RevenueAnalytics revenue;
  final List<ProductUsageStats> _productStats;
  @override
  List<ProductUsageStats> get productStats {
    if (_productStats is EqualUnmodifiableListView) return _productStats;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_productStats);
  }

  @override
  final DateTime fromDate;
  @override
  final DateTime toDate;
  @override
  final AnalyticsPeriod period;

  @override
  String toString() {
    return 'AnalyticsSummary(growth: $growth, usage: $usage, revenue: $revenue, productStats: $productStats, fromDate: $fromDate, toDate: $toDate, period: $period)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AnalyticsSummaryImpl &&
            (identical(other.growth, growth) || other.growth == growth) &&
            (identical(other.usage, usage) || other.usage == usage) &&
            (identical(other.revenue, revenue) || other.revenue == revenue) &&
            const DeepCollectionEquality().equals(
              other._productStats,
              _productStats,
            ) &&
            (identical(other.fromDate, fromDate) ||
                other.fromDate == fromDate) &&
            (identical(other.toDate, toDate) || other.toDate == toDate) &&
            (identical(other.period, period) || other.period == period));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    growth,
    usage,
    revenue,
    const DeepCollectionEquality().hash(_productStats),
    fromDate,
    toDate,
    period,
  );

  /// Create a copy of AnalyticsSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AnalyticsSummaryImplCopyWith<_$AnalyticsSummaryImpl> get copyWith =>
      __$$AnalyticsSummaryImplCopyWithImpl<_$AnalyticsSummaryImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AnalyticsSummaryImplToJson(this);
  }
}

abstract class _AnalyticsSummary implements AnalyticsSummary {
  const factory _AnalyticsSummary({
    required final GrowthAnalytics growth,
    required final UsageAnalytics usage,
    required final RevenueAnalytics revenue,
    required final List<ProductUsageStats> productStats,
    required final DateTime fromDate,
    required final DateTime toDate,
    required final AnalyticsPeriod period,
  }) = _$AnalyticsSummaryImpl;

  factory _AnalyticsSummary.fromJson(Map<String, dynamic> json) =
      _$AnalyticsSummaryImpl.fromJson;

  @override
  GrowthAnalytics get growth;
  @override
  UsageAnalytics get usage;
  @override
  RevenueAnalytics get revenue;
  @override
  List<ProductUsageStats> get productStats;
  @override
  DateTime get fromDate;
  @override
  DateTime get toDate;
  @override
  AnalyticsPeriod get period;

  /// Create a copy of AnalyticsSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AnalyticsSummaryImplCopyWith<_$AnalyticsSummaryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
