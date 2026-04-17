// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'resulets_modle.dart';

class ResuletsModleMapper extends ClassMapperBase<ResuletsModle> {
  ResuletsModleMapper._();

  static ResuletsModleMapper? _instance;
  static ResuletsModleMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = ResuletsModleMapper._());
      MediaModelMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'ResuletsModle';

  static String _$url(ResuletsModle v) => v.url;
  static const Field<ResuletsModle, String> _f$url = Field('url', _$url);
  static String _$adxKeywords(ResuletsModle v) => v.adxKeywords;
  static const Field<ResuletsModle, String> _f$adxKeywords = Field(
    'adxKeywords',
    _$adxKeywords,
    key: r'adx_keywords',
  );
  static String _$subsection(ResuletsModle v) => v.subsection;
  static const Field<ResuletsModle, String> _f$subsection = Field(
    'subsection',
    _$subsection,
  );
  static String? _$column(ResuletsModle v) => v.column;
  static const Field<ResuletsModle, String> _f$column = Field(
    'column',
    _$column,
  );
  static int? _$etaId(ResuletsModle v) => v.etaId;
  static const Field<ResuletsModle, int> _f$etaId = Field(
    'etaId',
    _$etaId,
    key: r'eta_id',
  );
  static String _$section(ResuletsModle v) => v.section;
  static const Field<ResuletsModle, String> _f$section = Field(
    'section',
    _$section,
  );
  static int _$id(ResuletsModle v) => v.id;
  static const Field<ResuletsModle, int> _f$id = Field('id', _$id);
  static int _$assetId(ResuletsModle v) => v.assetId;
  static const Field<ResuletsModle, int> _f$assetId = Field(
    'assetId',
    _$assetId,
    key: r'asset_id',
  );
  static String _$nytdsection(ResuletsModle v) => v.nytdsection;
  static const Field<ResuletsModle, String> _f$nytdsection = Field(
    'nytdsection',
    _$nytdsection,
  );
  static String _$byline(ResuletsModle v) => v.byline;
  static const Field<ResuletsModle, String> _f$byline = Field(
    'byline',
    _$byline,
  );
  static String _$type(ResuletsModle v) => v.type;
  static const Field<ResuletsModle, String> _f$type = Field('type', _$type);
  static String _$title(ResuletsModle v) => v.title;
  static const Field<ResuletsModle, String> _f$title = Field('title', _$title);
  static String _$abstract(ResuletsModle v) => v.abstract;
  static const Field<ResuletsModle, String> _f$abstract = Field(
    'abstract',
    _$abstract,
  );
  static String _$publishedDate(ResuletsModle v) => v.publishedDate;
  static const Field<ResuletsModle, String> _f$publishedDate = Field(
    'publishedDate',
    _$publishedDate,
    key: r'published_date',
  );
  static String _$source(ResuletsModle v) => v.source;
  static const Field<ResuletsModle, String> _f$source = Field(
    'source',
    _$source,
  );
  static String _$updated(ResuletsModle v) => v.updated;
  static const Field<ResuletsModle, String> _f$updated = Field(
    'updated',
    _$updated,
  );
  static List<String> _$desFacet(ResuletsModle v) => v.desFacet;
  static const Field<ResuletsModle, List<String>> _f$desFacet = Field(
    'desFacet',
    _$desFacet,
    key: r'des_facet',
  );
  static List<String> _$orgFacet(ResuletsModle v) => v.orgFacet;
  static const Field<ResuletsModle, List<String>> _f$orgFacet = Field(
    'orgFacet',
    _$orgFacet,
    key: r'org_facet',
  );
  static List<String> _$perFacet(ResuletsModle v) => v.perFacet;
  static const Field<ResuletsModle, List<String>> _f$perFacet = Field(
    'perFacet',
    _$perFacet,
    key: r'per_facet',
  );
  static List<String> _$geoFacet(ResuletsModle v) => v.geoFacet;
  static const Field<ResuletsModle, List<String>> _f$geoFacet = Field(
    'geoFacet',
    _$geoFacet,
    key: r'geo_facet',
  );
  static List<MediaModel> _$media(ResuletsModle v) => v.media;
  static const Field<ResuletsModle, List<MediaModel>> _f$media = Field(
    'media',
    _$media,
  );

  @override
  final MappableFields<ResuletsModle> fields = const {
    #url: _f$url,
    #adxKeywords: _f$adxKeywords,
    #subsection: _f$subsection,
    #column: _f$column,
    #etaId: _f$etaId,
    #section: _f$section,
    #id: _f$id,
    #assetId: _f$assetId,
    #nytdsection: _f$nytdsection,
    #byline: _f$byline,
    #type: _f$type,
    #title: _f$title,
    #abstract: _f$abstract,
    #publishedDate: _f$publishedDate,
    #source: _f$source,
    #updated: _f$updated,
    #desFacet: _f$desFacet,
    #orgFacet: _f$orgFacet,
    #perFacet: _f$perFacet,
    #geoFacet: _f$geoFacet,
    #media: _f$media,
  };

  static ResuletsModle _instantiate(DecodingData data) {
    return ResuletsModle(
      data.dec(_f$url),
      data.dec(_f$adxKeywords),
      data.dec(_f$subsection),
      data.dec(_f$column),
      data.dec(_f$etaId),
      data.dec(_f$section),
      data.dec(_f$id),
      data.dec(_f$assetId),
      data.dec(_f$nytdsection),
      data.dec(_f$byline),
      data.dec(_f$type),
      data.dec(_f$title),
      data.dec(_f$abstract),
      data.dec(_f$publishedDate),
      data.dec(_f$source),
      data.dec(_f$updated),
      data.dec(_f$desFacet),
      data.dec(_f$orgFacet),
      data.dec(_f$perFacet),
      data.dec(_f$geoFacet),
      data.dec(_f$media),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static ResuletsModle fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<ResuletsModle>(map);
  }

  static ResuletsModle fromJson(String json) {
    return ensureInitialized().decodeJson<ResuletsModle>(json);
  }
}

