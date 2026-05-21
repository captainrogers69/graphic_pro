import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Query$GetUserProfile {
  Query$GetUserProfile({
    required this.GetUserProfile,
    this.$__typename = 'Query',
  });

  factory Query$GetUserProfile.fromJson(Map<String, dynamic> json) {
    final l$GetUserProfile = json['GetUserProfile'];
    final l$$__typename = json['__typename'];
    return Query$GetUserProfile(
      GetUserProfile: Query$GetUserProfile$GetUserProfile.fromJson(
          (l$GetUserProfile as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$GetUserProfile$GetUserProfile GetUserProfile;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$GetUserProfile = GetUserProfile;
    _resultData['GetUserProfile'] = l$GetUserProfile.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$GetUserProfile = GetUserProfile;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$GetUserProfile,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$GetUserProfile) || runtimeType != other.runtimeType) {
      return false;
    }
    final l$GetUserProfile = GetUserProfile;
    final lOther$GetUserProfile = other.GetUserProfile;
    if (l$GetUserProfile != lOther$GetUserProfile) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$GetUserProfile on Query$GetUserProfile {
  CopyWith$Query$GetUserProfile<Query$GetUserProfile> get copyWith =>
      CopyWith$Query$GetUserProfile(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetUserProfile<TRes> {
  factory CopyWith$Query$GetUserProfile(
    Query$GetUserProfile instance,
    TRes Function(Query$GetUserProfile) then,
  ) = _CopyWithImpl$Query$GetUserProfile;

  factory CopyWith$Query$GetUserProfile.stub(TRes res) =
      _CopyWithStubImpl$Query$GetUserProfile;

  TRes call({
    Query$GetUserProfile$GetUserProfile? GetUserProfile,
    String? $__typename,
  });
  CopyWith$Query$GetUserProfile$GetUserProfile<TRes> get GetUserProfile;
}

class _CopyWithImpl$Query$GetUserProfile<TRes>
    implements CopyWith$Query$GetUserProfile<TRes> {
  _CopyWithImpl$Query$GetUserProfile(
    this._instance,
    this._then,
  );

  final Query$GetUserProfile _instance;

  final TRes Function(Query$GetUserProfile) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? GetUserProfile = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$GetUserProfile(
        GetUserProfile: GetUserProfile == _undefined || GetUserProfile == null
            ? _instance.GetUserProfile
            : (GetUserProfile as Query$GetUserProfile$GetUserProfile),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$GetUserProfile$GetUserProfile<TRes> get GetUserProfile {
    final local$GetUserProfile = _instance.GetUserProfile;
    return CopyWith$Query$GetUserProfile$GetUserProfile(
        local$GetUserProfile, (e) => call(GetUserProfile: e));
  }
}

class _CopyWithStubImpl$Query$GetUserProfile<TRes>
    implements CopyWith$Query$GetUserProfile<TRes> {
  _CopyWithStubImpl$Query$GetUserProfile(this._res);

  TRes _res;

  call({
    Query$GetUserProfile$GetUserProfile? GetUserProfile,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$GetUserProfile$GetUserProfile<TRes> get GetUserProfile =>
      CopyWith$Query$GetUserProfile$GetUserProfile.stub(_res);
}

const documentNodeQueryGetUserProfile = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.query,
    name: NameNode(value: 'GetUserProfile'),
    variableDefinitions: [],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'GetUserProfile'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: SelectionSetNode(selections: [
          FieldNode(
            name: NameNode(value: 'message'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
          FieldNode(
            name: NameNode(value: 'status'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
          FieldNode(
            name: NameNode(value: 'data'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: SelectionSetNode(selections: [
              FieldNode(
                name: NameNode(value: 'access_token'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'active_role'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'already_exists'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'dob'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'email'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'first_name'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'gender'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'has_participated_survey'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'id'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'is_business'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'is_business_profile_verified'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'is_email_verified'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'is_mobile_verified'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'is_profile_created'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'is_talent'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'is_talent_verified'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'last_name'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'participation_status'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'phone_number'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'profile_picture_url'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'profile_username'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'refresh_token'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'secondary_roles'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'terms_conditions'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'user_role'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: '__typename'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
            ]),
          ),
          FieldNode(
            name: NameNode(value: '__typename'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
        ]),
      ),
      FieldNode(
        name: NameNode(value: '__typename'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
    ]),
  ),
]);
Query$GetUserProfile _parserFn$Query$GetUserProfile(
        Map<String, dynamic> data) =>
    Query$GetUserProfile.fromJson(data);
typedef OnQueryComplete$Query$GetUserProfile = FutureOr<void> Function(
  Map<String, dynamic>?,
  Query$GetUserProfile?,
);

class Options$Query$GetUserProfile
    extends graphql.QueryOptions<Query$GetUserProfile> {
  Options$Query$GetUserProfile({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetUserProfile? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$GetUserProfile? onComplete,
    graphql.OnQueryError? onError,
  })  : onCompleteWithParsed = onComplete,
        super(
          operationName: operationName,
          fetchPolicy: fetchPolicy,
          errorPolicy: errorPolicy,
          cacheRereadPolicy: cacheRereadPolicy,
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
          pollInterval: pollInterval,
          context: context,
          onComplete: onComplete == null
              ? null
              : (data) => onComplete(
                    data,
                    data == null ? null : _parserFn$Query$GetUserProfile(data),
                  ),
          onError: onError,
          document: documentNodeQueryGetUserProfile,
          parserFn: _parserFn$Query$GetUserProfile,
        );

  final OnQueryComplete$Query$GetUserProfile? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onComplete == null
            ? super.properties
            : super.properties.where((property) => property != onComplete),
        onCompleteWithParsed,
      ];
}

class WatchOptions$Query$GetUserProfile
    extends graphql.WatchQueryOptions<Query$GetUserProfile> {
  WatchOptions$Query$GetUserProfile({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetUserProfile? typedOptimisticResult,
    graphql.Context? context,
    Duration? pollInterval,
    bool? eagerlyFetchResults,
    bool carryForwardDataOnException = true,
    bool fetchResults = false,
  }) : super(
          operationName: operationName,
          fetchPolicy: fetchPolicy,
          errorPolicy: errorPolicy,
          cacheRereadPolicy: cacheRereadPolicy,
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
          context: context,
          document: documentNodeQueryGetUserProfile,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Query$GetUserProfile,
        );
}

class FetchMoreOptions$Query$GetUserProfile extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$GetUserProfile(
      {required graphql.UpdateQuery updateQuery})
      : super(
          updateQuery: updateQuery,
          document: documentNodeQueryGetUserProfile,
        );
}

extension ClientExtension$Query$GetUserProfile on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$GetUserProfile>> query$GetUserProfile(
          [Options$Query$GetUserProfile? options]) async =>
      await this.query(options ?? Options$Query$GetUserProfile());

  graphql.ObservableQuery<Query$GetUserProfile> watchQuery$GetUserProfile(
          [WatchOptions$Query$GetUserProfile? options]) =>
      this.watchQuery(options ?? WatchOptions$Query$GetUserProfile());

  void writeQuery$GetUserProfile({
    required Query$GetUserProfile data,
    bool broadcast = true,
  }) =>
      this.writeQuery(
        graphql.Request(
            operation:
                graphql.Operation(document: documentNodeQueryGetUserProfile)),
        data: data.toJson(),
        broadcast: broadcast,
      );

  Query$GetUserProfile? readQuery$GetUserProfile({bool optimistic = true}) {
    final result = this.readQuery(
      graphql.Request(
          operation:
              graphql.Operation(document: documentNodeQueryGetUserProfile)),
      optimistic: optimistic,
    );
    return result == null ? null : Query$GetUserProfile.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$GetUserProfile> useQuery$GetUserProfile(
        [Options$Query$GetUserProfile? options]) =>
    graphql_flutter.useQuery(options ?? Options$Query$GetUserProfile());
graphql.ObservableQuery<Query$GetUserProfile> useWatchQuery$GetUserProfile(
        [WatchOptions$Query$GetUserProfile? options]) =>
    graphql_flutter
        .useWatchQuery(options ?? WatchOptions$Query$GetUserProfile());

class Query$GetUserProfile$Widget
    extends graphql_flutter.Query<Query$GetUserProfile> {
  Query$GetUserProfile$Widget({
    widgets.Key? key,
    Options$Query$GetUserProfile? options,
    required graphql_flutter.QueryBuilder<Query$GetUserProfile> builder,
  }) : super(
          key: key,
          options: options ?? Options$Query$GetUserProfile(),
          builder: builder,
        );
}

class Query$GetUserProfile$GetUserProfile {
  Query$GetUserProfile$GetUserProfile({
    required this.message,
    required this.status,
    required this.data,
    this.$__typename = 'UserProfilePayload',
  });

  factory Query$GetUserProfile$GetUserProfile.fromJson(
      Map<String, dynamic> json) {
    final l$message = json['message'];
    final l$status = json['status'];
    final l$data = json['data'];
    final l$$__typename = json['__typename'];
    return Query$GetUserProfile$GetUserProfile(
      message: (l$message as String),
      status: (l$status as String),
      data: Query$GetUserProfile$GetUserProfile$data.fromJson(
          (l$data as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final String message;

  final String status;

  final Query$GetUserProfile$GetUserProfile$data data;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$message = message;
    _resultData['message'] = l$message;
    final l$status = status;
    _resultData['status'] = l$status;
    final l$data = data;
    _resultData['data'] = l$data.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$message = message;
    final l$status = status;
    final l$data = data;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$message,
      l$status,
      l$data,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$GetUserProfile$GetUserProfile) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$message = message;
    final lOther$message = other.message;
    if (l$message != lOther$message) {
      return false;
    }
    final l$status = status;
    final lOther$status = other.status;
    if (l$status != lOther$status) {
      return false;
    }
    final l$data = data;
    final lOther$data = other.data;
    if (l$data != lOther$data) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$GetUserProfile$GetUserProfile
    on Query$GetUserProfile$GetUserProfile {
  CopyWith$Query$GetUserProfile$GetUserProfile<
          Query$GetUserProfile$GetUserProfile>
      get copyWith => CopyWith$Query$GetUserProfile$GetUserProfile(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$GetUserProfile$GetUserProfile<TRes> {
  factory CopyWith$Query$GetUserProfile$GetUserProfile(
    Query$GetUserProfile$GetUserProfile instance,
    TRes Function(Query$GetUserProfile$GetUserProfile) then,
  ) = _CopyWithImpl$Query$GetUserProfile$GetUserProfile;

  factory CopyWith$Query$GetUserProfile$GetUserProfile.stub(TRes res) =
      _CopyWithStubImpl$Query$GetUserProfile$GetUserProfile;

  TRes call({
    String? message,
    String? status,
    Query$GetUserProfile$GetUserProfile$data? data,
    String? $__typename,
  });
  CopyWith$Query$GetUserProfile$GetUserProfile$data<TRes> get data;
}

class _CopyWithImpl$Query$GetUserProfile$GetUserProfile<TRes>
    implements CopyWith$Query$GetUserProfile$GetUserProfile<TRes> {
  _CopyWithImpl$Query$GetUserProfile$GetUserProfile(
    this._instance,
    this._then,
  );

  final Query$GetUserProfile$GetUserProfile _instance;

  final TRes Function(Query$GetUserProfile$GetUserProfile) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? message = _undefined,
    Object? status = _undefined,
    Object? data = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$GetUserProfile$GetUserProfile(
        message: message == _undefined || message == null
            ? _instance.message
            : (message as String),
        status: status == _undefined || status == null
            ? _instance.status
            : (status as String),
        data: data == _undefined || data == null
            ? _instance.data
            : (data as Query$GetUserProfile$GetUserProfile$data),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$GetUserProfile$GetUserProfile$data<TRes> get data {
    final local$data = _instance.data;
    return CopyWith$Query$GetUserProfile$GetUserProfile$data(
        local$data, (e) => call(data: e));
  }
}

class _CopyWithStubImpl$Query$GetUserProfile$GetUserProfile<TRes>
    implements CopyWith$Query$GetUserProfile$GetUserProfile<TRes> {
  _CopyWithStubImpl$Query$GetUserProfile$GetUserProfile(this._res);

  TRes _res;

  call({
    String? message,
    String? status,
    Query$GetUserProfile$GetUserProfile$data? data,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$GetUserProfile$GetUserProfile$data<TRes> get data =>
      CopyWith$Query$GetUserProfile$GetUserProfile$data.stub(_res);
}

class Query$GetUserProfile$GetUserProfile$data {
  Query$GetUserProfile$GetUserProfile$data({
    required this.access_token,
    required this.active_role,
    required this.already_exists,
    required this.dob,
    required this.email,
    required this.first_name,
    required this.gender,
    required this.has_participated_survey,
    required this.id,
    required this.is_business,
    required this.is_business_profile_verified,
    required this.is_email_verified,
    required this.is_mobile_verified,
    required this.is_profile_created,
    required this.is_talent,
    required this.is_talent_verified,
    required this.last_name,
    required this.participation_status,
    required this.phone_number,
    required this.profile_picture_url,
    required this.profile_username,
    required this.refresh_token,
    required this.secondary_roles,
    required this.terms_conditions,
    required this.user_role,
    this.$__typename = 'UserProfile',
  });

  factory Query$GetUserProfile$GetUserProfile$data.fromJson(
      Map<String, dynamic> json) {
    final l$access_token = json['access_token'];
    final l$active_role = json['active_role'];
    final l$already_exists = json['already_exists'];
    final l$dob = json['dob'];
    final l$email = json['email'];
    final l$first_name = json['first_name'];
    final l$gender = json['gender'];
    final l$has_participated_survey = json['has_participated_survey'];
    final l$id = json['id'];
    final l$is_business = json['is_business'];
    final l$is_business_profile_verified = json['is_business_profile_verified'];
    final l$is_email_verified = json['is_email_verified'];
    final l$is_mobile_verified = json['is_mobile_verified'];
    final l$is_profile_created = json['is_profile_created'];
    final l$is_talent = json['is_talent'];
    final l$is_talent_verified = json['is_talent_verified'];
    final l$last_name = json['last_name'];
    final l$participation_status = json['participation_status'];
    final l$phone_number = json['phone_number'];
    final l$profile_picture_url = json['profile_picture_url'];
    final l$profile_username = json['profile_username'];
    final l$refresh_token = json['refresh_token'];
    final l$secondary_roles = json['secondary_roles'];
    final l$terms_conditions = json['terms_conditions'];
    final l$user_role = json['user_role'];
    final l$$__typename = json['__typename'];
    return Query$GetUserProfile$GetUserProfile$data(
      access_token: (l$access_token as String),
      active_role: (l$active_role as String),
      already_exists: (l$already_exists as bool),
      dob: (l$dob as String),
      email: (l$email as String),
      first_name: (l$first_name as String),
      gender: (l$gender as String),
      has_participated_survey: (l$has_participated_survey as bool),
      id: (l$id as String),
      is_business: (l$is_business as bool),
      is_business_profile_verified: (l$is_business_profile_verified as bool),
      is_email_verified: (l$is_email_verified as bool),
      is_mobile_verified: (l$is_mobile_verified as bool),
      is_profile_created: (l$is_profile_created as bool),
      is_talent: (l$is_talent as bool),
      is_talent_verified: (l$is_talent_verified as bool),
      last_name: (l$last_name as String),
      participation_status: (l$participation_status as String),
      phone_number: (l$phone_number as String),
      profile_picture_url: (l$profile_picture_url as String),
      profile_username: (l$profile_username as String),
      refresh_token: (l$refresh_token as String),
      secondary_roles: (l$secondary_roles as List<dynamic>)
          .map((e) => (e as String))
          .toList(),
      terms_conditions: (l$terms_conditions as bool),
      user_role: (l$user_role as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String access_token;

  final String active_role;

  final bool already_exists;

  final String dob;

  final String email;

  final String first_name;

  final String gender;

  final bool has_participated_survey;

  final String id;

  final bool is_business;

  final bool is_business_profile_verified;

  final bool is_email_verified;

  final bool is_mobile_verified;

  final bool is_profile_created;

  final bool is_talent;

  final bool is_talent_verified;

  final String last_name;

  final String participation_status;

  final String phone_number;

  final String profile_picture_url;

  final String profile_username;

  final String refresh_token;

  final List<String> secondary_roles;

  final bool terms_conditions;

  final String user_role;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$access_token = access_token;
    _resultData['access_token'] = l$access_token;
    final l$active_role = active_role;
    _resultData['active_role'] = l$active_role;
    final l$already_exists = already_exists;
    _resultData['already_exists'] = l$already_exists;
    final l$dob = dob;
    _resultData['dob'] = l$dob;
    final l$email = email;
    _resultData['email'] = l$email;
    final l$first_name = first_name;
    _resultData['first_name'] = l$first_name;
    final l$gender = gender;
    _resultData['gender'] = l$gender;
    final l$has_participated_survey = has_participated_survey;
    _resultData['has_participated_survey'] = l$has_participated_survey;
    final l$id = id;
    _resultData['id'] = l$id;
    final l$is_business = is_business;
    _resultData['is_business'] = l$is_business;
    final l$is_business_profile_verified = is_business_profile_verified;
    _resultData['is_business_profile_verified'] =
        l$is_business_profile_verified;
    final l$is_email_verified = is_email_verified;
    _resultData['is_email_verified'] = l$is_email_verified;
    final l$is_mobile_verified = is_mobile_verified;
    _resultData['is_mobile_verified'] = l$is_mobile_verified;
    final l$is_profile_created = is_profile_created;
    _resultData['is_profile_created'] = l$is_profile_created;
    final l$is_talent = is_talent;
    _resultData['is_talent'] = l$is_talent;
    final l$is_talent_verified = is_talent_verified;
    _resultData['is_talent_verified'] = l$is_talent_verified;
    final l$last_name = last_name;
    _resultData['last_name'] = l$last_name;
    final l$participation_status = participation_status;
    _resultData['participation_status'] = l$participation_status;
    final l$phone_number = phone_number;
    _resultData['phone_number'] = l$phone_number;
    final l$profile_picture_url = profile_picture_url;
    _resultData['profile_picture_url'] = l$profile_picture_url;
    final l$profile_username = profile_username;
    _resultData['profile_username'] = l$profile_username;
    final l$refresh_token = refresh_token;
    _resultData['refresh_token'] = l$refresh_token;
    final l$secondary_roles = secondary_roles;
    _resultData['secondary_roles'] = l$secondary_roles.map((e) => e).toList();
    final l$terms_conditions = terms_conditions;
    _resultData['terms_conditions'] = l$terms_conditions;
    final l$user_role = user_role;
    _resultData['user_role'] = l$user_role;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$access_token = access_token;
    final l$active_role = active_role;
    final l$already_exists = already_exists;
    final l$dob = dob;
    final l$email = email;
    final l$first_name = first_name;
    final l$gender = gender;
    final l$has_participated_survey = has_participated_survey;
    final l$id = id;
    final l$is_business = is_business;
    final l$is_business_profile_verified = is_business_profile_verified;
    final l$is_email_verified = is_email_verified;
    final l$is_mobile_verified = is_mobile_verified;
    final l$is_profile_created = is_profile_created;
    final l$is_talent = is_talent;
    final l$is_talent_verified = is_talent_verified;
    final l$last_name = last_name;
    final l$participation_status = participation_status;
    final l$phone_number = phone_number;
    final l$profile_picture_url = profile_picture_url;
    final l$profile_username = profile_username;
    final l$refresh_token = refresh_token;
    final l$secondary_roles = secondary_roles;
    final l$terms_conditions = terms_conditions;
    final l$user_role = user_role;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$access_token,
      l$active_role,
      l$already_exists,
      l$dob,
      l$email,
      l$first_name,
      l$gender,
      l$has_participated_survey,
      l$id,
      l$is_business,
      l$is_business_profile_verified,
      l$is_email_verified,
      l$is_mobile_verified,
      l$is_profile_created,
      l$is_talent,
      l$is_talent_verified,
      l$last_name,
      l$participation_status,
      l$phone_number,
      l$profile_picture_url,
      l$profile_username,
      l$refresh_token,
      Object.hashAll(l$secondary_roles.map((v) => v)),
      l$terms_conditions,
      l$user_role,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$GetUserProfile$GetUserProfile$data) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$access_token = access_token;
    final lOther$access_token = other.access_token;
    if (l$access_token != lOther$access_token) {
      return false;
    }
    final l$active_role = active_role;
    final lOther$active_role = other.active_role;
    if (l$active_role != lOther$active_role) {
      return false;
    }
    final l$already_exists = already_exists;
    final lOther$already_exists = other.already_exists;
    if (l$already_exists != lOther$already_exists) {
      return false;
    }
    final l$dob = dob;
    final lOther$dob = other.dob;
    if (l$dob != lOther$dob) {
      return false;
    }
    final l$email = email;
    final lOther$email = other.email;
    if (l$email != lOther$email) {
      return false;
    }
    final l$first_name = first_name;
    final lOther$first_name = other.first_name;
    if (l$first_name != lOther$first_name) {
      return false;
    }
    final l$gender = gender;
    final lOther$gender = other.gender;
    if (l$gender != lOther$gender) {
      return false;
    }
    final l$has_participated_survey = has_participated_survey;
    final lOther$has_participated_survey = other.has_participated_survey;
    if (l$has_participated_survey != lOther$has_participated_survey) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$is_business = is_business;
    final lOther$is_business = other.is_business;
    if (l$is_business != lOther$is_business) {
      return false;
    }
    final l$is_business_profile_verified = is_business_profile_verified;
    final lOther$is_business_profile_verified =
        other.is_business_profile_verified;
    if (l$is_business_profile_verified != lOther$is_business_profile_verified) {
      return false;
    }
    final l$is_email_verified = is_email_verified;
    final lOther$is_email_verified = other.is_email_verified;
    if (l$is_email_verified != lOther$is_email_verified) {
      return false;
    }
    final l$is_mobile_verified = is_mobile_verified;
    final lOther$is_mobile_verified = other.is_mobile_verified;
    if (l$is_mobile_verified != lOther$is_mobile_verified) {
      return false;
    }
    final l$is_profile_created = is_profile_created;
    final lOther$is_profile_created = other.is_profile_created;
    if (l$is_profile_created != lOther$is_profile_created) {
      return false;
    }
    final l$is_talent = is_talent;
    final lOther$is_talent = other.is_talent;
    if (l$is_talent != lOther$is_talent) {
      return false;
    }
    final l$is_talent_verified = is_talent_verified;
    final lOther$is_talent_verified = other.is_talent_verified;
    if (l$is_talent_verified != lOther$is_talent_verified) {
      return false;
    }
    final l$last_name = last_name;
    final lOther$last_name = other.last_name;
    if (l$last_name != lOther$last_name) {
      return false;
    }
    final l$participation_status = participation_status;
    final lOther$participation_status = other.participation_status;
    if (l$participation_status != lOther$participation_status) {
      return false;
    }
    final l$phone_number = phone_number;
    final lOther$phone_number = other.phone_number;
    if (l$phone_number != lOther$phone_number) {
      return false;
    }
    final l$profile_picture_url = profile_picture_url;
    final lOther$profile_picture_url = other.profile_picture_url;
    if (l$profile_picture_url != lOther$profile_picture_url) {
      return false;
    }
    final l$profile_username = profile_username;
    final lOther$profile_username = other.profile_username;
    if (l$profile_username != lOther$profile_username) {
      return false;
    }
    final l$refresh_token = refresh_token;
    final lOther$refresh_token = other.refresh_token;
    if (l$refresh_token != lOther$refresh_token) {
      return false;
    }
    final l$secondary_roles = secondary_roles;
    final lOther$secondary_roles = other.secondary_roles;
    if (l$secondary_roles.length != lOther$secondary_roles.length) {
      return false;
    }
    for (int i = 0; i < l$secondary_roles.length; i++) {
      final l$secondary_roles$entry = l$secondary_roles[i];
      final lOther$secondary_roles$entry = lOther$secondary_roles[i];
      if (l$secondary_roles$entry != lOther$secondary_roles$entry) {
        return false;
      }
    }
    final l$terms_conditions = terms_conditions;
    final lOther$terms_conditions = other.terms_conditions;
    if (l$terms_conditions != lOther$terms_conditions) {
      return false;
    }
    final l$user_role = user_role;
    final lOther$user_role = other.user_role;
    if (l$user_role != lOther$user_role) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$GetUserProfile$GetUserProfile$data
    on Query$GetUserProfile$GetUserProfile$data {
  CopyWith$Query$GetUserProfile$GetUserProfile$data<
          Query$GetUserProfile$GetUserProfile$data>
      get copyWith => CopyWith$Query$GetUserProfile$GetUserProfile$data(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$GetUserProfile$GetUserProfile$data<TRes> {
  factory CopyWith$Query$GetUserProfile$GetUserProfile$data(
    Query$GetUserProfile$GetUserProfile$data instance,
    TRes Function(Query$GetUserProfile$GetUserProfile$data) then,
  ) = _CopyWithImpl$Query$GetUserProfile$GetUserProfile$data;

  factory CopyWith$Query$GetUserProfile$GetUserProfile$data.stub(TRes res) =
      _CopyWithStubImpl$Query$GetUserProfile$GetUserProfile$data;

  TRes call({
    String? access_token,
    String? active_role,
    bool? already_exists,
    String? dob,
    String? email,
    String? first_name,
    String? gender,
    bool? has_participated_survey,
    String? id,
    bool? is_business,
    bool? is_business_profile_verified,
    bool? is_email_verified,
    bool? is_mobile_verified,
    bool? is_profile_created,
    bool? is_talent,
    bool? is_talent_verified,
    String? last_name,
    String? participation_status,
    String? phone_number,
    String? profile_picture_url,
    String? profile_username,
    String? refresh_token,
    List<String>? secondary_roles,
    bool? terms_conditions,
    String? user_role,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetUserProfile$GetUserProfile$data<TRes>
    implements CopyWith$Query$GetUserProfile$GetUserProfile$data<TRes> {
  _CopyWithImpl$Query$GetUserProfile$GetUserProfile$data(
    this._instance,
    this._then,
  );

  final Query$GetUserProfile$GetUserProfile$data _instance;

  final TRes Function(Query$GetUserProfile$GetUserProfile$data) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? access_token = _undefined,
    Object? active_role = _undefined,
    Object? already_exists = _undefined,
    Object? dob = _undefined,
    Object? email = _undefined,
    Object? first_name = _undefined,
    Object? gender = _undefined,
    Object? has_participated_survey = _undefined,
    Object? id = _undefined,
    Object? is_business = _undefined,
    Object? is_business_profile_verified = _undefined,
    Object? is_email_verified = _undefined,
    Object? is_mobile_verified = _undefined,
    Object? is_profile_created = _undefined,
    Object? is_talent = _undefined,
    Object? is_talent_verified = _undefined,
    Object? last_name = _undefined,
    Object? participation_status = _undefined,
    Object? phone_number = _undefined,
    Object? profile_picture_url = _undefined,
    Object? profile_username = _undefined,
    Object? refresh_token = _undefined,
    Object? secondary_roles = _undefined,
    Object? terms_conditions = _undefined,
    Object? user_role = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$GetUserProfile$GetUserProfile$data(
        access_token: access_token == _undefined || access_token == null
            ? _instance.access_token
            : (access_token as String),
        active_role: active_role == _undefined || active_role == null
            ? _instance.active_role
            : (active_role as String),
        already_exists: already_exists == _undefined || already_exists == null
            ? _instance.already_exists
            : (already_exists as bool),
        dob: dob == _undefined || dob == null ? _instance.dob : (dob as String),
        email: email == _undefined || email == null
            ? _instance.email
            : (email as String),
        first_name: first_name == _undefined || first_name == null
            ? _instance.first_name
            : (first_name as String),
        gender: gender == _undefined || gender == null
            ? _instance.gender
            : (gender as String),
        has_participated_survey: has_participated_survey == _undefined ||
                has_participated_survey == null
            ? _instance.has_participated_survey
            : (has_participated_survey as bool),
        id: id == _undefined || id == null ? _instance.id : (id as String),
        is_business: is_business == _undefined || is_business == null
            ? _instance.is_business
            : (is_business as bool),
        is_business_profile_verified:
            is_business_profile_verified == _undefined ||
                    is_business_profile_verified == null
                ? _instance.is_business_profile_verified
                : (is_business_profile_verified as bool),
        is_email_verified:
            is_email_verified == _undefined || is_email_verified == null
                ? _instance.is_email_verified
                : (is_email_verified as bool),
        is_mobile_verified:
            is_mobile_verified == _undefined || is_mobile_verified == null
                ? _instance.is_mobile_verified
                : (is_mobile_verified as bool),
        is_profile_created:
            is_profile_created == _undefined || is_profile_created == null
                ? _instance.is_profile_created
                : (is_profile_created as bool),
        is_talent: is_talent == _undefined || is_talent == null
            ? _instance.is_talent
            : (is_talent as bool),
        is_talent_verified:
            is_talent_verified == _undefined || is_talent_verified == null
                ? _instance.is_talent_verified
                : (is_talent_verified as bool),
        last_name: last_name == _undefined || last_name == null
            ? _instance.last_name
            : (last_name as String),
        participation_status:
            participation_status == _undefined || participation_status == null
                ? _instance.participation_status
                : (participation_status as String),
        phone_number: phone_number == _undefined || phone_number == null
            ? _instance.phone_number
            : (phone_number as String),
        profile_picture_url:
            profile_picture_url == _undefined || profile_picture_url == null
                ? _instance.profile_picture_url
                : (profile_picture_url as String),
        profile_username:
            profile_username == _undefined || profile_username == null
                ? _instance.profile_username
                : (profile_username as String),
        refresh_token: refresh_token == _undefined || refresh_token == null
            ? _instance.refresh_token
            : (refresh_token as String),
        secondary_roles:
            secondary_roles == _undefined || secondary_roles == null
                ? _instance.secondary_roles
                : (secondary_roles as List<String>),
        terms_conditions:
            terms_conditions == _undefined || terms_conditions == null
                ? _instance.terms_conditions
                : (terms_conditions as bool),
        user_role: user_role == _undefined || user_role == null
            ? _instance.user_role
            : (user_role as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$GetUserProfile$GetUserProfile$data<TRes>
    implements CopyWith$Query$GetUserProfile$GetUserProfile$data<TRes> {
  _CopyWithStubImpl$Query$GetUserProfile$GetUserProfile$data(this._res);

  TRes _res;

  call({
    String? access_token,
    String? active_role,
    bool? already_exists,
    String? dob,
    String? email,
    String? first_name,
    String? gender,
    bool? has_participated_survey,
    String? id,
    bool? is_business,
    bool? is_business_profile_verified,
    bool? is_email_verified,
    bool? is_mobile_verified,
    bool? is_profile_created,
    bool? is_talent,
    bool? is_talent_verified,
    String? last_name,
    String? participation_status,
    String? phone_number,
    String? profile_picture_url,
    String? profile_username,
    String? refresh_token,
    List<String>? secondary_roles,
    bool? terms_conditions,
    String? user_role,
    String? $__typename,
  }) =>
      _res;
}
