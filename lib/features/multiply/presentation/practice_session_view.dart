import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:little_star_flashcards/core/presentation/card_wrapper.dart';
import 'package:little_star_flashcards/core/presentation/screen_subheading.dart';
import 'package:little_star_flashcards/core/ui/ui_dimensions.dart';
import 'package:little_star_flashcards/features/multiply/presentation/multiply_practice_controller.dart';
import 'package:little_star_flashcards/features/multiply/presentation/problem_view.dart';
import 'package:loggy/loggy.dart';

class PracticeSessionView extends HookConsumerWidget with UiLoggy {
  const PracticeSessionView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final problemList =
        ref.watch(multiplyPracticeControllerProvider).problemList;

    loggy.debug('Problem view. Problem list is $problemList');

    final mediaQueryHeight = MediaQuery.sizeOf(context).height;
    loggy.debug('media query height is $mediaQueryHeight');

    final activeIndex = useState<int?>(null);
    final answerMode = useState<bool>(false);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: UiDimensions.md),
      child: Column(
        spacing: UiDimensions.largeGap,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          const ScreenSubheading(subtitle: "Attempt these problems"),

          // main content

          Expanded(
            child: CardWrapper(
              child: ListView.separated(
                padding: const EdgeInsets.all(UiDimensions.md),
                itemCount: problemList.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(height: UiDimensions.sm),
                itemBuilder: (context, index) {
                  final problem = problemList[index];
                  return ProblemView(
                    key: ValueKey(index),
                    problem: problem,
                    onTap: () => activeIndex.value = index,
                    onUpdate: (value) {
                      if (value != null) {
                        ref
                            .read(multiplyPracticeControllerProvider.notifier)
                            .updateAnswer(index, value);
                      }
                      activeIndex.value = null;
                    },
                    isActive: activeIndex.value == index,
                    answerMode: answerMode.value,
                  );
                },
              ),
            ),
          ),

          // Footer
          SizedBox(
            width: double.infinity,
            // TODO add marking and persistence logic here - or another button
            child: ElevatedButton(
              onPressed: !answerMode.value
                  ? () {
                      ref
                          .read(multiplyPracticeControllerProvider.notifier)
                          .historySetFromAnswers();
                      answerMode.value = true;
                    }
                  : null,

              // onPressed: () => answerMode.value = !answerMode.value,
              child: const Text('Mark Answers'),
            ),
          ),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: ref
                  .read(multiplyPracticeControllerProvider.notifier)
                  .endPractice,
              icon: const Icon(Icons.cancel),
              label: const Text('Go Back'),
            ),
          ),
        ],
      ),
    );
  }
}
