import 'package:freezed_annotation/freezed_annotation.dart';

part 'FoodSearchResult.freezed.dart';

@freezed
abstract class FoodSearchResult with _$FoodSearchResult {

  const factory FoodSearchResult({
    required String codiceBarre,
    required String nome,
    String? marca,
  }) = _FoodSearchResult;

}