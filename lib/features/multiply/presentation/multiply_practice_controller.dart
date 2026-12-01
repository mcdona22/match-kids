import 'dart:math';

import 'package:little_star_flashcards/features/multiply/data/multiply_practice_state.dart';
import 'package:little_star_flashcards/features/multiply/data/operand_competence_summary.dart';
import 'package:little_star_flashcards/features/multiply/data/problem.dart';
import 'package:little_star_flashcards/features/multiply/presentation/multiply_screen_controller.dart';
import 'package:loggy/loggy.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'multiply_practice_controller.g.dart';

@riverpod
class MultiplyPracticeController extends _$MultiplyPracticeController
    with UiLoggy {
  @override
  MultiplyPracticeState build() {
    return const MultiplyPracticeState();
  }

  void startPractice() {
    final configState = ref.watch(multiplyScreenControllerProvider);
    loggy.debug('Starting the practice');
    state = state.copyWith(
        testMode: true,
        problemList: _createBasicProblemSet(
            deckSize: configState.cardCount,
            highestOperand: configState.highestOperand));
  }

  void endPractice() => state = state.copyWith(testMode: false);

  List<Problem> _createBasicProblemSet(
      {required int deckSize, required int highestOperand}) {
    final random = Random();
    const lowOperand = 2;
    final op1List = List.generate(
      deckSize,
      (index) => (lowOperand + random.nextInt(highestOperand - lowOperand + 1)),
    );
    final op2List = List.generate(
      deckSize,
      (index) => (lowOperand + random.nextInt(highestOperand - lowOperand + 1)),
    );

    final problems = List.generate(
        deckSize, (index) => Problem(op1: op1List[index], op2: op2List[index]));
    loggy.debug('generated some problems: $problems');
    return problems;
  }

  void updateAnswer(int index, int? value) {
    loggy.debug('updating index $index with value $value');
    state = state.copyWith(
      problemList: List.from(state.problemList)
        ..[index] = state.problemList[index].copyWith(answer: value),
    );
  }

  ///
  /// From the submitted answers create a list of updates for the overall
  /// history of operand success
  List<OperandCompetenceSummary> historySetFromAnswers() {
    final List<OperandCompetenceSummary> summaries = [];

    for (final problem in state.problemList) {
      loggy.debug('problem: $problem.  Correct : ${problem.correct}');

      for (final operand in [problem.op1, problem.op2]) {
        final existingIndex = summaries.indexWhere((s) => s.operand == operand);

        final current = existingIndex >= 0
            ? summaries[existingIndex]
            : OperandCompetenceSummary(operand: operand);

        final updated = current.copyWith(
            attempts: current.attempts + 1,
            correct: current.correct + (problem.correct ? 1 : 0));

        if (existingIndex >= 0) {
          summaries[existingIndex] = updated;
        } else {
          loggy.debug('creating new summary for operand $operand');
          summaries.add(updated);
        }
      }
    }

    loggy.debug('summaries : $summaries ');

    return summaries;
  }
}
