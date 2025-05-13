// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'media_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MediaModel _$MediaModelFromJson(Map<String, dynamic> json) => MediaModel(
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => Datum.fromJson(e as Map<String, dynamic>))
          .toList(),
      token: json['token'] as String?,
    );

Map<String, dynamic> _$MediaModelToJson(MediaModel instance) =>
    <String, dynamic>{
      'data': instance.data,
      'token': instance.token,
    };

Datum _$DatumFromJson(Map<String, dynamic> json) => Datum(
      id: (json['id'] as num?)?.toInt(),
      url: json['url'] as String?,
      preview: json['preview'] as String?,
      name: json['name'] as String?,
      fileName: json['file_name'] as String?,
      type: json['type'] as String?,
      mimeType: json['mime_type'] as String?,
      size: (json['size'] as num?)?.toInt(),
      humanReadableSize: json['human_readable_size'] as String?,
      details: json['details'] == null
          ? null
          : Details.fromJson(json['details'] as Map<String, dynamic>),
      status: json['status'],
      conversions: json['conversions'] == null
          ? null
          : Conversions.fromJson(json['conversions'] as Map<String, dynamic>),
      links: json['links'] == null
          ? null
          : Links.fromJson(json['links'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DatumToJson(Datum instance) => <String, dynamic>{
      'id': instance.id,
      'url': instance.url,
      'preview': instance.preview,
      'name': instance.name,
      'file_name': instance.fileName,
      'type': instance.type,
      'mime_type': instance.mimeType,
      'size': instance.size,
      'human_readable_size': instance.humanReadableSize,
      'details': instance.details,
      'status': instance.status,
      'conversions': instance.conversions,
      'links': instance.links,
    };

Conversions _$ConversionsFromJson(Map<String, dynamic> json) => Conversions(
      large: json['large'] as String?,
      small: json['small'] as String?,
      thumb: json['thumb'] as String?,
      medium: json['medium'] as String?,
    );

Map<String, dynamic> _$ConversionsToJson(Conversions instance) =>
    <String, dynamic>{
      'large': instance.large,
      'small': instance.small,
      'thumb': instance.thumb,
      'medium': instance.medium,
    };

Details _$DetailsFromJson(Map<String, dynamic> json) => Details(
      width: json['width'],
      height: json['height'],
      ratio: (json['ratio'] as num?)?.toInt(),
    );

Map<String, dynamic> _$DetailsToJson(Details instance) => <String, dynamic>{
      'width': instance.width,
      'height': instance.height,
      'ratio': instance.ratio,
    };

Links _$LinksFromJson(Map<String, dynamic> json) => Links(
      delete: json['delete'] == null
          ? null
          : Delete.fromJson(json['delete'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LinksToJson(Links instance) => <String, dynamic>{
      'delete': instance.delete,
    };

Delete _$DeleteFromJson(Map<String, dynamic> json) => Delete(
      href: json['href'] as String?,
      method: json['method'] as String?,
    );

Map<String, dynamic> _$DeleteToJson(Delete instance) => <String, dynamic>{
      'href': instance.href,
      'method': instance.method,
    };
