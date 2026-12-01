import 'package:little_star_flashcards/features/multiply/data/multiply_repository_provider.dart';
import 'package:little_star_flashcards/features/multiply/data/multiply_screen_state.dart';
import 'package:loggy/loggy.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'multiply_screen_controller.g.dart';

@riverpod
class MultiplyScreenController extends _$MultiplyScreenController with UiLoggy {
  @override
  MultiplyScreenState build() {
    ref.onDispose(() => loggy.debug('MultiplyScreenController disposed'));

    final multiplyDataRepository = ref.read(multiplyRepositoryProvider);
    return multiplyDataRepository.load();
  }

  void updateSessionConfig(int count, int maxOperand) {
    final newState =
        state.copyWith(cardCount: count, highestOperand: maxOperand);

    state = newState;
    final multiplyDataRepository = ref.read(multiplyRepositoryProvider);
    multiplyDataRepository.save(state);
  }

  OperandCompetenceSummaryList getCompetenceSummaries() {
    final OperandCompetenceSummaryList summaryList = [];

    return summaryList;
  }

  ///
  /// Updates the state's summaries with the provided summaries.  This is
  /// used to update the competence summaries after a session has been completed.
  ///
  /// @param summaries The summaries to update the state with.
  ///
  void updateOperandSummaries(OperandCompetenceSummaryList summaries) {}
}
