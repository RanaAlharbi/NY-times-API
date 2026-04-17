// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'articles_model.dart';

class ArticlesModelMapper extends ClassMapperBase<ArticlesModel> {
  ArticlesModelMapper._();

  static ArticlesModelMapper? _instance;
  static ArticlesModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = ArticlesModelMapper._());
      ResuletsModleMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'ArticlesModel';

  static String _$status(ArticlesModel v) => v.status;
  static const Field<ArticlesModel, String> _f$status = Field(
    'status',
    _$status,
  );
  static String _$copyright(ArticlesModel v) => v.copyright;
  static const Field<ArticlesModel, String> _f$copyright = Field(
    'copyright',
    _$copyright,
  );
  static int _$numResults(ArticlesModel v) => v.numResults;
  static const Field<ArticlesModel, int> _f$numResults = Field(
    'numResults',
    _$numResults,
    key: r'num_results',
  );
  static List<ResuletsModle> _$results(ArticlesModel v) => v.results;
  static const Field<ArticlesModel, List<ResuletsModle>> _f$results = Field(
    'results',
    _$results,
  );

  @override
  final MappableFields<ArticlesModel> fields = const {
    #status: _f$status,
    #copyright: _f$copyright,
    #numResults: _f$numResults,
    #results: _f$results,
  };

  static ArticlesModel _instantiate(DecodingData data) {
    return ArticlesModel(
      data.dec(_f$status),
      data.dec(_f$copyright),
      data.dec(_f$numResults),
      data.dec(_f$results),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static ArticlesModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<ArticlesModel>(map);
  }

  static ArticlesModel fromJson(String json) {
    return ensureInitialized().decodeJson<ArticlesModel>(json);
  }
}

mixin ArticlesModelMappable {
  String toJson() {
    return ArticlesModelMapper.ensureInitialized().encodeJson<ArticlesModel>(
      this as ArticlesModel,
    );
  }

  Map<String, dynamic> toMap() {
    return ArticlesModelMapper.ensureInitialized().encodeMap<ArticlesModel>(
      this as ArticlesModel,
    );
  }

  ArticlesModelCopyWith<ArticlesModel, ArticlesModel, ArticlesModel>
  get copyWith => _ArticlesModelCopyWithImpl<ArticlesModel, ArticlesModel>(
    this as ArticlesModel,
    $identity,
    $identity,
  );
  @override
  String toString() {
    return ArticlesModelMapper.ensureInitialized().stringifyValue(
      this as ArticlesModel,
    );
  }

  @override
  bool operator ==(Object other) {
    return ArticlesModelMapper.ensureInitialized().equalsValue(
      this as ArticlesModel,
      other,
    );
  }

  @override
  int get hashCode {
    return ArticlesModelMapper.ensureInitialized().hashValue(
      this as ArticlesModel,
    );
  }
}

extension ArticlesModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, ArticlesModel, $Out> {
  ArticlesModelCopyWith<$R, ArticlesModel, $Out> get $asArticlesModel =>
      $base.as((v, t, t2) => _ArticlesModelCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class ArticlesModelCopyWith<$R, $In extends ArticlesModel, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  ListCopyWith<
    $R,
    ResuletsModle,
    ResuletsModleCopyWith<$R, ResuletsModle, ResuletsModle>
  >
  get results;
  $R call({
    String? status,
    String? copyright,
    int? numResults,
    List<ResuletsModle>? results,
  });
  ArticlesModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _ArticlesModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, ArticlesModel, $Out>
    implements ArticlesModelCopyWith<$R, ArticlesModel, $Out> {
  _ArticlesModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<ArticlesModel> $mapper =
      ArticlesModelMapper.ensureInitialized();
  @override
  ListCopyWith<
    $R,
    ResuletsModle,
    ResuletsModleCopyWith<$R, ResuletsModle, ResuletsModle>
  >
  get results => ListCopyWith(
    $value.results,
    (v, t) => v.copyWith.$chain(t),
    (v) => call(results: v),
  );
  @override
  $R call({
    String? status,
    String? copyright,
    int? numResults,
    List<ResuletsModle>? results,
  }) => $apply(
    FieldCopyWithData({
      if (status != null) #status: status,
      if (copyright != null) #copyright: copyright,
      if (numResults != null) #numResults: numResults,
      if (results != null) #results: results,
    }),
  );
  @override
  ArticlesModel $make(CopyWithData data) => ArticlesModel(
    data.get(#status, or: $value.status),
    data.get(#copyright, or: $value.copyright),
    data.get(#numResults, or: $value.numResults),
    data.get(#results, or: $value.results),
  );

  @override
  ArticlesModelCopyWith<$R2, ArticlesModel, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _ArticlesModelCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

