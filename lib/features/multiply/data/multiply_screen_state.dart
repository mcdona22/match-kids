import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:little_star_flashcards/core/data/local_storage_repository.dart';

part 'multiply_screen_state.freezed.dart';
part 'multiply_screen_state.g.dart';

@freezed
abstract class MultiplyScreenState
    with _$MultiplyScreenState
    implements Serializable {
  const MultiplyScreenState._();

  const factory MultiplyScreenState({
    required int cardCount,
    required int highestOperand,
  }) = _MultiplyScreenState;

  factory MultiplyScreenState.fromJson(Map<String, dynamic> json) =>
      _$MultiplyScreenStateFromJson(json);
}
