import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$TalentSearch {
  factory Variables$Mutation$TalentSearch({required String query}) =>
      Variables$Mutation$TalentSearch._({
        r'query': query,
      });

  Variables$Mutation$TalentSearch._(this._$data);

  factory Variables$Mutation$TalentSearch.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$query = data['query'];
    result$data['query'] = (l$query as String);
    return Variables$Mutation$TalentSearch._(result$data);
  }

  Map<String, dynamic> _$data;

  String get query => (_$data['query'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$query = query;
    result$data['query'] = l$query;
    return result$data;
  }

  CopyWith$Variables$Mutation$TalentSearch<Variables$Mutation$TalentSearch>
      get copyWith => CopyWith$Variables$Mutation$TalentSearch(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Variables$Mutation$TalentSearch) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$query = query;
    final lOther$query = other.query;
    if (l$query != lOther$query) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$query = query;
    return Object.hashAll([l$query]);
  }
}

abstract class CopyWith$Variables$Mutation$TalentSearch<TRes> {
  factory CopyWith$Variables$Mutation$TalentSearch(
    Variables$Mutation$TalentSearch instance,
    TRes Function(Variables$Mutation$TalentSearch) then,
  ) = _CopyWithImpl$Variables$Mutation$TalentSearch;

  factory CopyWith$Variables$Mutation$TalentSearch.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$TalentSearch;

  TRes call({String? query});
}

class _CopyWithImpl$Variables$Mutation$TalentSearch<TRes>
    implements CopyWith$Variables$Mutation$TalentSearch<TRes> {
  _CopyWithImpl$Variables$Mutation$TalentSearch(
    this._instance,
    this._then,
  );

  final Variables$Mutation$TalentSearch _instance;

  final TRes Function(Variables$Mutation$TalentSearch) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? query = _undefined}) =>
      _then(Variables$Mutation$TalentSearch._({
        ..._instance._$data,
        if (query != _undefined && query != null) 'query': (query as String),
      }));
}

class _CopyWithStubImpl$Variables$Mutation$TalentSearch<TRes>
    implements CopyWith$Variables$Mutation$TalentSearch<TRes> {
  _CopyWithStubImpl$Variables$Mutation$TalentSearch(this._res);

  TRes _res;

  call({String? query}) => _res;
}

class Mutation$TalentSearch {
  Mutation$TalentSearch({
    required this.talentSearch,
    this.$__typename = 'Mutation',
  });

