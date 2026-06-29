import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'book_model.dart';

part 'search_response.g.dart';

@JsonSerializable()
class SearchResponse extends Equatable {
  @JsonKey(name: 'numFound')
  final int numFound;
  
  @JsonKey(name: 'start')
  final int start;
  
  @JsonKey(name: 'num_found')
  final int numFoundAlt;
  
  @JsonKey(name: 'docs')
  final List<BookModel> docs;

  const SearchResponse({
    required this.numFound,
    required this.start,
    required this.numFoundAlt,
    required this.docs,
  });

  factory SearchResponse.fromJson(Map<String, dynamic> json) => _$SearchResponseFromJson(json);
  
  Map<String, dynamic> toJson() => _$SearchResponseToJson(this);

  @override
  List<Object?> get props => [numFound, start, numFoundAlt, docs];
}
