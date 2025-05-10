// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'level_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LevelAuthorization _$LevelAuthorizationFromJson(Map<String, dynamic> json) =>
    LevelAuthorization(
      join: json['join'] as bool,
    );

Map<String, dynamic> _$LevelAuthorizationToJson(LevelAuthorization instance) =>
    <String, dynamic>{
      'join': instance.join,
    };

Level _$LevelFromJson(Map<String, dynamic> json) => Level(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      description: json['description'] as String,
      isPaid: json['is_paid'] as bool,
      hasDiscount: json['has_discount'] as bool,
      price: json['price'] as num,
      discountPrice: json['discount_price'] as num?,
      createdAt: json['created_at'] as String,
      createdAtFormatted: json['created_at_formatted'] as String,
      points: (json['points'] as num?)?.toInt(),
      minimumPoints: (json['minimum_points'] as num?)?.toInt(),
      passed: json['passed'] as bool?,
      totalQuestions: (json['total_questions'] as num?)?.toInt(),
      totalAnswered: (json['total_answered'] as num?)?.toInt(),
      authorize: json['authorize'] == null
          ? null
          : LevelAuthorization.fromJson(
              json['authorize'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LevelToJson(Level instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'is_paid': instance.isPaid,
      'has_discount': instance.hasDiscount,
      'price': instance.price,
      if (instance.discountPrice case final value?) 'discount_price': value,
      'created_at': instance.createdAt,
      'created_at_formatted': instance.createdAtFormatted,
      if (instance.points case final value?) 'points': value,
      if (instance.minimumPoints case final value?) 'minimum_points': value,
      if (instance.passed case final value?) 'passed': value,
      if (instance.totalQuestions case final value?) 'total_questions': value,
      if (instance.totalAnswered case final value?) 'total_answered': value,
      if (instance.authorize?.toJson() case final value?) 'authorize': value,
    };
