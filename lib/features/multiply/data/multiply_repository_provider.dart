import 'package:little_star_flashcards/core/data/local_storage_repository.dart';
import 'package:little_star_flashcards/core/providers/shared_preferences_provider.dart';
import 'package:little_star_flashcards/features/multiply/data/multiply_screen_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'multiply_repository_provider.g.dart';

@riverpod
LocalStorageRepository<MultiplyScreenState> multiplyRepository(Ref ref) {
  const defaultCardCount = 10;
  const defaultHighestOperand = 5;
  final prefs = ref.watch(sharedPreferencesProvider);

  return LocalStorageRepository(
    key: 'little_star.multiply_session_data',
    preferences: prefs,
    fromJson: MultiplyScreenState.fromJson,
    defaultObject: const MultiplyScreenState(
        cardCount: defaultCardCount, highestOperand: defaultHighestOperand),
  );
}
