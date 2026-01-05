// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audit_log_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

AuditLogModel _$AuditLogModelFromJson(Map<String, dynamic> json) {
  return _AuditLogModel.fromJson(json);
}

/// @nodoc
mixin _$AuditLogModel {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_id')
  String? get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_name')
  String? get userName => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_email')
  String? get userEmail => throw _privateConstructorUsedError;
  String get action => throw _privateConstructorUsedError;
  @JsonKey(name: 'entity_type')
  String get entityType => throw _privateConstructorUsedError;
  @JsonKey(name: 'entity_id')
  String? get entityId => throw _privateConstructorUsedError;
  @JsonKey(name: 'entity_name')
  String? get entityName => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  @JsonKey(name: 'old_values')
  Map<String, dynamic>? get oldValues => throw _privateConstructorUsedError;
  @JsonKey(name: 'new_values')
  Map<String, dynamic>? get newValues => throw _privateConstructorUsedError;
  @JsonKey(name: 'ip_address')
  String? get ipAddress => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_agent')
  String? get userAgent => throw _privateConstructorUsedError;
  Map<String, dynamic>? get metadata => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime get createdAt => throw _privateConstructorUsedError;

  /// Serializes this AuditLogModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AuditLogModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AuditLogModelCopyWith<AuditLogModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuditLogModelCopyWith<$Res> {
  factory $AuditLogModelCopyWith(
    AuditLogModel value,
    $Res Function(AuditLogModel) then,
  ) = _$AuditLogModelCopyWithImpl<$Res, AuditLogModel>;
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'user_id') String? userId,
    @JsonKey(name: 'user_name') String? userName,
    @JsonKey(name: 'user_email') String? userEmail,
    String action,
    @JsonKey(name: 'entity_type') String entityType,
    @JsonKey(name: 'entity_id') String? entityId,
    @JsonKey(name: 'entity_name') String? entityName,
    String? description,
    @JsonKey(name: 'old_values') Map<String, dynamic>? oldValues,
    @JsonKey(name: 'new_values') Map<String, dynamic>? newValues,
    @JsonKey(name: 'ip_address') String? ipAddress,
    @JsonKey(name: 'user_agent') String? userAgent,
    Map<String, dynamic>? metadata,
    @JsonKey(name: 'created_at') DateTime createdAt,
  });
}

/// @nodoc
class _$AuditLogModelCopyWithImpl<$Res, $Val extends AuditLogModel>
    implements $AuditLogModelCopyWith<$Res> {
  _$AuditLogModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuditLogModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = freezed,
    Object? userName = freezed,
    Object? userEmail = freezed,
    Object? action = null,
    Object? entityType = null,
    Object? entityId = freezed,
    Object? entityName = freezed,
    Object? description = freezed,
    Object? oldValues = freezed,
    Object? newValues = freezed,
    Object? ipAddress = freezed,
    Object? userAgent = freezed,
    Object? metadata = freezed,
    Object? createdAt = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            userId: freezed == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String?,
            userName: freezed == userName
                ? _value.userName
                : userName // ignore: cast_nullable_to_non_nullable
                      as String?,
            userEmail: freezed == userEmail
                ? _value.userEmail
                : userEmail // ignore: cast_nullable_to_non_nullable
                      as String?,
            action: null == action
                ? _value.action
                : action // ignore: cast_nullable_to_non_nullable
                      as String,
            entityType: null == entityType
                ? _value.entityType
                : entityType // ignore: cast_nullable_to_non_nullable
                      as String,
            entityId: freezed == entityId
                ? _value.entityId
                : entityId // ignore: cast_nullable_to_non_nullable
                      as String?,
            entityName: freezed == entityName
                ? _value.entityName
                : entityName // ignore: cast_nullable_to_non_nullable
                      as String?,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            oldValues: freezed == oldValues
                ? _value.oldValues
                : oldValues // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>?,
            newValues: freezed == newValues
                ? _value.newValues
                : newValues // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>?,
            ipAddress: freezed == ipAddress
                ? _value.ipAddress
                : ipAddress // ignore: cast_nullable_to_non_nullable
                      as String?,
            userAgent: freezed == userAgent
                ? _value.userAgent
                : userAgent // ignore: cast_nullable_to_non_nullable
                      as String?,
            metadata: freezed == metadata
                ? _value.metadata
                : metadata // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>?,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AuditLogModelImplCopyWith<$Res>
    implements $AuditLogModelCopyWith<$Res> {
  factory _$$AuditLogModelImplCopyWith(
    _$AuditLogModelImpl value,
    $Res Function(_$AuditLogModelImpl) then,
  ) = __$$AuditLogModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'user_id') String? userId,
    @JsonKey(name: 'user_name') String? userName,
    @JsonKey(name: 'user_email') String? userEmail,
    String action,
    @JsonKey(name: 'entity_type') String entityType,
    @JsonKey(name: 'entity_id') String? entityId,
    @JsonKey(name: 'entity_name') String? entityName,
    String? description,
    @JsonKey(name: 'old_values') Map<String, dynamic>? oldValues,
    @JsonKey(name: 'new_values') Map<String, dynamic>? newValues,
    @JsonKey(name: 'ip_address') String? ipAddress,
    @JsonKey(name: 'user_agent') String? userAgent,
    Map<String, dynamic>? metadata,
    @JsonKey(name: 'created_at') DateTime createdAt,
  });
}

