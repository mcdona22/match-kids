import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:little_star_flashcards/features/multiply/data/problem.dart';

part 'multiply_practice_state.freezed.dart';

@freezed
abstract class MultiplyPracticeState with _$MultiplyPracticeState {
  const MultiplyPracticeState._();

  const factory MultiplyPracticeState({
    @Default([]) List<Problem> problemList,
    @Default(false) bool testMode,
  }) = _MultiplyPracticeState;
}