mixin ResuletsModleMappable {
  String toJson() {
    return ResuletsModleMapper.ensureInitialized().encodeJson<ResuletsModle>(
      this as ResuletsModle,
    );
  }

  Map<String, dynamic> toMap() {
    return ResuletsModleMapper.ensureInitialized().encodeMap<ResuletsModle>(
      this as ResuletsModle,
    );
  }

  ResuletsModleCopyWith<ResuletsModle, ResuletsModle, ResuletsModle>
  get copyWith => _ResuletsModleCopyWithImpl<ResuletsModle, ResuletsModle>(
    this as ResuletsModle,
    $identity,
    $identity,
  );
  @override
  String toString() {
    return ResuletsModleMapper.ensureInitialized().stringifyValue(
      this as ResuletsModle,
    );
  }

  @override
  bool operator ==(Object other) {
    return ResuletsModleMapper.ensureInitialized().equalsValue(
      this as ResuletsModle,
      other,
    );
  }

  @override
  int get hashCode {
    return ResuletsModleMapper.ensureInitialized().hashValue(
      this as ResuletsModle,
    );
  }
}

extension ResuletsModleValueCopy<$R, $Out>
    on ObjectCopyWith<$R, ResuletsModle, $Out> {
  ResuletsModleCopyWith<$R, ResuletsModle, $Out> get $asResuletsModle =>
      $base.as((v, t, t2) => _ResuletsModleCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class ResuletsModleCopyWith<$R, $In extends ResuletsModle, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  ListCopyWith<$R, String, ObjectCopyWith<$R, String, String>> get desFacet;
  ListCopyWith<$R, String, ObjectCopyWith<$R, String, String>> get orgFacet;
  ListCopyWith<$R, String, ObjectCopyWith<$R, String, String>> get perFacet;
  ListCopyWith<$R, String, ObjectCopyWith<$R, String, String>> get geoFacet;
  ListCopyWith<$R, MediaModel, MediaModelCopyWith<$R, MediaModel, MediaModel>>
  get media;
  $R call({
    String? url,
    String? adxKeywords,
    String? subsection,
    String? column,
    int? etaId,
    String? section,
    int? id,
    int? assetId,
    String? nytdsection,
    String? byline,
    String? type,
    String? title,
    String? abstract,
    String? publishedDate,
    String? source,
    String? updated,
    List<String>? desFacet,
    List<String>? orgFacet,
    List<String>? perFacet,
    List<String>? geoFacet,
    List<MediaModel>? media,
  });
  ResuletsModleCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _ResuletsModleCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, ResuletsModle, $Out>
    implements ResuletsModleCopyWith<$R, ResuletsModle, $Out> {
  _ResuletsModleCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<ResuletsModle> $mapper =
      ResuletsModleMapper.ensureInitialized();
  @override
  ListCopyWith<$R, String, ObjectCopyWith<$R, String, String>> get desFacet =>
      ListCopyWith(
        $value.desFacet,
        (v, t) => ObjectCopyWith(v, $identity, t),
        (v) => call(desFacet: v),
      );
  @override
  ListCopyWith<$R, String, ObjectCopyWith<$R, String, String>> get orgFacet =>
      ListCopyWith(
        $value.orgFacet,
        (v, t) => ObjectCopyWith(v, $identity, t),
        (v) => call(orgFacet: v),
      );
  @override
  ListCopyWith<$R, String, ObjectCopyWith<$R, String, String>> get perFacet =>
      ListCopyWith(
        $value.perFacet,
        (v, t) => ObjectCopyWith(v, $identity, t),
        (v) => call(perFacet: v),
      );
  @override
  ListCopyWith<$R, String, ObjectCopyWith<$R, String, String>> get geoFacet =>
      ListCopyWith(
        $value.geoFacet,
        (v, t) => ObjectCopyWith(v, $identity, t),
        (v) => call(geoFacet: v),
      );
  @override
  ListCopyWith<$R, MediaModel, MediaModelCopyWith<$R, MediaModel, MediaModel>>
  get media => ListCopyWith(
    $value.media,
    (v, t) => v.copyWith.$chain(t),
    (v) => call(media: v),
  );
  @override
  $R call({
    String? url,
    String? adxKeywords,
    String? subsection,
    Object? column = $none,
    Object? etaId = $none,
    String? section,
    int? id,
    int? assetId,
    String? nytdsection,
    String? byline,
    String? type,
    String? title,
    String? abstract,
    String? publishedDate,
    String? source,
    String? updated,
    List<String>? desFacet,
    List<String>? orgFacet,
    List<String>? perFacet,
    List<String>? geoFacet,
    List<MediaModel>? media,
  }) => $apply(
    FieldCopyWithData({
      if (url != null) #url: url,
      if (adxKeywords != null) #adxKeywords: adxKeywords,
      if (subsection != null) #subsection: subsection,
      if (column != $none) #column: column,
      if (etaId != $none) #etaId: etaId,
      if (section != null) #section: section,
      if (id != null) #id: id,
      if (assetId != null) #assetId: assetId,
      if (nytdsection != null) #nytdsection: nytdsection,
      if (byline != null) #byline: byline,
      if (type != null) #type: type,
      if (title != null) #title: title,
      if (abstract != null) #abstract: abstract,
      if (publishedDate != null) #publishedDate: publishedDate,
      if (source != null) #source: source,
      if (updated != null) #updated: updated,
      if (desFacet != null) #desFacet: desFacet,
      if (orgFacet != null) #orgFacet: orgFacet,
      if (perFacet != null) #perFacet: perFacet,
      if (geoFacet != null) #geoFacet: geoFacet,
      if (media != null) #media: media,
    }),
  );
  @override
  ResuletsModle $make(CopyWithData data) => ResuletsModle(
    data.get(#url, or: $value.url),
    data.get(#adxKeywords, or: $value.adxKeywords),
    data.get(#subsection, or: $value.subsection),
    data.get(#column, or: $value.column),
    data.get(#etaId, or: $value.etaId),
    data.get(#section, or: $value.section),
    data.get(#id, or: $value.id),
    data.get(#assetId, or: $value.assetId),
    data.get(#nytdsection, or: $value.nytdsection),
    data.get(#byline, or: $value.byline),
    data.get(#type, or: $value.type),
    data.get(#title, or: $value.title),
    data.get(#abstract, or: $value.abstract),
    data.get(#publishedDate, or: $value.publishedDate),
    data.get(#source, or: $value.source),
    data.get(#updated, or: $value.updated),
    data.get(#desFacet, or: $value.desFacet),
    data.get(#orgFacet, or: $value.orgFacet),
    data.get(#perFacet, or: $value.perFacet),
    data.get(#geoFacet, or: $value.geoFacet),
    data.get(#media, or: $value.media),
  );

  @override
  ResuletsModleCopyWith<$R2, ResuletsModle, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _ResuletsModleCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