  factory Mutation$TalentSearch.fromJson(Map<String, dynamic> json) {
    final l$talentSearch = json['talentSearch'];
    final l$$__typename = json['__typename'];
    return Mutation$TalentSearch(
      talentSearch: Mutation$TalentSearch$talentSearch.fromJson(
          (l$talentSearch as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$TalentSearch$talentSearch talentSearch;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$talentSearch = talentSearch;
    _resultData['talentSearch'] = l$talentSearch.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$talentSearch = talentSearch;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$talentSearch,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$TalentSearch) || runtimeType != other.runtimeType) {
      return false;
    }
    final l$talentSearch = talentSearch;
    final lOther$talentSearch = other.talentSearch;
    if (l$talentSearch != lOther$talentSearch) {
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

extension UtilityExtension$Mutation$TalentSearch on Mutation$TalentSearch {
  CopyWith$Mutation$TalentSearch<Mutation$TalentSearch> get copyWith =>
      CopyWith$Mutation$TalentSearch(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$TalentSearch<TRes> {
  factory CopyWith$Mutation$TalentSearch(
    Mutation$TalentSearch instance,
    TRes Function(Mutation$TalentSearch) then,
  ) = _CopyWithImpl$Mutation$TalentSearch;

  factory CopyWith$Mutation$TalentSearch.stub(TRes res) =
      _CopyWithStubImpl$Mutation$TalentSearch;

  TRes call({
    Mutation$TalentSearch$talentSearch? talentSearch,
    String? $__typename,
  });
  CopyWith$Mutation$TalentSearch$talentSearch<TRes> get talentSearch;
}

class _CopyWithImpl$Mutation$TalentSearch<TRes>
    implements CopyWith$Mutation$TalentSearch<TRes> {
  _CopyWithImpl$Mutation$TalentSearch(
    this._instance,
    this._then,
  );

  final Mutation$TalentSearch _instance;

  final TRes Function(Mutation$TalentSearch) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? talentSearch = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$TalentSearch(
        talentSearch: talentSearch == _undefined || talentSearch == null
            ? _instance.talentSearch
            : (talentSearch as Mutation$TalentSearch$talentSearch),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$TalentSearch$talentSearch<TRes> get talentSearch {
    final local$talentSearch = _instance.talentSearch;
    return CopyWith$Mutation$TalentSearch$talentSearch(
        local$talentSearch, (e) => call(talentSearch: e));
  }
}

class _CopyWithStubImpl$Mutation$TalentSearch<TRes>
    implements CopyWith$Mutation$TalentSearch<TRes> {
  _CopyWithStubImpl$Mutation$TalentSearch(this._res);

  TRes _res;

  call({
    Mutation$TalentSearch$talentSearch? talentSearch,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$TalentSearch$talentSearch<TRes> get talentSearch =>
      CopyWith$Mutation$TalentSearch$talentSearch.stub(_res);
}

const documentNodeMutationTalentSearch = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'TalentSearch'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'query')),
        type: NamedTypeNode(
          name: NameNode(value: 'String'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      )
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'talentSearch'),
        alias: null,
        arguments: [
          ArgumentNode(
            name: NameNode(value: 'createTalentSearchInput'),
            value: ObjectValueNode(fields: [
              ObjectFieldNode(
                name: NameNode(value: 'query'),
                value: VariableNode(name: NameNode(value: 'query')),
              )
            ]),
          )
        ],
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
                name: NameNode(value: 'connection_status'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'conversation_id'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'distance_km'),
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
                name: NameNode(value: 'id'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'is_connected'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'is_open_to_connect'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'is_premium'),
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
                name: NameNode(value: 'preference'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'primary_skills'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'profile_picture'),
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
                name: NameNode(value: 'request_id'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'total_likes'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'total_profile_views'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'total_reviews'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'user_id'),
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
Mutation$TalentSearch _parserFn$Mutation$TalentSearch(
        Map<String, dynamic> data) =>
    Mutation$TalentSearch.fromJson(data);
typedef OnMutationCompleted$Mutation$TalentSearch = FutureOr<void> Function(
  Map<String, dynamic>?,
  Mutation$TalentSearch?,
);

class Options$Mutation$TalentSearch
    extends graphql.MutationOptions<Mutation$TalentSearch> {
  Options$Mutation$TalentSearch({
    String? operationName,
    required Variables$Mutation$TalentSearch variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$TalentSearch? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$TalentSearch? onCompleted,
    graphql.OnMutationUpdate<Mutation$TalentSearch>? update,
    graphql.OnError? onError,
  })  : onCompletedWithParsed = onCompleted,
        super(
          variables: variables.toJson(),
          operationName: operationName,
          fetchPolicy: fetchPolicy,
          errorPolicy: errorPolicy,
          cacheRereadPolicy: cacheRereadPolicy,
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
          context: context,
          onCompleted: onCompleted == null
              ? null
              : (data) => onCompleted(
                    data,
                    data == null ? null : _parserFn$Mutation$TalentSearch(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationTalentSearch,
          parserFn: _parserFn$Mutation$TalentSearch,
        );

  final OnMutationCompleted$Mutation$TalentSearch? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions$Mutation$TalentSearch
    extends graphql.WatchQueryOptions<Mutation$TalentSearch> {
  WatchOptions$Mutation$TalentSearch({
    String? operationName,
    required Variables$Mutation$TalentSearch variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$TalentSearch? typedOptimisticResult,
    graphql.Context? context,
    Duration? pollInterval,
    bool? eagerlyFetchResults,
    bool carryForwardDataOnException = true,
    bool fetchResults = false,
  }) : super(
          variables: variables.toJson(),
          operationName: operationName,
          fetchPolicy: fetchPolicy,
          errorPolicy: errorPolicy,
          cacheRereadPolicy: cacheRereadPolicy,
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
          context: context,
          document: documentNodeMutationTalentSearch,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Mutation$TalentSearch,
        );
}

extension ClientExtension$Mutation$TalentSearch on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$TalentSearch>> mutate$TalentSearch(
          Options$Mutation$TalentSearch options) async =>
      await this.mutate(options);

  graphql.ObservableQuery<Mutation$TalentSearch> watchMutation$TalentSearch(
          WatchOptions$Mutation$TalentSearch options) =>
      this.watchMutation(options);
}

class Mutation$TalentSearch$HookResult {
  Mutation$TalentSearch$HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation$Mutation$TalentSearch runMutation;

  final graphql.QueryResult<Mutation$TalentSearch> result;
}

Mutation$TalentSearch$HookResult useMutation$TalentSearch(
    [WidgetOptions$Mutation$TalentSearch? options]) {
  final result = graphql_flutter
      .useMutation(options ?? WidgetOptions$Mutation$TalentSearch());
  return Mutation$TalentSearch$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$TalentSearch> useWatchMutation$TalentSearch(
        WatchOptions$Mutation$TalentSearch options) =>
    graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$TalentSearch
    extends graphql.MutationOptions<Mutation$TalentSearch> {
  WidgetOptions$Mutation$TalentSearch({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$TalentSearch? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$TalentSearch? onCompleted,
    graphql.OnMutationUpdate<Mutation$TalentSearch>? update,
    graphql.OnError? onError,
  })  : onCompletedWithParsed = onCompleted,
        super(
          operationName: operationName,
          fetchPolicy: fetchPolicy,
          errorPolicy: errorPolicy,
          cacheRereadPolicy: cacheRereadPolicy,
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
          context: context,
          onCompleted: onCompleted == null
              ? null
              : (data) => onCompleted(
                    data,
                    data == null ? null : _parserFn$Mutation$TalentSearch(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationTalentSearch,
          parserFn: _parserFn$Mutation$TalentSearch,
        );

  final OnMutationCompleted$Mutation$TalentSearch? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation$Mutation$TalentSearch
    = graphql.MultiSourceResult<Mutation$TalentSearch> Function(
  Variables$Mutation$TalentSearch, {
  Object? optimisticResult,
  Mutation$TalentSearch? typedOptimisticResult,
});
typedef Builder$Mutation$TalentSearch = widgets.Widget Function(
  RunMutation$Mutation$TalentSearch,
  graphql.QueryResult<Mutation$TalentSearch>?,
);

class Mutation$TalentSearch$Widget
    extends graphql_flutter.Mutation<Mutation$TalentSearch> {
  Mutation$TalentSearch$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$TalentSearch? options,
    required Builder$Mutation$TalentSearch builder,
  }) : super(
          key: key,
          options: options ?? WidgetOptions$Mutation$TalentSearch(),
          builder: (
            run,
            result,
          ) =>
              builder(
            (
              variables, {
              optimisticResult,
              typedOptimisticResult,
            }) =>
                run(
              variables.toJson(),
              optimisticResult:
                  optimisticResult ?? typedOptimisticResult?.toJson(),
            ),
            result,
          ),
        );
}

class Mutation$TalentSearch$talentSearch {
  Mutation$TalentSearch$talentSearch({
    required this.message,
    required this.status,
    required this.data,
    this.$__typename = 'TalentSearchPayload',
  });

  factory Mutation$TalentSearch$talentSearch.fromJson(
      Map<String, dynamic> json) {
    final l$message = json['message'];
    final l$status = json['status'];
    final l$data = json['data'];
    final l$$__typename = json['__typename'];
    return Mutation$TalentSearch$talentSearch(
      message: (l$message as String),
      status: (l$status as String),
      data: (l$data as List<dynamic>)
          .map((e) => Mutation$TalentSearch$talentSearch$data.fromJson(
              (e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final String message;

  final String status;

  final List<Mutation$TalentSearch$talentSearch$data> data;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$message = message;
    _resultData['message'] = l$message;
    final l$status = status;
    _resultData['status'] = l$status;
    final l$data = data;
    _resultData['data'] = l$data.map((e) => e.toJson()).toList();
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
      Object.hashAll(l$data.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$TalentSearch$talentSearch) ||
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
    if (l$data.length != lOther$data.length) {
      return false;
    }
    for (int i = 0; i < l$data.length; i++) {
      final l$data$entry = l$data[i];
      final lOther$data$entry = lOther$data[i];
      if (l$data$entry != lOther$data$entry) {
        return false;
      }
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Mutation$TalentSearch$talentSearch
    on Mutation$TalentSearch$talentSearch {
  CopyWith$Mutation$TalentSearch$talentSearch<
          Mutation$TalentSearch$talentSearch>
      get copyWith => CopyWith$Mutation$TalentSearch$talentSearch(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$TalentSearch$talentSearch<TRes> {
  factory CopyWith$Mutation$TalentSearch$talentSearch(
    Mutation$TalentSearch$talentSearch instance,
    TRes Function(Mutation$TalentSearch$talentSearch) then,
  ) = _CopyWithImpl$Mutation$TalentSearch$talentSearch;

  factory CopyWith$Mutation$TalentSearch$talentSearch.stub(TRes res) =
      _CopyWithStubImpl$Mutation$TalentSearch$talentSearch;

  TRes call({
    String? message,
    String? status,
    List<Mutation$TalentSearch$talentSearch$data>? data,
    String? $__typename,
  });
  TRes data(
      Iterable<Mutation$TalentSearch$talentSearch$data> Function(
              Iterable<
                  CopyWith$Mutation$TalentSearch$talentSearch$data<
                      Mutation$TalentSearch$talentSearch$data>>)
          _fn);
}

class _CopyWithImpl$Mutation$TalentSearch$talentSearch<TRes>
    implements CopyWith$Mutation$TalentSearch$talentSearch<TRes> {
  _CopyWithImpl$Mutation$TalentSearch$talentSearch(
    this._instance,
    this._then,
  );

  final Mutation$TalentSearch$talentSearch _instance;

  final TRes Function(Mutation$TalentSearch$talentSearch) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? message = _undefined,
    Object? status = _undefined,
    Object? data = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$TalentSearch$talentSearch(
        message: message == _undefined || message == null
            ? _instance.message
            : (message as String),
        status: status == _undefined || status == null
            ? _instance.status
            : (status as String),
        data: data == _undefined || data == null
            ? _instance.data
            : (data as List<Mutation$TalentSearch$talentSearch$data>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  TRes data(
          Iterable<Mutation$TalentSearch$talentSearch$data> Function(
                  Iterable<
                      CopyWith$Mutation$TalentSearch$talentSearch$data<
                          Mutation$TalentSearch$talentSearch$data>>)
              _fn) =>
      call(
          data: _fn(_instance.data
              .map((e) => CopyWith$Mutation$TalentSearch$talentSearch$data(
                    e,
                    (i) => i,
                  ))).toList());
}

class _CopyWithStubImpl$Mutation$TalentSearch$talentSearch<TRes>
    implements CopyWith$Mutation$TalentSearch$talentSearch<TRes> {
  _CopyWithStubImpl$Mutation$TalentSearch$talentSearch(this._res);

  TRes _res;

  call({
    String? message,
    String? status,
    List<Mutation$TalentSearch$talentSearch$data>? data,
    String? $__typename,
  }) =>
      _res;

  data(_fn) => _res;
}

class Mutation$TalentSearch$talentSearch$data {
  Mutation$TalentSearch$talentSearch$data({
    required this.connection_status,
    required this.conversation_id,
    required this.distance_km,
    required this.first_name,
    required this.id,
    required this.is_connected,
    required this.is_open_to_connect,
    required this.is_premium,
    required this.last_name,
    required this.preference,
    required this.primary_skills,
    required this.profile_picture,
    required this.profile_username,
    required this.request_id,
    required this.total_likes,
    required this.total_profile_views,
    required this.total_reviews,
    required this.user_id,
    this.$__typename = 'Talent',
  });

  factory Mutation$TalentSearch$talentSearch$data.fromJson(
      Map<String, dynamic> json) {
    final l$connection_status = json['connection_status'];
    final l$conversation_id = json['conversation_id'];
    final l$distance_km = json['distance_km'];
    final l$first_name = json['first_name'];
    final l$id = json['id'];
    final l$is_connected = json['is_connected'];
    final l$is_open_to_connect = json['is_open_to_connect'];
    final l$is_premium = json['is_premium'];
    final l$last_name = json['last_name'];
    final l$preference = json['preference'];
    final l$primary_skills = json['primary_skills'];
    final l$profile_picture = json['profile_picture'];
    final l$profile_username = json['profile_username'];
    final l$request_id = json['request_id'];
    final l$total_likes = json['total_likes'];
    final l$total_profile_views = json['total_profile_views'];
    final l$total_reviews = json['total_reviews'];
    final l$user_id = json['user_id'];
    final l$$__typename = json['__typename'];
    return Mutation$TalentSearch$talentSearch$data(
      connection_status: (l$connection_status as String),
      conversation_id: (l$conversation_id as String),
      distance_km: (l$distance_km as num).toDouble(),
      first_name: (l$first_name as String),
      id: (l$id as String),
      is_connected: (l$is_connected as bool),
      is_open_to_connect: (l$is_open_to_connect as bool),
      is_premium: (l$is_premium as bool),
      last_name: (l$last_name as String),
      preference: (l$preference as String),
      primary_skills: (l$primary_skills as List<dynamic>)
          .map((e) => (e as String))
          .toList(),
      profile_picture: (l$profile_picture as String),
      profile_username: (l$profile_username as String),
      request_id: (l$request_id as String),
      total_likes: (l$total_likes as int),
      total_profile_views: (l$total_profile_views as int),
      total_reviews: (l$total_reviews as int),
      user_id: (l$user_id as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String connection_status;

  final String conversation_id;

  final double distance_km;

  final String first_name;

  final String id;

  final bool is_connected;

  final bool is_open_to_connect;

  final bool is_premium;

  final String last_name;

  final String preference;

  final List<String> primary_skills;

  final String profile_picture;

  final String profile_username;

  final String request_id;

  final int total_likes;

  final int total_profile_views;

  final int total_reviews;

  final String user_id;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$connection_status = connection_status;
    _resultData['connection_status'] = l$connection_status;
    final l$conversation_id = conversation_id;
    _resultData['conversation_id'] = l$conversation_id;
    final l$distance_km = distance_km;
    _resultData['distance_km'] = l$distance_km;
    final l$first_name = first_name;
    _resultData['first_name'] = l$first_name;
    final l$id = id;
    _resultData['id'] = l$id;
    final l$is_connected = is_connected;
    _resultData['is_connected'] = l$is_connected;
    final l$is_open_to_connect = is_open_to_connect;
    _resultData['is_open_to_connect'] = l$is_open_to_connect;
    final l$is_premium = is_premium;
    _resultData['is_premium'] = l$is_premium;
    final l$last_name = last_name;
    _resultData['last_name'] = l$last_name;
    final l$preference = preference;
    _resultData['preference'] = l$preference;
    final l$primary_skills = primary_skills;
    _resultData['primary_skills'] = l$primary_skills.map((e) => e).toList();
    final l$profile_picture = profile_picture;
    _resultData['profile_picture'] = l$profile_picture;
    final l$profile_username = profile_username;
    _resultData['profile_username'] = l$profile_username;
    final l$request_id = request_id;
    _resultData['request_id'] = l$request_id;
    final l$total_likes = total_likes;
    _resultData['total_likes'] = l$total_likes;
    final l$total_profile_views = total_profile_views;
    _resultData['total_profile_views'] = l$total_profile_views;
    final l$total_reviews = total_reviews;
    _resultData['total_reviews'] = l$total_reviews;
    final l$user_id = user_id;
    _resultData['user_id'] = l$user_id;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$connection_status = connection_status;
    final l$conversation_id = conversation_id;
    final l$distance_km = distance_km;
    final l$first_name = first_name;
    final l$id = id;
    final l$is_connected = is_connected;
    final l$is_open_to_connect = is_open_to_connect;
    final l$is_premium = is_premium;
    final l$last_name = last_name;
    final l$preference = preference;
    final l$primary_skills = primary_skills;
    final l$profile_picture = profile_picture;
    final l$profile_username = profile_username;
    final l$request_id = request_id;
    final l$total_likes = total_likes;
    final l$total_profile_views = total_profile_views;
    final l$total_reviews = total_reviews;
    final l$user_id = user_id;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$connection_status,
      l$conversation_id,
      l$distance_km,
      l$first_name,
      l$id,
      l$is_connected,
      l$is_open_to_connect,
      l$is_premium,
      l$last_name,
      l$preference,
      Object.hashAll(l$primary_skills.map((v) => v)),
      l$profile_picture,
      l$profile_username,
      l$request_id,
      l$total_likes,
      l$total_profile_views,
      l$total_reviews,
      l$user_id,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$TalentSearch$talentSearch$data) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$connection_status = connection_status;
    final lOther$connection_status = other.connection_status;
    if (l$connection_status != lOther$connection_status) {
      return false;
    }
    final l$conversation_id = conversation_id;
    final lOther$conversation_id = other.conversation_id;
    if (l$conversation_id != lOther$conversation_id) {
      return false;
    }
    final l$distance_km = distance_km;
    final lOther$distance_km = other.distance_km;
    if (l$distance_km != lOther$distance_km) {
      return false;
    }
    final l$first_name = first_name;
    final lOther$first_name = other.first_name;
    if (l$first_name != lOther$first_name) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$is_connected = is_connected;
    final lOther$is_connected = other.is_connected;
    if (l$is_connected != lOther$is_connected) {
      return false;
    }
    final l$is_open_to_connect = is_open_to_connect;
    final lOther$is_open_to_connect = other.is_open_to_connect;
    if (l$is_open_to_connect != lOther$is_open_to_connect) {
      return false;
    }
    final l$is_premium = is_premium;
    final lOther$is_premium = other.is_premium;
    if (l$is_premium != lOther$is_premium) {
      return false;
    }
    final l$last_name = last_name;
    final lOther$last_name = other.last_name;
    if (l$last_name != lOther$last_name) {
      return false;
    }
    final l$preference = preference;
    final lOther$preference = other.preference;
    if (l$preference != lOther$preference) {
      return false;
    }
    final l$primary_skills = primary_skills;
    final lOther$primary_skills = other.primary_skills;
    if (l$primary_skills.length != lOther$primary_skills.length) {
      return false;
    }
    for (int i = 0; i < l$primary_skills.length; i++) {
      final l$primary_skills$entry = l$primary_skills[i];
      final lOther$primary_skills$entry = lOther$primary_skills[i];
      if (l$primary_skills$entry != lOther$primary_skills$entry) {
        return false;
      }
    }
    final l$profile_picture = profile_picture;
    final lOther$profile_picture = other.profile_picture;
    if (l$profile_picture != lOther$profile_picture) {
      return false;
    }
    final l$profile_username = profile_username;
    final lOther$profile_username = other.profile_username;
    if (l$profile_username != lOther$profile_username) {
      return false;
    }
    final l$request_id = request_id;
    final lOther$request_id = other.request_id;
    if (l$request_id != lOther$request_id) {
      return false;
    }
    final l$total_likes = total_likes;
    final lOther$total_likes = other.total_likes;
    if (l$total_likes != lOther$total_likes) {
      return false;
    }
    final l$total_profile_views = total_profile_views;
    final lOther$total_profile_views = other.total_profile_views;
    if (l$total_profile_views != lOther$total_profile_views) {
      return false;
    }
    final l$total_reviews = total_reviews;
    final lOther$total_reviews = other.total_reviews;
    if (l$total_reviews != lOther$total_reviews) {
      return false;
    }
    final l$user_id = user_id;
    final lOther$user_id = other.user_id;
    if (l$user_id != lOther$user_id) {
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

extension UtilityExtension$Mutation$TalentSearch$talentSearch$data
    on Mutation$TalentSearch$talentSearch$data {
  CopyWith$Mutation$TalentSearch$talentSearch$data<
          Mutation$TalentSearch$talentSearch$data>
      get copyWith => CopyWith$Mutation$TalentSearch$talentSearch$data(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$TalentSearch$talentSearch$data<TRes> {
  factory CopyWith$Mutation$TalentSearch$talentSearch$data(
    Mutation$TalentSearch$talentSearch$data instance,
    TRes Function(Mutation$TalentSearch$talentSearch$data) then,
  ) = _CopyWithImpl$Mutation$TalentSearch$talentSearch$data;

  factory CopyWith$Mutation$TalentSearch$talentSearch$data.stub(TRes res) =
      _CopyWithStubImpl$Mutation$TalentSearch$talentSearch$data;

  TRes call({
    String? connection_status,
    String? conversation_id,
    double? distance_km,
    String? first_name,
    String? id,
    bool? is_connected,
    bool? is_open_to_connect,
    bool? is_premium,
    String? last_name,
    String? preference,
    List<String>? primary_skills,
    String? profile_picture,
    String? profile_username,
    String? request_id,
    int? total_likes,
    int? total_profile_views,
    int? total_reviews,
    String? user_id,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$TalentSearch$talentSearch$data<TRes>
    implements CopyWith$Mutation$TalentSearch$talentSearch$data<TRes> {
  _CopyWithImpl$Mutation$TalentSearch$talentSearch$data(
    this._instance,
    this._then,
  );

  final Mutation$TalentSearch$talentSearch$data _instance;

  final TRes Function(Mutation$TalentSearch$talentSearch$data) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? connection_status = _undefined,
    Object? conversation_id = _undefined,
    Object? distance_km = _undefined,
    Object? first_name = _undefined,
    Object? id = _undefined,
    Object? is_connected = _undefined,
    Object? is_open_to_connect = _undefined,
    Object? is_premium = _undefined,
    Object? last_name = _undefined,
    Object? preference = _undefined,
    Object? primary_skills = _undefined,
    Object? profile_picture = _undefined,
    Object? profile_username = _undefined,
    Object? request_id = _undefined,
    Object? total_likes = _undefined,
    Object? total_profile_views = _undefined,
    Object? total_reviews = _undefined,
    Object? user_id = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$TalentSearch$talentSearch$data(
        connection_status:
            connection_status == _undefined || connection_status == null
                ? _instance.connection_status
                : (connection_status as String),
        conversation_id:
            conversation_id == _undefined || conversation_id == null
                ? _instance.conversation_id
                : (conversation_id as String),
        distance_km: distance_km == _undefined || distance_km == null
            ? _instance.distance_km
            : (distance_km as double),
        first_name: first_name == _undefined || first_name == null
            ? _instance.first_name
            : (first_name as String),
        id: id == _undefined || id == null ? _instance.id : (id as String),
        is_connected: is_connected == _undefined || is_connected == null
            ? _instance.is_connected
            : (is_connected as bool),
        is_open_to_connect:
            is_open_to_connect == _undefined || is_open_to_connect == null
                ? _instance.is_open_to_connect
                : (is_open_to_connect as bool),
        is_premium: is_premium == _undefined || is_premium == null
            ? _instance.is_premium
            : (is_premium as bool),
        last_name: last_name == _undefined || last_name == null
            ? _instance.last_name
            : (last_name as String),
        preference: preference == _undefined || preference == null
            ? _instance.preference
            : (preference as String),
        primary_skills: primary_skills == _undefined || primary_skills == null
            ? _instance.primary_skills
            : (primary_skills as List<String>),
        profile_picture:
            profile_picture == _undefined || profile_picture == null
                ? _instance.profile_picture
                : (profile_picture as String),
        profile_username:
            profile_username == _undefined || profile_username == null
                ? _instance.profile_username
                : (profile_username as String),
        request_id: request_id == _undefined || request_id == null
            ? _instance.request_id
            : (request_id as String),
        total_likes: total_likes == _undefined || total_likes == null
            ? _instance.total_likes
            : (total_likes as int),
        total_profile_views:
            total_profile_views == _undefined || total_profile_views == null
                ? _instance.total_profile_views
                : (total_profile_views as int),
        total_reviews: total_reviews == _undefined || total_reviews == null
            ? _instance.total_reviews
            : (total_reviews as int),
        user_id: user_id == _undefined || user_id == null
            ? _instance.user_id
            : (user_id as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$TalentSearch$talentSearch$data<TRes>
    implements CopyWith$Mutation$TalentSearch$talentSearch$data<TRes> {
  _CopyWithStubImpl$Mutation$TalentSearch$talentSearch$data(this._res);

  TRes _res;

  call({
    String? connection_status,
    String? conversation_id,
    double? distance_km,
    String? first_name,
    String? id,
    bool? is_connected,
    bool? is_open_to_connect,
    bool? is_premium,
    String? last_name,
    String? preference,
    List<String>? primary_skills,
    String? profile_picture,
    String? profile_username,
    String? request_id,
    int? total_likes,
    int? total_profile_views,
    int? total_reviews,
    String? user_id,
    String? $__typename,
  }) =>
      _res;
}
