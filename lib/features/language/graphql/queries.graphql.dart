import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Query$GetLanguage {
  factory Variables$Query$GetLanguage({required String code}) =>
      Variables$Query$GetLanguage._({
        r'code': code,
      });

  Variables$Query$GetLanguage._(this._$data);

  factory Variables$Query$GetLanguage.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$code = data['code'];
    result$data['code'] = (l$code as String);
    return Variables$Query$GetLanguage._(result$data);
  }

  Map<String, dynamic> _$data;

  String get code => (_$data['code'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$code = code;
    result$data['code'] = l$code;
    return result$data;
  }

  CopyWith$Variables$Query$GetLanguage<Variables$Query$GetLanguage>
      get copyWith => CopyWith$Variables$Query$GetLanguage(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Variables$Query$GetLanguage) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$code = code;
    final lOther$code = other.code;
    if (l$code != lOther$code) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$code = code;
    return Object.hashAll([l$code]);
  }
}

abstract class CopyWith$Variables$Query$GetLanguage<TRes> {
  factory CopyWith$Variables$Query$GetLanguage(
    Variables$Query$GetLanguage instance,
    TRes Function(Variables$Query$GetLanguage) then,
  ) = _CopyWithImpl$Variables$Query$GetLanguage;

  factory CopyWith$Variables$Query$GetLanguage.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$GetLanguage;

  TRes call({String? code});
}

class _CopyWithImpl$Variables$Query$GetLanguage<TRes>
    implements CopyWith$Variables$Query$GetLanguage<TRes> {
  _CopyWithImpl$Variables$Query$GetLanguage(
    this._instance,
    this._then,
  );

  final Variables$Query$GetLanguage _instance;

  final TRes Function(Variables$Query$GetLanguage) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? code = _undefined}) =>
      _then(Variables$Query$GetLanguage._({
        ..._instance._$data,
        if (code != _undefined && code != null) 'code': (code as String),
      }));
}

class _CopyWithStubImpl$Variables$Query$GetLanguage<TRes>
    implements CopyWith$Variables$Query$GetLanguage<TRes> {
  _CopyWithStubImpl$Variables$Query$GetLanguage(this._res);

  TRes _res;

  call({String? code}) => _res;
}

class Query$GetLanguage {
  Query$GetLanguage({
    this.language,
    this.$__typename = 'Query',
  });

