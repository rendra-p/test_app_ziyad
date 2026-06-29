// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'book_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BookModel _$BookModelFromJson(Map<String, dynamic> json) => BookModel(
      key: json['key']?.toString() ?? '',
      title: json['title']?.toString() ?? 'Unknown Title',
      authorName: (json['author_name'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
      firstPublishYear: (json['first_publish_year'] as num?)?.toInt(),
      coverI: (json['cover_i'] as num?)?.toInt(),
      subjects: (json['subject'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
      editionCount: (json['edition_count'] as num?)?.toInt(),
      languages:
          (json['language'] as List<dynamic>?)?.map((e) => e.toString()).toList(),
      firstSentence: (json['first_sentence'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
    );

Map<String, dynamic> _$BookModelToJson(BookModel instance) => <String, dynamic>{
      'key': instance.key,
      'title': instance.title,
      'author_name': instance.authorName,
      'first_publish_year': instance.firstPublishYear,
      'cover_i': instance.coverI,
      'subject': instance.subjects,
      'edition_count': instance.editionCount,
      'language': instance.languages,
      'first_sentence': instance.firstSentence,
    };
