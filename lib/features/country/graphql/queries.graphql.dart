import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Query$GetCountry {
  factory Variables$Query$GetCountry({required String code}) =>
      Variables$Query$GetCountry._({
        r'code': code,
      });

  Variables$Query$GetCountry._(this._$data);

  factory Variables$Query$GetCountry.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$code = data['code'];
    result$data['code'] = (l$code as String);
    return Variables$Query$GetCountry._(result$data);
  }

  Map<String, dynamic> _$data;

  String get code => (_$data['code'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$code = code;
    result$data['code'] = l$code;
    return result$data;
  }

  CopyWith$Variables$Query$GetCountry<Variables$Query$GetCountry>
      get copyWith => CopyWith$Variables$Query$GetCountry(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Variables$Query$GetCountry) ||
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

abstract class CopyWith$Variables$Query$GetCountry<TRes> {
  factory CopyWith$Variables$Query$GetCountry(
    Variables$Query$GetCountry instance,
    TRes Function(Variables$Query$GetCountry) then,
  ) = _CopyWithImpl$Variables$Query$GetCountry;

  factory CopyWith$Variables$Query$GetCountry.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$GetCountry;

  TRes call({String? code});
}

class _CopyWithImpl$Variables$Query$GetCountry<TRes>
    implements CopyWith$Variables$Query$GetCountry<TRes> {
  _CopyWithImpl$Variables$Query$GetCountry(
    this._instance,
    this._then,
  );

  final Variables$Query$GetCountry _instance;

  final TRes Function(Variables$Query$GetCountry) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? code = _undefined}) => _then(Variables$Query$GetCountry._({
        ..._instance._$data,
        if (code != _undefined && code != null) 'code': (code as String),
      }));
}

class _CopyWithStubImpl$Variables$Query$GetCountry<TRes>
    implements CopyWith$Variables$Query$GetCountry<TRes> {
  _CopyWithStubImpl$Variables$Query$GetCountry(this._res);

  TRes _res;

  call({String? code}) => _res;
}

class Query$GetCountry {
  Query$GetCountry({
    this.country,
    this.$__typename = 'Query',
  });