  factory Query$GetLanguage.fromJson(Map<String, dynamic> json) {
    final l$language = json['language'];
    final l$$__typename = json['__typename'];
    return Query$GetLanguage(
      language: l$language == null
          ? null
          : Query$GetLanguage$language.fromJson(
              (l$language as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$GetLanguage$language? language;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$language = language;
    _resultData['language'] = l$language?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$language = language;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$language,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$GetLanguage) || runtimeType != other.runtimeType) {
      return false;
    }
    final l$language = language;
    final lOther$language = other.language;
    if (l$language != lOther$language) {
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

extension UtilityExtension$Query$GetLanguage on Query$GetLanguage {
  CopyWith$Query$GetLanguage<Query$GetLanguage> get copyWith =>
      CopyWith$Query$GetLanguage(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetLanguage<TRes> {
  factory CopyWith$Query$GetLanguage(
    Query$GetLanguage instance,
    TRes Function(Query$GetLanguage) then,
  ) = _CopyWithImpl$Query$GetLanguage;

  factory CopyWith$Query$GetLanguage.stub(TRes res) =
      _CopyWithStubImpl$Query$GetLanguage;

  TRes call({
    Query$GetLanguage$language? language,
    String? $__typename,
  });
  CopyWith$Query$GetLanguage$language<TRes> get language;
}

class _CopyWithImpl$Query$GetLanguage<TRes>
    implements CopyWith$Query$GetLanguage<TRes> {
  _CopyWithImpl$Query$GetLanguage(
    this._instance,
    this._then,
  );

  final Query$GetLanguage _instance;

  final TRes Function(Query$GetLanguage) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? language = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$GetLanguage(
        language: language == _undefined
            ? _instance.language
            : (language as Query$GetLanguage$language?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$GetLanguage$language<TRes> get language {
    final local$language = _instance.language;
    return local$language == null
        ? CopyWith$Query$GetLanguage$language.stub(_then(_instance))
        : CopyWith$Query$GetLanguage$language(
            local$language, (e) => call(language: e));
  }
}

class _CopyWithStubImpl$Query$GetLanguage<TRes>
    implements CopyWith$Query$GetLanguage<TRes> {
  _CopyWithStubImpl$Query$GetLanguage(this._res);

  TRes _res;

  call({
    Query$GetLanguage$language? language,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$GetLanguage$language<TRes> get language =>
      CopyWith$Query$GetLanguage$language.stub(_res);
}

const documentNodeQueryGetLanguage = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.query,
    name: NameNode(value: 'GetLanguage'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'code')),
        type: NamedTypeNode(
          name: NameNode(value: 'ID'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      )
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'language'),
        alias: null,
        arguments: [
          ArgumentNode(
            name: NameNode(value: 'code'),
            value: VariableNode(name: NameNode(value: 'code')),
          )
        ],
        directives: [],
        selectionSet: SelectionSetNode(selections: [
          FieldNode(
            name: NameNode(value: 'code'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
          FieldNode(
            name: NameNode(value: 'name'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
          FieldNode(
            name: NameNode(value: 'native'),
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
]);
Query$GetLanguage _parserFn$Query$GetLanguage(Map<String, dynamic> data) =>
    Query$GetLanguage.fromJson(data);
typedef OnQueryComplete$Query$GetLanguage = FutureOr<void> Function(
  Map<String, dynamic>?,
  Query$GetLanguage?,
);

class Options$Query$GetLanguage
    extends graphql.QueryOptions<Query$GetLanguage> {
  Options$Query$GetLanguage({
    String? operationName,
    required Variables$Query$GetLanguage variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetLanguage? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$GetLanguage? onComplete,
    graphql.OnQueryError? onError,
  })  : onCompleteWithParsed = onComplete,
        super(
          variables: variables.toJson(),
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
                    data == null ? null : _parserFn$Query$GetLanguage(data),
                  ),
          onError: onError,
          document: documentNodeQueryGetLanguage,
          parserFn: _parserFn$Query$GetLanguage,
        );

  final OnQueryComplete$Query$GetLanguage? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onComplete == null
            ? super.properties
            : super.properties.where((property) => property != onComplete),
        onCompleteWithParsed,
      ];
}

class WatchOptions$Query$GetLanguage
    extends graphql.WatchQueryOptions<Query$GetLanguage> {
  WatchOptions$Query$GetLanguage({
    String? operationName,
    required Variables$Query$GetLanguage variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetLanguage? typedOptimisticResult,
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
          document: documentNodeQueryGetLanguage,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Query$GetLanguage,
        );
}

class FetchMoreOptions$Query$GetLanguage extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$GetLanguage({
    required graphql.UpdateQuery updateQuery,
    required Variables$Query$GetLanguage variables,
  }) : super(
          updateQuery: updateQuery,
          variables: variables.toJson(),
          document: documentNodeQueryGetLanguage,
        );
}

extension ClientExtension$Query$GetLanguage on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$GetLanguage>> query$GetLanguage(
          Options$Query$GetLanguage options) async =>
      await this.query(options);

  graphql.ObservableQuery<Query$GetLanguage> watchQuery$GetLanguage(
          WatchOptions$Query$GetLanguage options) =>
      this.watchQuery(options);

  void writeQuery$GetLanguage({
    required Query$GetLanguage data,
    required Variables$Query$GetLanguage variables,
    bool broadcast = true,
  }) =>
      this.writeQuery(
        graphql.Request(
          operation: graphql.Operation(document: documentNodeQueryGetLanguage),
          variables: variables.toJson(),
        ),
        data: data.toJson(),
        broadcast: broadcast,
      );

  Query$GetLanguage? readQuery$GetLanguage({
    required Variables$Query$GetLanguage variables,
    bool optimistic = true,
  }) {
    final result = this.readQuery(
      graphql.Request(
        operation: graphql.Operation(document: documentNodeQueryGetLanguage),
        variables: variables.toJson(),
      ),
      optimistic: optimistic,
    );
    return result == null ? null : Query$GetLanguage.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$GetLanguage> useQuery$GetLanguage(
        Options$Query$GetLanguage options) =>
    graphql_flutter.useQuery(options);
graphql.ObservableQuery<Query$GetLanguage> useWatchQuery$GetLanguage(
        WatchOptions$Query$GetLanguage options) =>
    graphql_flutter.useWatchQuery(options);

class Query$GetLanguage$Widget
    extends graphql_flutter.Query<Query$GetLanguage> {
  Query$GetLanguage$Widget({
    widgets.Key? key,
    required Options$Query$GetLanguage options,
    required graphql_flutter.QueryBuilder<Query$GetLanguage> builder,
  }) : super(
          key: key,
          options: options,
          builder: builder,
        );
}

class Query$GetLanguage$language {
  Query$GetLanguage$language({
    required this.code,
    required this.name,
    required this.native,
    this.$__typename = 'Language',
  });

  factory Query$GetLanguage$language.fromJson(Map<String, dynamic> json) {
    final l$code = json['code'];
    final l$name = json['name'];
    final l$native = json['native'];
    final l$$__typename = json['__typename'];
    return Query$GetLanguage$language(
      code: (l$code as String),
      name: (l$name as String),
      native: (l$native as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String code;

  final String name;

  final String native;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$code = code;
    _resultData['code'] = l$code;
    final l$name = name;
    _resultData['name'] = l$name;
    final l$native = native;
    _resultData['native'] = l$native;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$code = code;
    final l$name = name;
    final l$native = native;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$code,
      l$name,
      l$native,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$GetLanguage$language) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$code = code;
    final lOther$code = other.code;
    if (l$code != lOther$code) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
      return false;
    }
    final l$native = native;
    final lOther$native = other.native;
    if (l$native != lOther$native) {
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

extension UtilityExtension$Query$GetLanguage$language
    on Query$GetLanguage$language {
  CopyWith$Query$GetLanguage$language<Query$GetLanguage$language>
      get copyWith => CopyWith$Query$GetLanguage$language(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$GetLanguage$language<TRes> {
  factory CopyWith$Query$GetLanguage$language(
    Query$GetLanguage$language instance,
    TRes Function(Query$GetLanguage$language) then,
  ) = _CopyWithImpl$Query$GetLanguage$language;

  factory CopyWith$Query$GetLanguage$language.stub(TRes res) =
      _CopyWithStubImpl$Query$GetLanguage$language;

  TRes call({
    String? code,
    String? name,
    String? native,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetLanguage$language<TRes>
    implements CopyWith$Query$GetLanguage$language<TRes> {
  _CopyWithImpl$Query$GetLanguage$language(
    this._instance,
    this._then,
  );

  final Query$GetLanguage$language _instance;

  final TRes Function(Query$GetLanguage$language) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? code = _undefined,
    Object? name = _undefined,
    Object? native = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$GetLanguage$language(
        code: code == _undefined || code == null
            ? _instance.code
            : (code as String),
        name: name == _undefined || name == null
            ? _instance.name
            : (name as String),
        native: native == _undefined || native == null
            ? _instance.native
            : (native as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$GetLanguage$language<TRes>
    implements CopyWith$Query$GetLanguage$language<TRes> {
  _CopyWithStubImpl$Query$GetLanguage$language(this._res);

  TRes _res;

  call({
    String? code,
    String? name,
    String? native,
    String? $__typename,
  }) =>
      _res;
}
