import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'book_model.g.dart';

@JsonSerializable()
class BookModel extends Equatable {
  @JsonKey(name: 'key')
  final String key;
  
  @JsonKey(name: 'title')
  final String title;
  
  @JsonKey(name: 'author_name')
  final List<String>? authorName;
  
  @JsonKey(name: 'first_publish_year')
  final int? firstPublishYear;
  
  @JsonKey(name: 'cover_i')
  final int? coverI;
  
  @JsonKey(name: 'subject')
  final List<String>? subjects;
  
  @JsonKey(name: 'edition_count')
  final int? editionCount;
  
  @JsonKey(name: 'language')
  final List<String>? languages;
  
  @JsonKey(name: 'first_sentence')
  final List<String>? firstSentence;

  const BookModel({
    required this.key,
    required this.title,
    this.authorName,
    this.firstPublishYear,
    this.coverI,
    this.subjects,
    this.editionCount,
    this.languages,
    this.firstSentence,
  });

  String get authorDisplay => authorName?.join(', ') ?? 'Unknown Author';
  
  String get coverUrl => coverI != null 
    ? 'https://covers.openlibrary.org/b/id/$coverI-L.jpg' 
    : 'https://via.placeholder.com/150x200?text=No+Cover';

  factory BookModel.fromJson(Map<String, dynamic> json) => _$BookModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$BookModelToJson(this);

  @override
  List<Object?> get props => [
    key, 
    title, 
    authorName, 
    firstPublishYear, 
    coverI, 
    subjects, 
    editionCount, 
    languages, 
    firstSentence
  ];
}
