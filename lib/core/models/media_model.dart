import 'package:json_annotation/json_annotation.dart';

part 'media_model.g.dart';

@JsonSerializable()
class MediaModel {
  MediaModel({
    required this.data,
    required this.token,
  });

  final List<Datum>? data;
  final String? token;

  MediaModel copyWith({
    List<Datum>? data,
    String? token,
  }) {
    return MediaModel(
      data: data ?? this.data,
      token: token ?? this.token,
    );
  }

  factory MediaModel.fromJson(Map<String, dynamic> json) =>
      _$MediaModelFromJson(json);

  Map<String, dynamic> toJson() => _$MediaModelToJson(this);

  @override
  String toString() {
    return "$data, $token, ";
  }
}

@JsonSerializable()
class Datum {
  Datum({
    required this.id,
    required this.url,
    required this.preview,
    required this.name,
    required this.fileName,
    required this.type,
    required this.mimeType,
    required this.size,
    required this.humanReadableSize,
    required this.details,
    required this.status,
    required this.conversions,
    required this.links,
  });

  final int? id;
  final String? url;
  final String? preview;
  final String? name;

  @JsonKey(name: 'file_name')
  final String? fileName;
  final String? type;

  @JsonKey(name: 'mime_type')
  final String? mimeType;
  final int? size;

  @JsonKey(name: 'human_readable_size')
  final String? humanReadableSize;
  final Details? details;
  final dynamic status;
  final Conversions? conversions;
  final Links? links;

  Datum copyWith({
    int? id,
    String? url,
    String? preview,
    String? name,
    String? fileName,
    String? type,
    String? mimeType,
    int? size,
    String? humanReadableSize,
    Details? details,
    dynamic status,
    Conversions? conversions,
    Links? links,
  }) {
    return Datum(
      id: id ?? this.id,
      url: url ?? this.url,
      preview: preview ?? this.preview,
      name: name ?? this.name,
      fileName: fileName ?? this.fileName,
      type: type ?? this.type,
      mimeType: mimeType ?? this.mimeType,
      size: size ?? this.size,
      humanReadableSize: humanReadableSize ?? this.humanReadableSize,
      details: details ?? this.details,
      status: status ?? this.status,
      conversions: conversions ?? this.conversions,
      links: links ?? this.links,
    );
  }

  factory Datum.fromJson(Map<String, dynamic> json) => _$DatumFromJson(json);

  Map<String, dynamic> toJson() => _$DatumToJson(this);

  @override
  String toString() {
    return "$id, $url, $preview, $name, $fileName, $type, $mimeType, $size, $humanReadableSize, $details, $status, $conversions, $links, ";
  }
}

@JsonSerializable()
class Conversions {
  Conversions({
    required this.large,
    required this.small,
    required this.thumb,
    required this.medium,
  });

  final String? large;
  final String? small;
  final String? thumb;
  final String? medium;

  Conversions copyWith({
    String? large,
    String? small,
    String? thumb,
    String? medium,
  }) {
    return Conversions(
      large: large ?? this.large,
      small: small ?? this.small,
      thumb: thumb ?? this.thumb,
      medium: medium ?? this.medium,
    );
  }

  factory Conversions.fromJson(Map<String, dynamic> json) =>
      _$ConversionsFromJson(json);

  Map<String, dynamic> toJson() => _$ConversionsToJson(this);

  @override
  String toString() {
    return "$large, $small, $thumb, $medium, ";
  }
}

@JsonSerializable()
class Details {
  Details({
    required this.width,
    required this.height,
    required this.ratio,
  });

  final dynamic width;
  final dynamic height;
  final int? ratio;

  Details copyWith({
    dynamic width,
    dynamic height,
    int? ratio,
  }) {
    return Details(
      width: width ?? this.width,
      height: height ?? this.height,
      ratio: ratio ?? this.ratio,
    );
  }

  factory Details.fromJson(Map<String, dynamic> json) =>
      _$DetailsFromJson(json);

  Map<String, dynamic> toJson() => _$DetailsToJson(this);

  @override
  String toString() {
    return "$width, $height, $ratio, ";
  }
}

@JsonSerializable()
class Links {
  Links({
    required this.delete,
  });

  final Delete? delete;

  Links copyWith({
    Delete? delete,
  }) {
    return Links(
      delete: delete ?? this.delete,
    );
  }

  factory Links.fromJson(Map<String, dynamic> json) => _$LinksFromJson(json);

  Map<String, dynamic> toJson() => _$LinksToJson(this);

  @override
  String toString() {
    return "$delete, ";
  }
}

@JsonSerializable()
class Delete {
  Delete({
    required this.href,
    required this.method,
  });

  final String? href;
  final String? method;

  Delete copyWith({
    String? href,
    String? method,
  }) {
    return Delete(
      href: href ?? this.href,
      method: method ?? this.method,
    );
  }

  factory Delete.fromJson(Map<String, dynamic> json) => _$DeleteFromJson(json);

  Map<String, dynamic> toJson() => _$DeleteToJson(this);

  @override
  String toString() {
    return "$href, $method, ";
  }
}