  factory Query$GetCountry.fromJson(Map<String, dynamic> json) {
    final l$country = json['country'];
    final l$$__typename = json['__typename'];
    return Query$GetCountry(
      country: l$country == null
          ? null
          : Query$GetCountry$country.fromJson(
              (l$country as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$GetCountry$country? country;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$country = country;
    _resultData['country'] = l$country?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$country = country;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$country,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$GetCountry) || runtimeType != other.runtimeType) {
      return false;
    }
    final l$country = country;
    final lOther$country = other.country;
    if (l$country != lOther$country) {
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

extension UtilityExtension$Query$GetCountry on Query$GetCountry {
  CopyWith$Query$GetCountry<Query$GetCountry> get copyWith =>
      CopyWith$Query$GetCountry(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetCountry<TRes> {
  factory CopyWith$Query$GetCountry(
    Query$GetCountry instance,
    TRes Function(Query$GetCountry) then,
  ) = _CopyWithImpl$Query$GetCountry;

  factory CopyWith$Query$GetCountry.stub(TRes res) =
      _CopyWithStubImpl$Query$GetCountry;

  TRes call({
    Query$GetCountry$country? country,
    String? $__typename,
  });
  CopyWith$Query$GetCountry$country<TRes> get country;
}

class _CopyWithImpl$Query$GetCountry<TRes>
    implements CopyWith$Query$GetCountry<TRes> {
  _CopyWithImpl$Query$GetCountry(
    this._instance,
    this._then,
  );

  final Query$GetCountry _instance;

  final TRes Function(Query$GetCountry) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? country = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$GetCountry(
        country: country == _undefined
            ? _instance.country
            : (country as Query$GetCountry$country?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$GetCountry$country<TRes> get country {
    final local$country = _instance.country;
    return local$country == null
        ? CopyWith$Query$GetCountry$country.stub(_then(_instance))
        : CopyWith$Query$GetCountry$country(
            local$country, (e) => call(country: e));
  }
}

class _CopyWithStubImpl$Query$GetCountry<TRes>
    implements CopyWith$Query$GetCountry<TRes> {
  _CopyWithStubImpl$Query$GetCountry(this._res);

  TRes _res;

  call({
    Query$GetCountry$country? country,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$GetCountry$country<TRes> get country =>
      CopyWith$Query$GetCountry$country.stub(_res);
}

const documentNodeQueryGetCountry = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.query,
    name: NameNode(value: 'GetCountry'),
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
        name: NameNode(value: 'country'),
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
            name: NameNode(value: 'emoji'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
          FieldNode(
            name: NameNode(value: 'capital'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
          FieldNode(
            name: NameNode(value: 'currency'),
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
Query$GetCountry _parserFn$Query$GetCountry(Map<String, dynamic> data) =>
    Query$GetCountry.fromJson(data);
typedef OnQueryComplete$Query$GetCountry = FutureOr<void> Function(
  Map<String, dynamic>?,
  Query$GetCountry?,
);

class Options$Query$GetCountry extends graphql.QueryOptions<Query$GetCountry> {
  Options$Query$GetCountry({
    String? operationName,
    required Variables$Query$GetCountry variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetCountry? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$GetCountry? onComplete,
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
                    data == null ? null : _parserFn$Query$GetCountry(data),
                  ),
          onError: onError,
          document: documentNodeQueryGetCountry,
          parserFn: _parserFn$Query$GetCountry,
        );

  final OnQueryComplete$Query$GetCountry? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onComplete == null
            ? super.properties
            : super.properties.where((property) => property != onComplete),
        onCompleteWithParsed,
      ];
}

class WatchOptions$Query$GetCountry
    extends graphql.WatchQueryOptions<Query$GetCountry> {
  WatchOptions$Query$GetCountry({
    String? operationName,
    required Variables$Query$GetCountry variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetCountry? typedOptimisticResult,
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
          document: documentNodeQueryGetCountry,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Query$GetCountry,
        );
}

class FetchMoreOptions$Query$GetCountry extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$GetCountry({
    required graphql.UpdateQuery updateQuery,
    required Variables$Query$GetCountry variables,
  }) : super(
          updateQuery: updateQuery,
          variables: variables.toJson(),
          document: documentNodeQueryGetCountry,
        );
}

extension ClientExtension$Query$GetCountry on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$GetCountry>> query$GetCountry(
          Options$Query$GetCountry options) async =>
      await this.query(options);

  graphql.ObservableQuery<Query$GetCountry> watchQuery$GetCountry(
          WatchOptions$Query$GetCountry options) =>
      this.watchQuery(options);

  void writeQuery$GetCountry({
    required Query$GetCountry data,
    required Variables$Query$GetCountry variables,
    bool broadcast = true,
  }) =>
      this.writeQuery(
        graphql.Request(
          operation: graphql.Operation(document: documentNodeQueryGetCountry),
          variables: variables.toJson(),
        ),
        data: data.toJson(),
        broadcast: broadcast,
      );

  Query$GetCountry? readQuery$GetCountry({
    required Variables$Query$GetCountry variables,
    bool optimistic = true,
  }) {
    final result = this.readQuery(
      graphql.Request(
        operation: graphql.Operation(document: documentNodeQueryGetCountry),
        variables: variables.toJson(),
      ),
      optimistic: optimistic,
    );
    return result == null ? null : Query$GetCountry.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$GetCountry> useQuery$GetCountry(
        Options$Query$GetCountry options) =>
    graphql_flutter.useQuery(options);
graphql.ObservableQuery<Query$GetCountry> useWatchQuery$GetCountry(
        WatchOptions$Query$GetCountry options) =>
    graphql_flutter.useWatchQuery(options);

class Query$GetCountry$Widget extends graphql_flutter.Query<Query$GetCountry> {
  Query$GetCountry$Widget({
    widgets.Key? key,
    required Options$Query$GetCountry options,
    required graphql_flutter.QueryBuilder<Query$GetCountry> builder,
  }) : super(
          key: key,
          options: options,
          builder: builder,
        );
}

class Query$GetCountry$country {
  Query$GetCountry$country({
    required this.code,
    required this.name,
    required this.emoji,
    this.capital,
    this.currency,
    this.$__typename = 'Country',
  });

  factory Query$GetCountry$country.fromJson(Map<String, dynamic> json) {
    final l$code = json['code'];
    final l$name = json['name'];
    final l$emoji = json['emoji'];
    final l$capital = json['capital'];
    final l$currency = json['currency'];
    final l$$__typename = json['__typename'];
    return Query$GetCountry$country(
      code: (l$code as String),
      name: (l$name as String),
      emoji: (l$emoji as String),
      capital: (l$capital as String?),
      currency: (l$currency as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String code;

  final String name;

  final String emoji;

  final String? capital;

  final String? currency;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$code = code;
    _resultData['code'] = l$code;
    final l$name = name;
    _resultData['name'] = l$name;
    final l$emoji = emoji;
    _resultData['emoji'] = l$emoji;
    final l$capital = capital;
    _resultData['capital'] = l$capital;
    final l$currency = currency;
    _resultData['currency'] = l$currency;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$code = code;
    final l$name = name;
    final l$emoji = emoji;
    final l$capital = capital;
    final l$currency = currency;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$code,
      l$name,
      l$emoji,
      l$capital,
      l$currency,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$GetCountry$country) ||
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
    final l$emoji = emoji;
    final lOther$emoji = other.emoji;
    if (l$emoji != lOther$emoji) {
      return false;
    }
    final l$capital = capital;
    final lOther$capital = other.capital;
    if (l$capital != lOther$capital) {
      return false;
    }
    final l$currency = currency;
    final lOther$currency = other.currency;
    if (l$currency != lOther$currency) {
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

extension UtilityExtension$Query$GetCountry$country
    on Query$GetCountry$country {
  CopyWith$Query$GetCountry$country<Query$GetCountry$country> get copyWith =>
      CopyWith$Query$GetCountry$country(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetCountry$country<TRes> {
  factory CopyWith$Query$GetCountry$country(
    Query$GetCountry$country instance,
    TRes Function(Query$GetCountry$country) then,
  ) = _CopyWithImpl$Query$GetCountry$country;

  factory CopyWith$Query$GetCountry$country.stub(TRes res) =
      _CopyWithStubImpl$Query$GetCountry$country;

  TRes call({
    String? code,
    String? name,
    String? emoji,
    String? capital,
    String? currency,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetCountry$country<TRes>
    implements CopyWith$Query$GetCountry$country<TRes> {
  _CopyWithImpl$Query$GetCountry$country(
    this._instance,
    this._then,
  );

  final Query$GetCountry$country _instance;

  final TRes Function(Query$GetCountry$country) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? code = _undefined,
    Object? name = _undefined,
    Object? emoji = _undefined,
    Object? capital = _undefined,
    Object? currency = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$GetCountry$country(
        code: code == _undefined || code == null
            ? _instance.code
            : (code as String),
        name: name == _undefined || name == null
            ? _instance.name
            : (name as String),
        emoji: emoji == _undefined || emoji == null
            ? _instance.emoji
            : (emoji as String),
        capital:
            capital == _undefined ? _instance.capital : (capital as String?),
        currency:
            currency == _undefined ? _instance.currency : (currency as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$GetCountry$country<TRes>
    implements CopyWith$Query$GetCountry$country<TRes> {
  _CopyWithStubImpl$Query$GetCountry$country(this._res);

  TRes _res;

  call({
    String? code,
    String? name,
    String? emoji,
    String? capital,
    String? currency,
    String? $__typename,
  }) =>
      _res;
}

class Query$GetCountries {
  Query$GetCountries({
    required this.countries,
    this.$__typename = 'Query',
  });

  factory Query$GetCountries.fromJson(Map<String, dynamic> json) {
    final l$countries = json['countries'];
    final l$$__typename = json['__typename'];
    return Query$GetCountries(
      countries: (l$countries as List<dynamic>)
          .map((e) => Query$GetCountries$countries.fromJson(
              (e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Query$GetCountries$countries> countries;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$countries = countries;
    _resultData['countries'] = l$countries.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$countries = countries;
    final l$$__typename = $__typename;
    return Object.hashAll([
      Object.hashAll(l$countries.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$GetCountries) || runtimeType != other.runtimeType) {
      return false;
    }
    final l$countries = countries;
    final lOther$countries = other.countries;
    if (l$countries.length != lOther$countries.length) {
      return false;
    }
    for (int i = 0; i < l$countries.length; i++) {
      final l$countries$entry = l$countries[i];
      final lOther$countries$entry = lOther$countries[i];
      if (l$countries$entry != lOther$countries$entry) {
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

extension UtilityExtension$Query$GetCountries on Query$GetCountries {
  CopyWith$Query$GetCountries<Query$GetCountries> get copyWith =>
      CopyWith$Query$GetCountries(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetCountries<TRes> {
  factory CopyWith$Query$GetCountries(
    Query$GetCountries instance,
    TRes Function(Query$GetCountries) then,
  ) = _CopyWithImpl$Query$GetCountries;

  factory CopyWith$Query$GetCountries.stub(TRes res) =
      _CopyWithStubImpl$Query$GetCountries;

  TRes call({
    List<Query$GetCountries$countries>? countries,
    String? $__typename,
  });
  TRes countries(
      Iterable<Query$GetCountries$countries> Function(
              Iterable<
                  CopyWith$Query$GetCountries$countries<
                      Query$GetCountries$countries>>)
          _fn);
}

class _CopyWithImpl$Query$GetCountries<TRes>
    implements CopyWith$Query$GetCountries<TRes> {
  _CopyWithImpl$Query$GetCountries(
    this._instance,
    this._then,
  );

  final Query$GetCountries _instance;

  final TRes Function(Query$GetCountries) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? countries = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$GetCountries(
        countries: countries == _undefined || countries == null
            ? _instance.countries
            : (countries as List<Query$GetCountries$countries>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  TRes countries(
          Iterable<Query$GetCountries$countries> Function(
                  Iterable<
                      CopyWith$Query$GetCountries$countries<
                          Query$GetCountries$countries>>)
              _fn) =>
      call(
          countries: _fn(_instance.countries
              .map((e) => CopyWith$Query$GetCountries$countries(
                    e,
                    (i) => i,
                  ))).toList());
}

class _CopyWithStubImpl$Query$GetCountries<TRes>
    implements CopyWith$Query$GetCountries<TRes> {
  _CopyWithStubImpl$Query$GetCountries(this._res);

  TRes _res;

  call({
    List<Query$GetCountries$countries>? countries,
    String? $__typename,
  }) =>
      _res;

  countries(_fn) => _res;
}

const documentNodeQueryGetCountries = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.query,
    name: NameNode(value: 'GetCountries'),
    variableDefinitions: [],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'countries'),
        alias: null,
        arguments: [],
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
            name: NameNode(value: 'emoji'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
          FieldNode(
            name: NameNode(value: 'capital'),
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
Query$GetCountries _parserFn$Query$GetCountries(Map<String, dynamic> data) =>
    Query$GetCountries.fromJson(data);
typedef OnQueryComplete$Query$GetCountries = FutureOr<void> Function(
  Map<String, dynamic>?,
  Query$GetCountries?,
);

class Options$Query$GetCountries
    extends graphql.QueryOptions<Query$GetCountries> {
  Options$Query$GetCountries({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetCountries? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$GetCountries? onComplete,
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
                    data == null ? null : _parserFn$Query$GetCountries(data),
                  ),
          onError: onError,
          document: documentNodeQueryGetCountries,
          parserFn: _parserFn$Query$GetCountries,
        );

  final OnQueryComplete$Query$GetCountries? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onComplete == null
            ? super.properties
            : super.properties.where((property) => property != onComplete),
        onCompleteWithParsed,
      ];
}

class WatchOptions$Query$GetCountries
    extends graphql.WatchQueryOptions<Query$GetCountries> {
  WatchOptions$Query$GetCountries({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetCountries? typedOptimisticResult,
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
          document: documentNodeQueryGetCountries,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Query$GetCountries,
        );
}

class FetchMoreOptions$Query$GetCountries extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$GetCountries(
      {required graphql.UpdateQuery updateQuery})
      : super(
          updateQuery: updateQuery,
          document: documentNodeQueryGetCountries,
        );
}

extension ClientExtension$Query$GetCountries on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$GetCountries>> query$GetCountries(
          [Options$Query$GetCountries? options]) async =>
      await this.query(options ?? Options$Query$GetCountries());

  graphql.ObservableQuery<Query$GetCountries> watchQuery$GetCountries(
          [WatchOptions$Query$GetCountries? options]) =>
      this.watchQuery(options ?? WatchOptions$Query$GetCountries());

  void writeQuery$GetCountries({
    required Query$GetCountries data,
    bool broadcast = true,
  }) =>
      this.writeQuery(
        graphql.Request(
            operation:
                graphql.Operation(document: documentNodeQueryGetCountries)),
        data: data.toJson(),
        broadcast: broadcast,
      );

  Query$GetCountries? readQuery$GetCountries({bool optimistic = true}) {
    final result = this.readQuery(
      graphql.Request(
          operation:
              graphql.Operation(document: documentNodeQueryGetCountries)),
      optimistic: optimistic,
    );
    return result == null ? null : Query$GetCountries.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$GetCountries> useQuery$GetCountries(
        [Options$Query$GetCountries? options]) =>
    graphql_flutter.useQuery(options ?? Options$Query$GetCountries());
graphql.ObservableQuery<Query$GetCountries> useWatchQuery$GetCountries(
        [WatchOptions$Query$GetCountries? options]) =>
    graphql_flutter.useWatchQuery(options ?? WatchOptions$Query$GetCountries());

class Query$GetCountries$Widget
    extends graphql_flutter.Query<Query$GetCountries> {
  Query$GetCountries$Widget({
    widgets.Key? key,
    Options$Query$GetCountries? options,
    required graphql_flutter.QueryBuilder<Query$GetCountries> builder,
  }) : super(
          key: key,
          options: options ?? Options$Query$GetCountries(),
          builder: builder,
        );
}

class Query$GetCountries$countries {
  Query$GetCountries$countries({
    required this.code,
    required this.name,
    required this.emoji,
    this.capital,
    this.$__typename = 'Country',
  });

  factory Query$GetCountries$countries.fromJson(Map<String, dynamic> json) {
    final l$code = json['code'];
    final l$name = json['name'];
    final l$emoji = json['emoji'];
    final l$capital = json['capital'];
    final l$$__typename = json['__typename'];
    return Query$GetCountries$countries(
      code: (l$code as String),
      name: (l$name as String),
      emoji: (l$emoji as String),
      capital: (l$capital as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String code;

  final String name;

  final String emoji;

  final String? capital;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$code = code;
    _resultData['code'] = l$code;
    final l$name = name;
    _resultData['name'] = l$name;
    final l$emoji = emoji;
    _resultData['emoji'] = l$emoji;
    final l$capital = capital;
    _resultData['capital'] = l$capital;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$code = code;
    final l$name = name;
    final l$emoji = emoji;
    final l$capital = capital;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$code,
      l$name,
      l$emoji,
      l$capital,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$GetCountries$countries) ||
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
    final l$emoji = emoji;
    final lOther$emoji = other.emoji;
    if (l$emoji != lOther$emoji) {
      return false;
    }
    final l$capital = capital;
    final lOther$capital = other.capital;
    if (l$capital != lOther$capital) {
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

extension UtilityExtension$Query$GetCountries$countries
    on Query$GetCountries$countries {
  CopyWith$Query$GetCountries$countries<Query$GetCountries$countries>
      get copyWith => CopyWith$Query$GetCountries$countries(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$GetCountries$countries<TRes> {
  factory CopyWith$Query$GetCountries$countries(
    Query$GetCountries$countries instance,
    TRes Function(Query$GetCountries$countries) then,
  ) = _CopyWithImpl$Query$GetCountries$countries;

  factory CopyWith$Query$GetCountries$countries.stub(TRes res) =
      _CopyWithStubImpl$Query$GetCountries$countries;

  TRes call({
    String? code,
    String? name,
    String? emoji,
    String? capital,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetCountries$countries<TRes>
    implements CopyWith$Query$GetCountries$countries<TRes> {
  _CopyWithImpl$Query$GetCountries$countries(
    this._instance,
    this._then,
  );

  final Query$GetCountries$countries _instance;

  final TRes Function(Query$GetCountries$countries) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? code = _undefined,
    Object? name = _undefined,
    Object? emoji = _undefined,
    Object? capital = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$GetCountries$countries(
        code: code == _undefined || code == null
            ? _instance.code
            : (code as String),
        name: name == _undefined || name == null
            ? _instance.name
            : (name as String),
        emoji: emoji == _undefined || emoji == null
            ? _instance.emoji
            : (emoji as String),
        capital:
            capital == _undefined ? _instance.capital : (capital as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$GetCountries$countries<TRes>
    implements CopyWith$Query$GetCountries$countries<TRes> {
  _CopyWithStubImpl$Query$GetCountries$countries(this._res);

  TRes _res;

  call({
    String? code,
    String? name,
    String? emoji,
    String? capital,
    String? $__typename,
  }) =>
      _res;
}

class Variables$Query$GetContinent {
  factory Variables$Query$GetContinent({required String code}) =>
      Variables$Query$GetContinent._({
        r'code': code,
      });

  Variables$Query$GetContinent._(this._$data);

  factory Variables$Query$GetContinent.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$code = data['code'];
    result$data['code'] = (l$code as String);
    return Variables$Query$GetContinent._(result$data);
  }

  Map<String, dynamic> _$data;

  String get code => (_$data['code'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$code = code;
    result$data['code'] = l$code;
    return result$data;
  }

  CopyWith$Variables$Query$GetContinent<Variables$Query$GetContinent>
      get copyWith => CopyWith$Variables$Query$GetContinent(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Variables$Query$GetContinent) ||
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

abstract class CopyWith$Variables$Query$GetContinent<TRes> {
  factory CopyWith$Variables$Query$GetContinent(
    Variables$Query$GetContinent instance,
    TRes Function(Variables$Query$GetContinent) then,
  ) = _CopyWithImpl$Variables$Query$GetContinent;

  factory CopyWith$Variables$Query$GetContinent.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$GetContinent;

  TRes call({String? code});
}

class _CopyWithImpl$Variables$Query$GetContinent<TRes>
    implements CopyWith$Variables$Query$GetContinent<TRes> {
  _CopyWithImpl$Variables$Query$GetContinent(
    this._instance,
    this._then,
  );

  final Variables$Query$GetContinent _instance;

  final TRes Function(Variables$Query$GetContinent) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? code = _undefined}) =>
      _then(Variables$Query$GetContinent._({
        ..._instance._$data,
        if (code != _undefined && code != null) 'code': (code as String),
      }));
}

class _CopyWithStubImpl$Variables$Query$GetContinent<TRes>
    implements CopyWith$Variables$Query$GetContinent<TRes> {
  _CopyWithStubImpl$Variables$Query$GetContinent(this._res);

  TRes _res;

  call({String? code}) => _res;
}

class Query$GetContinent {
  Query$GetContinent({
    this.continent,
    this.$__typename = 'Query',
  });

  factory Query$GetContinent.fromJson(Map<String, dynamic> json) {
    final l$continent = json['continent'];
    final l$$__typename = json['__typename'];
    return Query$GetContinent(
      continent: l$continent == null
          ? null
          : Query$GetContinent$continent.fromJson(
              (l$continent as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$GetContinent$continent? continent;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$continent = continent;
    _resultData['continent'] = l$continent?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$continent = continent;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$continent,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$GetContinent) || runtimeType != other.runtimeType) {
      return false;
    }
    final l$continent = continent;
    final lOther$continent = other.continent;
    if (l$continent != lOther$continent) {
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

extension UtilityExtension$Query$GetContinent on Query$GetContinent {
  CopyWith$Query$GetContinent<Query$GetContinent> get copyWith =>
      CopyWith$Query$GetContinent(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetContinent<TRes> {
  factory CopyWith$Query$GetContinent(
    Query$GetContinent instance,
    TRes Function(Query$GetContinent) then,
  ) = _CopyWithImpl$Query$GetContinent;

  factory CopyWith$Query$GetContinent.stub(TRes res) =
      _CopyWithStubImpl$Query$GetContinent;

  TRes call({
    Query$GetContinent$continent? continent,
    String? $__typename,
  });
  CopyWith$Query$GetContinent$continent<TRes> get continent;
}

class _CopyWithImpl$Query$GetContinent<TRes>
    implements CopyWith$Query$GetContinent<TRes> {
  _CopyWithImpl$Query$GetContinent(
    this._instance,
    this._then,
  );

  final Query$GetContinent _instance;

  final TRes Function(Query$GetContinent) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? continent = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$GetContinent(
        continent: continent == _undefined
            ? _instance.continent
            : (continent as Query$GetContinent$continent?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$GetContinent$continent<TRes> get continent {
    final local$continent = _instance.continent;
    return local$continent == null
        ? CopyWith$Query$GetContinent$continent.stub(_then(_instance))
        : CopyWith$Query$GetContinent$continent(
            local$continent, (e) => call(continent: e));
  }
}

class _CopyWithStubImpl$Query$GetContinent<TRes>
    implements CopyWith$Query$GetContinent<TRes> {
  _CopyWithStubImpl$Query$GetContinent(this._res);

  TRes _res;

  call({
    Query$GetContinent$continent? continent,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$GetContinent$continent<TRes> get continent =>
      CopyWith$Query$GetContinent$continent.stub(_res);
}

const documentNodeQueryGetContinent = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.query,
    name: NameNode(value: 'GetContinent'),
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
        name: NameNode(value: 'continent'),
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
            name: NameNode(value: 'countries'),
            alias: null,
            arguments: [],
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
                name: NameNode(value: 'emoji'),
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
Query$GetContinent _parserFn$Query$GetContinent(Map<String, dynamic> data) =>
    Query$GetContinent.fromJson(data);
typedef OnQueryComplete$Query$GetContinent = FutureOr<void> Function(
  Map<String, dynamic>?,
  Query$GetContinent?,
);

class Options$Query$GetContinent
    extends graphql.QueryOptions<Query$GetContinent> {
  Options$Query$GetContinent({
    String? operationName,
    required Variables$Query$GetContinent variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetContinent? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$GetContinent? onComplete,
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
                    data == null ? null : _parserFn$Query$GetContinent(data),
                  ),
          onError: onError,
          document: documentNodeQueryGetContinent,
          parserFn: _parserFn$Query$GetContinent,
        );

  final OnQueryComplete$Query$GetContinent? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onComplete == null
            ? super.properties
            : super.properties.where((property) => property != onComplete),
        onCompleteWithParsed,
      ];
}

class WatchOptions$Query$GetContinent
    extends graphql.WatchQueryOptions<Query$GetContinent> {
  WatchOptions$Query$GetContinent({
    String? operationName,
    required Variables$Query$GetContinent variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetContinent? typedOptimisticResult,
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
          document: documentNodeQueryGetContinent,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Query$GetContinent,
        );
}

class FetchMoreOptions$Query$GetContinent extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$GetContinent({
    required graphql.UpdateQuery updateQuery,
    required Variables$Query$GetContinent variables,
  }) : super(
          updateQuery: updateQuery,
          variables: variables.toJson(),
          document: documentNodeQueryGetContinent,
        );
}

extension ClientExtension$Query$GetContinent on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$GetContinent>> query$GetContinent(
          Options$Query$GetContinent options) async =>
      await this.query(options);

  graphql.ObservableQuery<Query$GetContinent> watchQuery$GetContinent(
          WatchOptions$Query$GetContinent options) =>
      this.watchQuery(options);

  void writeQuery$GetContinent({
    required Query$GetContinent data,
    required Variables$Query$GetContinent variables,
    bool broadcast = true,
  }) =>
      this.writeQuery(
        graphql.Request(
          operation: graphql.Operation(document: documentNodeQueryGetContinent),
          variables: variables.toJson(),
        ),
        data: data.toJson(),
        broadcast: broadcast,
      );

  Query$GetContinent? readQuery$GetContinent({
    required Variables$Query$GetContinent variables,
    bool optimistic = true,
  }) {
    final result = this.readQuery(
      graphql.Request(
        operation: graphql.Operation(document: documentNodeQueryGetContinent),
        variables: variables.toJson(),
      ),
      optimistic: optimistic,
    );
    return result == null ? null : Query$GetContinent.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$GetContinent> useQuery$GetContinent(
        Options$Query$GetContinent options) =>
    graphql_flutter.useQuery(options);
graphql.ObservableQuery<Query$GetContinent> useWatchQuery$GetContinent(
        WatchOptions$Query$GetContinent options) =>
    graphql_flutter.useWatchQuery(options);

class Query$GetContinent$Widget
    extends graphql_flutter.Query<Query$GetContinent> {
  Query$GetContinent$Widget({
    widgets.Key? key,
    required Options$Query$GetContinent options,
    required graphql_flutter.QueryBuilder<Query$GetContinent> builder,
  }) : super(
          key: key,
          options: options,
          builder: builder,
        );
}

class Query$GetContinent$continent {
  Query$GetContinent$continent({
    required this.code,
    required this.name,
    required this.countries,
    this.$__typename = 'Continent',
  });

  factory Query$GetContinent$continent.fromJson(Map<String, dynamic> json) {
    final l$code = json['code'];
    final l$name = json['name'];
    final l$countries = json['countries'];
    final l$$__typename = json['__typename'];
    return Query$GetContinent$continent(
      code: (l$code as String),
      name: (l$name as String),
      countries: (l$countries as List<dynamic>)
          .map((e) => Query$GetContinent$continent$countries.fromJson(
              (e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final String code;

  final String name;

  final List<Query$GetContinent$continent$countries> countries;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$code = code;
    _resultData['code'] = l$code;
    final l$name = name;
    _resultData['name'] = l$name;
    final l$countries = countries;
    _resultData['countries'] = l$countries.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$code = code;
    final l$name = name;
    final l$countries = countries;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$code,
      l$name,
      Object.hashAll(l$countries.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$GetContinent$continent) ||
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
    final l$countries = countries;
    final lOther$countries = other.countries;
    if (l$countries.length != lOther$countries.length) {
      return false;
    }
    for (int i = 0; i < l$countries.length; i++) {
      final l$countries$entry = l$countries[i];
      final lOther$countries$entry = lOther$countries[i];
      if (l$countries$entry != lOther$countries$entry) {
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

extension UtilityExtension$Query$GetContinent$continent
    on Query$GetContinent$continent {
  CopyWith$Query$GetContinent$continent<Query$GetContinent$continent>
      get copyWith => CopyWith$Query$GetContinent$continent(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$GetContinent$continent<TRes> {
  factory CopyWith$Query$GetContinent$continent(
    Query$GetContinent$continent instance,
    TRes Function(Query$GetContinent$continent) then,
  ) = _CopyWithImpl$Query$GetContinent$continent;

  factory CopyWith$Query$GetContinent$continent.stub(TRes res) =
      _CopyWithStubImpl$Query$GetContinent$continent;

  TRes call({
    String? code,
    String? name,
    List<Query$GetContinent$continent$countries>? countries,
    String? $__typename,
  });
  TRes countries(
      Iterable<Query$GetContinent$continent$countries> Function(
              Iterable<
                  CopyWith$Query$GetContinent$continent$countries<
                      Query$GetContinent$continent$countries>>)
          _fn);
}

class _CopyWithImpl$Query$GetContinent$continent<TRes>
    implements CopyWith$Query$GetContinent$continent<TRes> {
  _CopyWithImpl$Query$GetContinent$continent(
    this._instance,
    this._then,
  );

  final Query$GetContinent$continent _instance;

  final TRes Function(Query$GetContinent$continent) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? code = _undefined,
    Object? name = _undefined,
    Object? countries = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$GetContinent$continent(
        code: code == _undefined || code == null
            ? _instance.code
            : (code as String),
        name: name == _undefined || name == null
            ? _instance.name
            : (name as String),
        countries: countries == _undefined || countries == null
            ? _instance.countries
            : (countries as List<Query$GetContinent$continent$countries>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  TRes countries(
          Iterable<Query$GetContinent$continent$countries> Function(
                  Iterable<
                      CopyWith$Query$GetContinent$continent$countries<
                          Query$GetContinent$continent$countries>>)
              _fn) =>
      call(
          countries: _fn(_instance.countries
              .map((e) => CopyWith$Query$GetContinent$continent$countries(
                    e,
                    (i) => i,
                  ))).toList());
}

class _CopyWithStubImpl$Query$GetContinent$continent<TRes>
    implements CopyWith$Query$GetContinent$continent<TRes> {
  _CopyWithStubImpl$Query$GetContinent$continent(this._res);

  TRes _res;

  call({
    String? code,
    String? name,
    List<Query$GetContinent$continent$countries>? countries,
    String? $__typename,
  }) =>
      _res;

  countries(_fn) => _res;
}

class Query$GetContinent$continent$countries {
  Query$GetContinent$continent$countries({
    required this.code,
    required this.name,
    required this.emoji,
    this.$__typename = 'Country',
  });

  factory Query$GetContinent$continent$countries.fromJson(
      Map<String, dynamic> json) {
    final l$code = json['code'];
    final l$name = json['name'];
    final l$emoji = json['emoji'];
    final l$$__typename = json['__typename'];
    return Query$GetContinent$continent$countries(
      code: (l$code as String),
      name: (l$name as String),
      emoji: (l$emoji as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String code;

  final String name;

  final String emoji;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$code = code;
    _resultData['code'] = l$code;
    final l$name = name;
    _resultData['name'] = l$name;
    final l$emoji = emoji;
    _resultData['emoji'] = l$emoji;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$code = code;
    final l$name = name;
    final l$emoji = emoji;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$code,
      l$name,
      l$emoji,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$GetContinent$continent$countries) ||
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
    final l$emoji = emoji;
    final lOther$emoji = other.emoji;
    if (l$emoji != lOther$emoji) {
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

extension UtilityExtension$Query$GetContinent$continent$countries
    on Query$GetContinent$continent$countries {
  CopyWith$Query$GetContinent$continent$countries<
          Query$GetContinent$continent$countries>
      get copyWith => CopyWith$Query$GetContinent$continent$countries(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$GetContinent$continent$countries<TRes> {
  factory CopyWith$Query$GetContinent$continent$countries(
    Query$GetContinent$continent$countries instance,
    TRes Function(Query$GetContinent$continent$countries) then,
  ) = _CopyWithImpl$Query$GetContinent$continent$countries;

  factory CopyWith$Query$GetContinent$continent$countries.stub(TRes res) =
      _CopyWithStubImpl$Query$GetContinent$continent$countries;

  TRes call({
    String? code,
    String? name,
    String? emoji,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetContinent$continent$countries<TRes>
    implements CopyWith$Query$GetContinent$continent$countries<TRes> {
  _CopyWithImpl$Query$GetContinent$continent$countries(
    this._instance,
    this._then,
  );

  final Query$GetContinent$continent$countries _instance;

  final TRes Function(Query$GetContinent$continent$countries) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? code = _undefined,
    Object? name = _undefined,
    Object? emoji = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$GetContinent$continent$countries(
        code: code == _undefined || code == null
            ? _instance.code
            : (code as String),
        name: name == _undefined || name == null
            ? _instance.name
            : (name as String),
        emoji: emoji == _undefined || emoji == null
            ? _instance.emoji
            : (emoji as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$GetContinent$continent$countries<TRes>
    implements CopyWith$Query$GetContinent$continent$countries<TRes> {
  _CopyWithStubImpl$Query$GetContinent$continent$countries(this._res);

  TRes _res;

  call({
    String? code,
    String? name,
    String? emoji,
    String? $__typename,
  }) =>
      _res;
}

class Query$GetContinents {
  Query$GetContinents({
    required this.continents,
    this.$__typename = 'Query',
  });

  factory Query$GetContinents.fromJson(Map<String, dynamic> json) {
    final l$continents = json['continents'];
    final l$$__typename = json['__typename'];
    return Query$GetContinents(
      continents: (l$continents as List<dynamic>)
          .map((e) => Query$GetContinents$continents.fromJson(
              (e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Query$GetContinents$continents> continents;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$continents = continents;
    _resultData['continents'] = l$continents.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$continents = continents;
    final l$$__typename = $__typename;
    return Object.hashAll([
      Object.hashAll(l$continents.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$GetContinents) || runtimeType != other.runtimeType) {
      return false;
    }
    final l$continents = continents;
    final lOther$continents = other.continents;
    if (l$continents.length != lOther$continents.length) {
      return false;
    }
    for (int i = 0; i < l$continents.length; i++) {
      final l$continents$entry = l$continents[i];
      final lOther$continents$entry = lOther$continents[i];
      if (l$continents$entry != lOther$continents$entry) {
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

extension UtilityExtension$Query$GetContinents on Query$GetContinents {
  CopyWith$Query$GetContinents<Query$GetContinents> get copyWith =>
      CopyWith$Query$GetContinents(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetContinents<TRes> {
  factory CopyWith$Query$GetContinents(
    Query$GetContinents instance,
    TRes Function(Query$GetContinents) then,
  ) = _CopyWithImpl$Query$GetContinents;

  factory CopyWith$Query$GetContinents.stub(TRes res) =
      _CopyWithStubImpl$Query$GetContinents;

  TRes call({
    List<Query$GetContinents$continents>? continents,
    String? $__typename,
  });
  TRes continents(
      Iterable<Query$GetContinents$continents> Function(
              Iterable<
                  CopyWith$Query$GetContinents$continents<
                      Query$GetContinents$continents>>)
          _fn);
}

class _CopyWithImpl$Query$GetContinents<TRes>
    implements CopyWith$Query$GetContinents<TRes> {
  _CopyWithImpl$Query$GetContinents(
    this._instance,
    this._then,
  );

  final Query$GetContinents _instance;

  final TRes Function(Query$GetContinents) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? continents = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$GetContinents(
        continents: continents == _undefined || continents == null
            ? _instance.continents
            : (continents as List<Query$GetContinents$continents>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  TRes continents(
          Iterable<Query$GetContinents$continents> Function(
                  Iterable<
                      CopyWith$Query$GetContinents$continents<
                          Query$GetContinents$continents>>)
              _fn) =>
      call(
          continents: _fn(_instance.continents
              .map((e) => CopyWith$Query$GetContinents$continents(
                    e,
                    (i) => i,
                  ))).toList());
}

class _CopyWithStubImpl$Query$GetContinents<TRes>
    implements CopyWith$Query$GetContinents<TRes> {
  _CopyWithStubImpl$Query$GetContinents(this._res);

  TRes _res;

  call({
    List<Query$GetContinents$continents>? continents,
    String? $__typename,
  }) =>
      _res;

  continents(_fn) => _res;
}

const documentNodeQueryGetContinents = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.query,
    name: NameNode(value: 'GetContinents'),
    variableDefinitions: [],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'continents'),
        alias: null,
        arguments: [],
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
Query$GetContinents _parserFn$Query$GetContinents(Map<String, dynamic> data) =>
    Query$GetContinents.fromJson(data);
typedef OnQueryComplete$Query$GetContinents = FutureOr<void> Function(
  Map<String, dynamic>?,
  Query$GetContinents?,
);

class Options$Query$GetContinents
    extends graphql.QueryOptions<Query$GetContinents> {
  Options$Query$GetContinents({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetContinents? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$GetContinents? onComplete,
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
                    data == null ? null : _parserFn$Query$GetContinents(data),
                  ),
          onError: onError,
          document: documentNodeQueryGetContinents,
          parserFn: _parserFn$Query$GetContinents,
        );

  final OnQueryComplete$Query$GetContinents? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onComplete == null
            ? super.properties
            : super.properties.where((property) => property != onComplete),
        onCompleteWithParsed,
      ];
}

class WatchOptions$Query$GetContinents
    extends graphql.WatchQueryOptions<Query$GetContinents> {
  WatchOptions$Query$GetContinents({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetContinents? typedOptimisticResult,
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
          document: documentNodeQueryGetContinents,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Query$GetContinents,
        );
}

class FetchMoreOptions$Query$GetContinents extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$GetContinents(
      {required graphql.UpdateQuery updateQuery})
      : super(
          updateQuery: updateQuery,
          document: documentNodeQueryGetContinents,
        );
}

extension ClientExtension$Query$GetContinents on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$GetContinents>> query$GetContinents(
          [Options$Query$GetContinents? options]) async =>
      await this.query(options ?? Options$Query$GetContinents());

  graphql.ObservableQuery<Query$GetContinents> watchQuery$GetContinents(
          [WatchOptions$Query$GetContinents? options]) =>
      this.watchQuery(options ?? WatchOptions$Query$GetContinents());

  void writeQuery$GetContinents({
    required Query$GetContinents data,
    bool broadcast = true,
  }) =>
      this.writeQuery(
        graphql.Request(
            operation:
                graphql.Operation(document: documentNodeQueryGetContinents)),
        data: data.toJson(),
        broadcast: broadcast,
      );

  Query$GetContinents? readQuery$GetContinents({bool optimistic = true}) {
    final result = this.readQuery(
      graphql.Request(
          operation:
              graphql.Operation(document: documentNodeQueryGetContinents)),
      optimistic: optimistic,
    );
    return result == null ? null : Query$GetContinents.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$GetContinents> useQuery$GetContinents(
        [Options$Query$GetContinents? options]) =>
    graphql_flutter.useQuery(options ?? Options$Query$GetContinents());
graphql.ObservableQuery<Query$GetContinents> useWatchQuery$GetContinents(
        [WatchOptions$Query$GetContinents? options]) =>
    graphql_flutter
        .useWatchQuery(options ?? WatchOptions$Query$GetContinents());

class Query$GetContinents$Widget
    extends graphql_flutter.Query<Query$GetContinents> {
  Query$GetContinents$Widget({
    widgets.Key? key,
    Options$Query$GetContinents? options,
    required graphql_flutter.QueryBuilder<Query$GetContinents> builder,
  }) : super(
          key: key,
          options: options ?? Options$Query$GetContinents(),
          builder: builder,
        );
}

class Query$GetContinents$continents {
  Query$GetContinents$continents({
    required this.code,
    required this.name,
    this.$__typename = 'Continent',
  });

  factory Query$GetContinents$continents.fromJson(Map<String, dynamic> json) {
    final l$code = json['code'];
    final l$name = json['name'];
    final l$$__typename = json['__typename'];
    return Query$GetContinents$continents(
      code: (l$code as String),
      name: (l$name as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String code;

  final String name;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$code = code;
    _resultData['code'] = l$code;
    final l$name = name;
    _resultData['name'] = l$name;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$code = code;
    final l$name = name;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$code,
      l$name,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$GetContinents$continents) ||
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
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$GetContinents$continents
    on Query$GetContinents$continents {
  CopyWith$Query$GetContinents$continents<Query$GetContinents$continents>
      get copyWith => CopyWith$Query$GetContinents$continents(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$GetContinents$continents<TRes> {
  factory CopyWith$Query$GetContinents$continents(
    Query$GetContinents$continents instance,
    TRes Function(Query$GetContinents$continents) then,
  ) = _CopyWithImpl$Query$GetContinents$continents;

  factory CopyWith$Query$GetContinents$continents.stub(TRes res) =
      _CopyWithStubImpl$Query$GetContinents$continents;

  TRes call({
    String? code,
    String? name,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetContinents$continents<TRes>
    implements CopyWith$Query$GetContinents$continents<TRes> {
  _CopyWithImpl$Query$GetContinents$continents(
    this._instance,
    this._then,
  );

  final Query$GetContinents$continents _instance;

  final TRes Function(Query$GetContinents$continents) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? code = _undefined,
    Object? name = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$GetContinents$continents(
        code: code == _undefined || code == null
            ? _instance.code
            : (code as String),
        name: name == _undefined || name == null
            ? _instance.name
            : (name as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$GetContinents$continents<TRes>
    implements CopyWith$Query$GetContinents$continents<TRes> {
  _CopyWithStubImpl$Query$GetContinents$continents(this._res);

  TRes _res;

  call({
    String? code,
    String? name,
    String? $__typename,
  }) =>
      _res;
}