/// @nodoc
class __$$AuditLogModelImplCopyWithImpl<$Res>
    extends _$AuditLogModelCopyWithImpl<$Res, _$AuditLogModelImpl>
    implements _$$AuditLogModelImplCopyWith<$Res> {
  __$$AuditLogModelImplCopyWithImpl(
    _$AuditLogModelImpl _value,
    $Res Function(_$AuditLogModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuditLogModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = freezed,
    Object? userName = freezed,
    Object? userEmail = freezed,
    Object? action = null,
    Object? entityType = null,
    Object? entityId = freezed,
    Object? entityName = freezed,
    Object? description = freezed,
    Object? oldValues = freezed,
    Object? newValues = freezed,
    Object? ipAddress = freezed,
    Object? userAgent = freezed,
    Object? metadata = freezed,
    Object? createdAt = null,
  }) {
    return _then(
      _$AuditLogModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        userId: freezed == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String?,
        userName: freezed == userName
            ? _value.userName
            : userName // ignore: cast_nullable_to_non_nullable
                  as String?,
        userEmail: freezed == userEmail
            ? _value.userEmail
            : userEmail // ignore: cast_nullable_to_non_nullable
                  as String?,
        action: null == action
            ? _value.action
            : action // ignore: cast_nullable_to_non_nullable
                  as String,
        entityType: null == entityType
            ? _value.entityType
            : entityType // ignore: cast_nullable_to_non_nullable
                  as String,
        entityId: freezed == entityId
            ? _value.entityId
            : entityId // ignore: cast_nullable_to_non_nullable
                  as String?,
        entityName: freezed == entityName
            ? _value.entityName
            : entityName // ignore: cast_nullable_to_non_nullable
                  as String?,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        oldValues: freezed == oldValues
            ? _value._oldValues
            : oldValues // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
        newValues: freezed == newValues
            ? _value._newValues
            : newValues // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
        ipAddress: freezed == ipAddress
            ? _value.ipAddress
            : ipAddress // ignore: cast_nullable_to_non_nullable
                  as String?,
        userAgent: freezed == userAgent
            ? _value.userAgent
            : userAgent // ignore: cast_nullable_to_non_nullable
                  as String?,
        metadata: freezed == metadata
            ? _value._metadata
            : metadata // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AuditLogModelImpl extends _AuditLogModel {
  const _$AuditLogModelImpl({
    required this.id,
    @JsonKey(name: 'user_id') this.userId,
    @JsonKey(name: 'user_name') this.userName,
    @JsonKey(name: 'user_email') this.userEmail,
    required this.action,
    @JsonKey(name: 'entity_type') required this.entityType,
    @JsonKey(name: 'entity_id') this.entityId,
    @JsonKey(name: 'entity_name') this.entityName,
    this.description,
    @JsonKey(name: 'old_values') final Map<String, dynamic>? oldValues,
    @JsonKey(name: 'new_values') final Map<String, dynamic>? newValues,
    @JsonKey(name: 'ip_address') this.ipAddress,
    @JsonKey(name: 'user_agent') this.userAgent,
    final Map<String, dynamic>? metadata,
    @JsonKey(name: 'created_at') required this.createdAt,
  }) : _oldValues = oldValues,
       _newValues = newValues,
       _metadata = metadata,
       super._();

  factory _$AuditLogModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AuditLogModelImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'user_id')
  final String? userId;
  @override
  @JsonKey(name: 'user_name')
  final String? userName;
  @override
  @JsonKey(name: 'user_email')
  final String? userEmail;
  @override
  final String action;
  @override
  @JsonKey(name: 'entity_type')
  final String entityType;
  @override
  @JsonKey(name: 'entity_id')
  final String? entityId;
  @override
  @JsonKey(name: 'entity_name')
  final String? entityName;
  @override
  final String? description;
  final Map<String, dynamic>? _oldValues;
  @override
  @JsonKey(name: 'old_values')
  Map<String, dynamic>? get oldValues {
    final value = _oldValues;
    if (value == null) return null;
    if (_oldValues is EqualUnmodifiableMapView) return _oldValues;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  final Map<String, dynamic>? _newValues;
  @override
  @JsonKey(name: 'new_values')
  Map<String, dynamic>? get newValues {
    final value = _newValues;
    if (value == null) return null;
    if (_newValues is EqualUnmodifiableMapView) return _newValues;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  @JsonKey(name: 'ip_address')
  final String? ipAddress;
  @override
  @JsonKey(name: 'user_agent')
  final String? userAgent;
  final Map<String, dynamic>? _metadata;
  @override
  Map<String, dynamic>? get metadata {
    final value = _metadata;
    if (value == null) return null;
    if (_metadata is EqualUnmodifiableMapView) return _metadata;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  @JsonKey(name: 'created_at')
  final DateTime createdAt;

  @override
  String toString() {
    return 'AuditLogModel(id: $id, userId: $userId, userName: $userName, userEmail: $userEmail, action: $action, entityType: $entityType, entityId: $entityId, entityName: $entityName, description: $description, oldValues: $oldValues, newValues: $newValues, ipAddress: $ipAddress, userAgent: $userAgent, metadata: $metadata, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuditLogModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.userEmail, userEmail) ||
                other.userEmail == userEmail) &&
            (identical(other.action, action) || other.action == action) &&
            (identical(other.entityType, entityType) ||
                other.entityType == entityType) &&
            (identical(other.entityId, entityId) ||
                other.entityId == entityId) &&
            (identical(other.entityName, entityName) ||
                other.entityName == entityName) &&
            (identical(other.description, description) ||
                other.description == description) &&
            const DeepCollectionEquality().equals(
              other._oldValues,
              _oldValues,
            ) &&
            const DeepCollectionEquality().equals(
              other._newValues,
              _newValues,
            ) &&
            (identical(other.ipAddress, ipAddress) ||
                other.ipAddress == ipAddress) &&
            (identical(other.userAgent, userAgent) ||
                other.userAgent == userAgent) &&
            const DeepCollectionEquality().equals(other._metadata, _metadata) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    userId,
    userName,
    userEmail,
    action,
    entityType,
    entityId,
    entityName,
    description,
    const DeepCollectionEquality().hash(_oldValues),
    const DeepCollectionEquality().hash(_newValues),
    ipAddress,
    userAgent,
    const DeepCollectionEquality().hash(_metadata),
    createdAt,
  );

  /// Create a copy of AuditLogModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AuditLogModelImplCopyWith<_$AuditLogModelImpl> get copyWith =>
      __$$AuditLogModelImplCopyWithImpl<_$AuditLogModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AuditLogModelImplToJson(this);
  }
}

abstract class _AuditLogModel extends AuditLogModel {
  const factory _AuditLogModel({
    required final String id,
    @JsonKey(name: 'user_id') final String? userId,
    @JsonKey(name: 'user_name') final String? userName,
    @JsonKey(name: 'user_email') final String? userEmail,
    required final String action,
    @JsonKey(name: 'entity_type') required final String entityType,
    @JsonKey(name: 'entity_id') final String? entityId,
    @JsonKey(name: 'entity_name') final String? entityName,
    final String? description,
    @JsonKey(name: 'old_values') final Map<String, dynamic>? oldValues,
    @JsonKey(name: 'new_values') final Map<String, dynamic>? newValues,
    @JsonKey(name: 'ip_address') final String? ipAddress,
    @JsonKey(name: 'user_agent') final String? userAgent,
    final Map<String, dynamic>? metadata,
    @JsonKey(name: 'created_at') required final DateTime createdAt,
  }) = _$AuditLogModelImpl;
  const _AuditLogModel._() : super._();

  factory _AuditLogModel.fromJson(Map<String, dynamic> json) =
      _$AuditLogModelImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'user_id')
  String? get userId;
  @override
  @JsonKey(name: 'user_name')
  String? get userName;
  @override
  @JsonKey(name: 'user_email')
  String? get userEmail;
  @override
  String get action;
  @override
  @JsonKey(name: 'entity_type')
  String get entityType;
  @override
  @JsonKey(name: 'entity_id')
  String? get entityId;
  @override
  @JsonKey(name: 'entity_name')
  String? get entityName;
  @override
  String? get description;
  @override
  @JsonKey(name: 'old_values')
  Map<String, dynamic>? get oldValues;
  @override
  @JsonKey(name: 'new_values')
  Map<String, dynamic>? get newValues;
  @override
  @JsonKey(name: 'ip_address')
  String? get ipAddress;
  @override
  @JsonKey(name: 'user_agent')
  String? get userAgent;
  @override
  Map<String, dynamic>? get metadata;
  @override
  @JsonKey(name: 'created_at')
  DateTime get createdAt;

  /// Create a copy of AuditLogModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AuditLogModelImplCopyWith<_$AuditLogModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$AuditLogFilter {
  String? get userId => throw _privateConstructorUsedError;
  String? get action => throw _privateConstructorUsedError;
  String? get entityType => throw _privateConstructorUsedError;
  String? get entityId => throw _privateConstructorUsedError;
  DateTime? get fromDate => throw _privateConstructorUsedError;
  DateTime? get toDate => throw _privateConstructorUsedError;
  String? get searchQuery => throw _privateConstructorUsedError;

  /// Create a copy of AuditLogFilter
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AuditLogFilterCopyWith<AuditLogFilter> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuditLogFilterCopyWith<$Res> {
  factory $AuditLogFilterCopyWith(
    AuditLogFilter value,
    $Res Function(AuditLogFilter) then,
  ) = _$AuditLogFilterCopyWithImpl<$Res, AuditLogFilter>;
  @useResult
  $Res call({
    String? userId,
    String? action,
    String? entityType,
    String? entityId,
    DateTime? fromDate,
    DateTime? toDate,
    String? searchQuery,
  });
}

/// @nodoc
class _$AuditLogFilterCopyWithImpl<$Res, $Val extends AuditLogFilter>
    implements $AuditLogFilterCopyWith<$Res> {
  _$AuditLogFilterCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuditLogFilter
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = freezed,
    Object? action = freezed,
    Object? entityType = freezed,
    Object? entityId = freezed,
    Object? fromDate = freezed,
    Object? toDate = freezed,
    Object? searchQuery = freezed,
  }) {
    return _then(
      _value.copyWith(
            userId: freezed == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String?,
            action: freezed == action
                ? _value.action
                : action // ignore: cast_nullable_to_non_nullable
                      as String?,
            entityType: freezed == entityType
                ? _value.entityType
                : entityType // ignore: cast_nullable_to_non_nullable
                      as String?,
            entityId: freezed == entityId
                ? _value.entityId
                : entityId // ignore: cast_nullable_to_non_nullable
                      as String?,
            fromDate: freezed == fromDate
                ? _value.fromDate
                : fromDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            toDate: freezed == toDate
                ? _value.toDate
                : toDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            searchQuery: freezed == searchQuery
                ? _value.searchQuery
                : searchQuery // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AuditLogFilterImplCopyWith<$Res>
    implements $AuditLogFilterCopyWith<$Res> {
  factory _$$AuditLogFilterImplCopyWith(
    _$AuditLogFilterImpl value,
    $Res Function(_$AuditLogFilterImpl) then,
  ) = __$$AuditLogFilterImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? userId,
    String? action,
    String? entityType,
    String? entityId,
    DateTime? fromDate,
    DateTime? toDate,
    String? searchQuery,
  });
}

/// @nodoc
class __$$AuditLogFilterImplCopyWithImpl<$Res>
    extends _$AuditLogFilterCopyWithImpl<$Res, _$AuditLogFilterImpl>
    implements _$$AuditLogFilterImplCopyWith<$Res> {
  __$$AuditLogFilterImplCopyWithImpl(
    _$AuditLogFilterImpl _value,
    $Res Function(_$AuditLogFilterImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuditLogFilter
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = freezed,
    Object? action = freezed,
    Object? entityType = freezed,
    Object? entityId = freezed,
    Object? fromDate = freezed,
    Object? toDate = freezed,
    Object? searchQuery = freezed,
  }) {
    return _then(
      _$AuditLogFilterImpl(
        userId: freezed == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String?,
        action: freezed == action
            ? _value.action
            : action // ignore: cast_nullable_to_non_nullable
                  as String?,
        entityType: freezed == entityType
            ? _value.entityType
            : entityType // ignore: cast_nullable_to_non_nullable
                  as String?,
        entityId: freezed == entityId
            ? _value.entityId
            : entityId // ignore: cast_nullable_to_non_nullable
                  as String?,
        fromDate: freezed == fromDate
            ? _value.fromDate
            : fromDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        toDate: freezed == toDate
            ? _value.toDate
            : toDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        searchQuery: freezed == searchQuery
            ? _value.searchQuery
            : searchQuery // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$AuditLogFilterImpl implements _AuditLogFilter {
  const _$AuditLogFilterImpl({
    this.userId,
    this.action,
    this.entityType,
    this.entityId,
    this.fromDate,
    this.toDate,
    this.searchQuery,
  });

  @override
  final String? userId;
  @override
  final String? action;
  @override
  final String? entityType;
  @override
  final String? entityId;
  @override
  final DateTime? fromDate;
  @override
  final DateTime? toDate;
  @override
  final String? searchQuery;

  @override
  String toString() {
    return 'AuditLogFilter(userId: $userId, action: $action, entityType: $entityType, entityId: $entityId, fromDate: $fromDate, toDate: $toDate, searchQuery: $searchQuery)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuditLogFilterImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.action, action) || other.action == action) &&
            (identical(other.entityType, entityType) ||
                other.entityType == entityType) &&
            (identical(other.entityId, entityId) ||
                other.entityId == entityId) &&
            (identical(other.fromDate, fromDate) ||
                other.fromDate == fromDate) &&
            (identical(other.toDate, toDate) || other.toDate == toDate) &&
            (identical(other.searchQuery, searchQuery) ||
                other.searchQuery == searchQuery));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    userId,
    action,
    entityType,
    entityId,
    fromDate,
    toDate,
    searchQuery,
  );

  /// Create a copy of AuditLogFilter
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AuditLogFilterImplCopyWith<_$AuditLogFilterImpl> get copyWith =>
      __$$AuditLogFilterImplCopyWithImpl<_$AuditLogFilterImpl>(
        this,
        _$identity,
      );
}

abstract class _AuditLogFilter implements AuditLogFilter {
  const factory _AuditLogFilter({
    final String? userId,
    final String? action,
    final String? entityType,
    final String? entityId,
    final DateTime? fromDate,
    final DateTime? toDate,
    final String? searchQuery,
  }) = _$AuditLogFilterImpl;

  @override
  String? get userId;
  @override
  String? get action;
  @override
  String? get entityType;
  @override
  String? get entityId;
  @override
  DateTime? get fromDate;
  @override
  DateTime? get toDate;
  @override
  String? get searchQuery;

  /// Create a copy of AuditLogFilter
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AuditLogFilterImplCopyWith<_$AuditLogFilterImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
