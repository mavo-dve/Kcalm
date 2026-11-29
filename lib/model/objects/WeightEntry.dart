import 'package:freezed_annotation/freezed_annotation.dart';

part 'WeightEntry.freezed.dart';

@freezed
abstract class WeightEntry with _$WeightEntry{

  const factory WeightEntry({
    int? id,
    required double pesoKg,
    required DateTime data
  }) = _WeightEntry;

}